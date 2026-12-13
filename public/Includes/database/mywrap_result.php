<?php
/**
 * Used as a wrapper for prepared statements after they're executed.
 */
class mywrap_result {

  private $bound_variables;
  private $results;
  private $statement;

  /**
   * Constructor -
   * Creates a result object from a prepared statement
   */
  public function __construct($statement) {
    $this->statement       = $statement;
    $this->bound_variables = array();
    $this->results         = array();
    $this->columns         = array();
    $meta                  = $this->statement->result_metadata();
    if ($meta) {
      while ($column = $meta->fetch_field()) {
        if (isset($this->columns[$column->name])) {
          $this->columns[$column->name . '_copy'] = $column;
          $this->bound_variables[$column->name . '_copy'] =& $this->results[$column->name . '_copy'];
        } else {
          $this->columns[$column->name] = $column;
          $this->bound_variables[$column->name] =& $this->results[$column->name];
        }
      }
      // Ajuste local PHP 8: chaves string viram argumentos nomeados e
      // bind_result() rejeita. array_values mantém as referências.
      call_user_func_array(array($this->statement, 'bind_result'), array_values($this->bound_variables));
      $meta->close();
    }
}

  /**
   * Destructor -
   * called as soon as there are no references left to this object
   * closes the mysqli statement
   */
  public function __destruct() {
    $this->statement->close();
  }

  /**
   * Returns the original statement object
   */
  public function get_statement() {
    return $this->statement;
  }

  /**
   * count the number of rows in the result
   */
  public function count() {
    return $this->statement->num_rows();
  }

  /**
   * get the column names for this result
   */
  public function columns() {
    return $this->columns;
  }

  /**
   * get the number of rows affected by this prepared statement
   */
  public function affected_rows() {
    return $this->statement->affected_rows;
  }

  /**
   * Fetch result while it can, returns false when finished
   */
  public function fetch() {
    return $this->statement->fetch() ? $this->results : false;
  }

  /**
   * Fetch a result row as an associative array, returns false when finished
   */
  public function fetch_array() {
    $results = $this->fetch();
    if ($results) {
      $row = array();
      foreach($results as $key=>$value) {
        // Ajuste local: colunas numericas (incl. ZEROFILL, que o mysqli
        // devolve como string "000001") viram int/float nativos, para
        // servirem de chave nos catalogos Data/*.yaml (chaves inteiras).
        $col = isset($this->columns[$key]) ? $this->columns[$key] : null;
        if ($col && is_string($value) && preg_match('/^-?\d+$/', $value)
            && in_array($col->type, array(1, 2, 3, 8, 9, 13), true)) {
          $value = (int) $value;
        } elseif ($col && is_string($value) && is_numeric($value)
            && in_array($col->type, array(4, 5), true)) {
          $value = (float) $value;
        }
        $row[$key] = $value;
      }
      return $row;
    }
    return false;
  }

  /**
   * Fetch all results in a multi-level array
   */
  public function fetch_all_array() {
    /* return cached version if exists */
    if (isset($this->cached)) return $this->cached;

    $results = array();
    while ($result = $this->fetch_array()) {
      array_push($results, $result);
    }
    $this->cached = $results;
    return $results;
  }

  /**
   * retrieve the last id that was inserted
   */
  public function last_id() {
    return $this->statement->insert_id;
  }
}