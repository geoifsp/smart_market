import mysql.connector
import mysql.connector.plugins.mysql_native_password
import os
import sys
import dotenv

if getattr(sys, 'frozen', False):
    base_path = os.path.dirname(sys.executable)
else:
    base_path = os.path.dirname(__file__)

dotenv_path = os.path.join(base_path, '.env')

 # print("Usando .env em:", dotenv_path)

dotenv.load_dotenv(dotenv_path)  # aqui SEMPRE passando dotenv_path

 # print("passou o  .env em:", dotenv_path)
 
def get_connection():
    import mysql.connector
    try:
        return mysql.connector.connect(
            host=os.getenv("DB_HOST"),
            user=os.getenv("DB_USER"),
            password=os.getenv("DB_PASSWORD"),
            database=os.getenv("DB_NAME"),
            autocommit=os.getenv("DB_AUTOCOMMIT")
        )
    except mysql.connector.Error as err:
        print("Erro ao conectar ao banco de dados:", err)
        sys.exit(1)
		