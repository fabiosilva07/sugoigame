# Sugoi Game local via Docker

Pacote completo para rodar o sugoigame no seu computador com Docker:
aplicação web (PHP 8.3 + Apache), banco MariaDB já povoado, servidor
de mapa/oceano (WebSocket) e servidor de chat (Node).

O banco é criado e povoado automaticamente na primeira subida
(schema + dados oficiais + seed local jogável). Você não precisa
importar SQL na mão nem criar conta de teste: é só cadastrar e jogar.
A conta já nasce ativada (sem e-mail de ativação) e o beta fechado
está desligado.

Pagamentos (Mercado Pago, PagSeguro, Stripe) e login com Facebook
foram removidos/desativados neste pacote: nenhuma credencial real
está incluída e nenhum provedor externo é chamado. As telas de
compra com dinheiro real respondem "pagamentos desativados".

## Pré-requisitos

- Docker instalado e rodando: https://docs.docker.com/get-docker/
- Docker Compose v2 (vem junto com o Docker Desktop; no Linux,
  `docker compose version` deve responder)
- Cerca de 2 GB livres em disco (imagens + assets do jogo)
- Portas 8000, 9000 e 8080 livres no seu computador

Confira:

```bash
docker --version
docker compose version
```

## Criar as imagens (build)

Na pasta deste pacote (onde está o `docker-compose.yml`):

```bash
docker compose build
```

Isso cria três imagens: `sugoigame-web`, `sugoigame-mapa` e
`sugoigame-chat`. O banco usa a imagem oficial `mariadb:10.11`,
baixada automaticamente.

Se quiser criar só a imagem da aplicação web, avulsa:

```bash
docker build -t sugoigame-web:latest .
```

E as outras duas, também avulsas:

```bash
docker build -f Dockerfile.mapa -t sugoigame-mapa:latest .
docker build -f Dockerfile.chat -t sugoigame-chat:latest .
```

## Rodar

```bash
docker compose up -d
```

Na primeira vez, o banco demora um pouco para inicializar e importar
os dados (187 tabelas povoadas). Acompanhe com:

```bash
docker compose logs -f db
```

Quando aparecer `[sugoigame] banco pronto`, abra o jogo:

- **Jogo:** http://localhost:8000
- Cadastro: http://localhost:8000/?ses=cadastro
- Login: http://localhost:8000/login.php
- Mapa/oceano (WebSocket, usado pelo jogo): `ws://localhost:9000/mar`
- Chat (socket.io): http://localhost:8080

Crie sua conta na tela de cadastro (nome com pelo menos 5 letras,
e-mail válido e senha com pelo menos 5 caracteres) e você já entra
autenticado para criar sua tripulação. Não precisa ativar por e-mail.

Atalho opcional que faz build + up de uma vez:

```bash
./subir-docker.sh
```

## Comandos do dia a dia

```bash
docker compose ps                 # o que está rodando
docker compose logs -f            # logs de todos os serviços
docker compose logs -f web        # logs só da web (ou db, mapa, chat)
docker compose restart web        # reiniciar um serviço
docker compose down               # parar tudo (mantém o banco)
docker compose up -d              # subir de novo (banco continua de onde parou)
```

Apagar o banco e recomeçar do zero (apaga contas e tripulações;
na próxima subida o banco é recriado e povoado de novo):

```bash
docker compose down -v
docker compose up -d
```

Reaplicar só o seed local por cima do banco atual (idempotente,
não apaga contas nem tripulações):

```bash
docker compose exec -T db mariadb -uroot -psugoi_root_local_dev sugoi_v2 < database-seed/03-seed-local.sql
```

Entrar no banco para inspecionar:

```bash
docker compose exec db mariadb -uroot -psugoi_root_local_dev sugoi_v2
```

## Portas e configuração

As portas são publicadas só em `127.0.0.1` (seu computador), nada
fica exposto na rede:

| Serviço | Porta no seu PC | Para quê |
|---------|-----------------|----------|
| web     | 8000 | o jogo no navegador |
| mapa    | 9000 | oceano/mapa (WebSocket) |
| chat    | 8080 | chat (socket.io) |
| db      | —    | não publicada (só rede interna do Compose) |

Para mudar portas ou senhas locais, copie o exemplo e edite:

```bash
cp .env.example .env
```

As senhas do `.env.example` são só de desenvolvimento local,
óbvias de propósito. Não exponha este pacote na internet sem
trocar as senhas e revisar a segurança: é um jogo antigo, feito
para rodar localmente.

Se a porta 8000 estiver ocupada, mude `WEB_PORT` no `.env`
(ex.: `WEB_PORT=8081`) e suba de novo com `docker compose up -d`.
O mesmo vale para `MAPA_PORT` e `CHAT_PORT`. Atenção: se mudar
`DB_PASS` depois que o banco já foi criado, apague o volume
(`docker compose down -v`) para o banco nascer com a senha nova.

## O que tem neste pacote

```
docker-compose.yml        serviços web, db, mapa e chat
Dockerfile                imagem da aplicação web (PHP 8.3 + Apache)
Dockerfile.mapa           imagem do servidor de mapa (PHP + Ratchet)
Dockerfile.chat           imagem do chat (Node 18 + socket.io 2)
.env.example              portas e senhas locais de desenvolvimento
subir-docker.sh           atalho build + up
app/                      código do jogo com os ajustes locais aplicados
  public/                 site do jogo (com imagens e sons)
  servers/map/            servidor do oceano
  servers/chat/           servidor de chat
  gerar-seed.py           gerador do seed local
database-seed/
  01-schema.sql           schema (187 tabelas)
  oficial/                dados oficiais do repositório sugoigame/sugoigame
  03-seed-local.sql       dados criados para o jogo ser jogável
docker/db/initdb/         script que povoa o banco na primeira subida
```

## Limitações conhecidas

- **Chat:** o servidor sobe e responde, mas tem defeitos antigos
  conhecidos (a página raiz dele dá 404; o pool de conexões morre
  a cada consulta). O jogo principal não depende dele para progredir.
- **E-mail:** não há envio de e-mail; por isso o cadastro já nasce
  ativado e a recuperação de senha por e-mail não funciona.
- **Economia inicial apertada:** equipamentos e comida custam caro
  no começo (equipamento nível 1 custa 50.000 berries); progredir
  exige um pouco de grind, como no jogo original.
- **Conteúdo:** missões, inimigos, equipamentos, akumas e
  personagens vêm dos catálogos do próprio jogo; nomes de algumas
  missões e acessórios foram gerados localmente e receitas são
  mínimas. Sistemas que a progressão original nunca desbloqueava
  (coliseu, tesouros, maestria etc.) continuam inacessíveis.
- **Validação deste pacote:** o `docker compose config`, a
  inicialização do banco do zero (schema + dados oficiais + seed,
  187 tabelas) e o fluxo cadastro → login → tela de tripulação
  foram testados com o código e os SQL exatamente como estão neste
  pacote. O build das imagens em si não pôde ser executado na
  máquina onde o pacote foi montado (o registro de imagens do
  Docker estava inacessível de lá), então a primeira execução do
  `docker compose build` é no seu computador. Se algum passo
  falhar, rode `docker compose logs` e veja a mensagem do serviço.
