# MercadoKwanza — Banco de Dados e Scripts

> Projeto para manipulação, migração e testes de scripts SQL relacionados ao MercadoKwanza.

**Estrutura principal**
- **docker-compose.yml**: composição Docker para ambientes (contêineres DB etc.).
- **pyproject.toml**: metadados/depêndencias do projeto Python.
- **dados/**: dumps e arquivos SQL de dados ([dados/mercadokwanza_p1.sql](dados/mercadokwanza_p1.sql), [dados/mercadokwanza_p2.sql](dados/mercadokwanza_p2.sql)).
- **scripts/**: utilitários e scripts SQL/py (ex.: [scripts/migracao.py](scripts/migracao.py), [scripts/transacao.py](scripts/transacao.py), [scripts/defesa.sql](scripts/defesa.sql)).

**Requisitos**
- Python 3.10+ (ou a versão configurada em `pyproject.toml`).
- Docker & Docker Compose (opcional, recomendado para ambiente de BD isolado).

**Instalação rápida (ambiente Python)**

1. Criar e ativar um ambiente virtual:

```bash
python -m venv .venv
source .venv/bin/activate
```

2. Instalar dependências (duas opções):

- Com `pip` (se houver `requirements.txt`):

```bash
pip install -r requirements.txt
```

- Com `poetry` (quando `pyproject.toml` usar Poetry):

```bash
poetry install
poetry shell
```

**Executando com Docker Compose**

Para subir containers (por exemplo um servidor PostgreSQL/MySQL conforme configuração):

```bash
docker-compose up -d
```

Verifique os serviços com `docker-compose ps` e os logs com `docker-compose logs -f`.

**Uso dos scripts e SQL**
- Restaurar dumps SQL em um banco (exemplo):

```bash
# adaptar comando ao SGBD (psql, mysql, sqlite)
psql -h <host> -U <user> -d <db> -f dados/mercadokwanza_p1.sql
```

- Executar scripts Python em `scripts/` (exemplo):

```bash
python scripts/migracao.py
python scripts/transacao.py
```

- Scripts SQL utilitários: abra e execute conforme seu cliente SQL: [scripts/defesa.sql](scripts/defesa.sql), [scripts/replicacao.sql](scripts/replicacao.sql).

**Boas práticas**
- Versionar mudanças de esquema e migracões em arquivos separados.
- Testar scripts em ambiente isolado (Docker) antes de aplicar em produção.

**Contato / Próximos passos**
- Se quiser, eu posso: adicionar `requirements.txt` ou um `Makefile`, automatizar as migrações ou documentar cada script em detalhes.
