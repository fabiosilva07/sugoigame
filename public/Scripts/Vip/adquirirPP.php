<?php
// Pagamentos desativados no ambiente local: credenciais removidas a pedido do dono.
// Nenhum provedor externo (Mercado Pago, PagSeguro, Stripe, PayPal) e chamado.
http_response_code(503);
exit('Pagamentos desativados no ambiente local.');
// Codigo original de pagamento removido desta copia local; ver AJUSTES-LOCAIS.md
