# n8n on Railway — Starter


Pronto para dar deploy do n8n no Railway, com Dockerfile, variáveis e instruções de persistência via PostgreSQL.


## 🚀 Deploy rápido (GitHub → Railway)
1. Crie um repositório no GitHub com os arquivos deste starter.
2. No Railway, clique em **New Project → Deploy from GitHub** e selecione o repo.
3. O Railway detectará o `Dockerfile` e fará o build/deploy.
4. Em **Variables**, configure:
- `N8N_ENCRYPTION_KEY` → gere com `openssl rand -hex 24`
- `N8N_BASIC_AUTH_PASSWORD` → escolha uma senha forte
- (Opcional) `WEBHOOK_URL` → `https://<seu-subdominio>.up.railway.app/`


## 💾 Persistência (PostgreSQL — recomendado)
> O filesystem do Railway é efêmero. Sem DB, você pode perder credenciais/flows após restart.


1. Em **+ New → Database → PostgreSQL**, crie um banco.
2. Copie as credenciais e, no serviço do n8n, adicione as variáveis:
```env
DB_TYPE=postgresdb
DB_POSTGRESDB_HOST=<host>
DB_POSTGRESDB_PORT=<port>
DB_POSTGRESDB_DATABASE=<database>
DB_POSTGRESDB_USER=<user>
DB_POSTGRESDB_PASSWORD=<password>