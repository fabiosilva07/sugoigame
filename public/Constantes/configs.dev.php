<?php
// Configuracao LOCAL/Docker de desenvolvimento.
// Sem credenciais reais: pagamentos (Mercado Pago/PagSeguro/Stripe) e
// Facebook foram removidos/desativados a pedido do dono.
// Valores vem de variaveis de ambiente (ver .env.example na raiz do pacote).
define('DB_SERVER', getenv('DB_HOST') ?: 'db');
define('DB_USER', getenv('DB_USER') ?: 'sugoi_local');
define('DB_PASS', getenv('DB_PASS') ?: 'sugoi_local_dev');
define('DB_NAME', getenv('DB_NAME') ?: 'sugoi_v2');
define('OCEANO_SERVER', getenv('OCEANO_SERVER') ?: 'localhost:9000');
define('PS_ENV', 'sandbox');
define('PS_EMAIL', '');
define('PS_TOKEN_SANDBOX', '');
define('PS_TOKEN_PRODUCTION', '');
define('STRIPE_TOKEN_PUBLIC', '');
define('STRIPE_TOKEN_SECRET', '');
define('STRIPE_CLI_WEBHOOK', '');
