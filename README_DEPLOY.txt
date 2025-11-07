🚀 SMART MARKET - Deploy no Railway

1️⃣ Crie uma conta gratuita em https://railway.app

2️⃣ Suba o projeto no GitHub (incluindo este arquivo e todos os seus .py, templates e static).

3️⃣ No Railway:
   - Clique em "New Project" → "Deploy from GitHub Repo"
   - Escolha o repositório do Smart Market

4️⃣ Adicione o banco MySQL:
   - Clique em "New" → "Database" → "MySQL"
   - Copie as credenciais (host, user, password, database)

5️⃣ No projeto Flask no Railway:
   - Vá em Settings → Variables → Add Variable
     DB_HOST = (valor do host)
     DB_USER = (valor do user)
     DB_PASS = (valor do password)
     DB_NAME = (valor do database)

6️⃣ Deploy automático:
   Cada push no GitHub faz o Railway atualizar o app.
   Quando terminar, clique em “Open App” para ver o site online.

7️⃣ Para importar seu banco:
   - Gere um dump local com: mysqldump -u root -p smart_market > dump.sql
   - Depois, no terminal MySQL do Railway:
     mysql -h HOST -u USER -p DB_NAME < dump.sql
