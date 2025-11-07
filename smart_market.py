import os
import sys
import mysql.connector
from dotenv import load_dotenv

# from dotenv import load_dotenv
import dbconfig
from dbconfig import get_connection

from functools import wraps
from datetime import datetime
from flask import Flask, render_template, request, redirect, abort, jsonify, redirect, url_for, flash
from flask_sqlalchemy import SQLAlchemy
from flask_login import LoginManager, login_user, logout_user, login_required, current_user, UserMixin

import warnings
from sqlalchemy import exc as sa_exc
warnings.simplefilter("default")
warnings.simplefilter("ignore", category=sa_exc.LegacyAPIWarning)

from werkzeug.security import generate_password_hash, check_password_hash

import dotenv

if getattr(sys, 'frozen', False):
    base_path = os.path.dirname(sys.executable)
else:
    base_path = os.path.dirname(__file__)

dotenv_path = os.path.join(base_path, '.env')

# print("Usando .env em:", dotenv_path)

# aqui SEMPRE passando dotenv_path

dotenv.load_dotenv(dotenv_path)

# print("passou o  .env em:", dotenv_path)


# Configurações iniciais
# load_dotenv()
# if getattr(sys, 'frozen', False):
  #  base_path = os.path.dirname(sys.executable)
# else:
  #  base_path = os.path.dirname(__file__)

# dotenv_path = os.path.join(base_path, '.env')
# load_dotenv(dotenv_path)

app = Flask(__name__)
app.secret_key = os.getenv('SECRET_KEY')

# Configuração MySQL (ajuste o usuário e senha se necessário)
# app.secret_key = 'SmartMarketSecreta123'

app.config['SQLALCHEMY_DATABASE_URI'] = 'mysql+pymysql://root:VpG38%23404@localhost/smart_market'
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

##db = SQLAlchemy(app)
##login_manager = LoginManager(app)

# Login manager
login_manager = LoginManager()

db = SQLAlchemy(app)
login_manager = LoginManager(app)

login_manager.init_app(app)
login_manager.login_view = 'login'

# ======================================================
#  MODELOS DO BANCO (refletindo suas tabelas reais)
# ======================================================
# nao necessaria agora - desativado nao usar
# Classe Usuario
# class Usuario(db.Model):
#   __tablename__ = 'usuarios'
#   usuario = db.Column(db.String(50), primary_key=True)
#  senha = db.Column(db.String(50))
# nivel = db.Column(db.String(20), default='caixa')

# Classe Venda
class Venda(db.Model):
    __tablename__ = 'vendas'
    id = db.Column(db.Integer, primary_key=True)
    usuario = db.Column(db.String(50))
    data = db.Column(db.DateTime)
    total = db.Column(db.Numeric(10, 2))
    forma_pagamento = db.Column(db.String(50))
    itens = db.relationship('ItemVenda', backref='venda', lazy=True)

# Classe ItemVenda
class ItemVenda(db.Model):
    __tablename__ = 'itens_venda'
    venda_id = db.Column(db.Integer, db.ForeignKey('vendas.id'), primary_key=True)
    produto_codigo = db.Column(db.String(20), db.ForeignKey('produtos.codigo'), primary_key=True)
    quantidade = db.Column(db.Integer)
    preco_unitario = db.Column(db.Numeric(10, 2))
    produto = db.relationship('Produto', backref='itens_venda')

# Classe Produto
class Produto(db.Model):
    __tablename__ = 'produtos'
    codigo = db.Column(db.String(20), primary_key=True)
    nome = db.Column(db.String(100))
    categoria = db.Column(db.String(100))
    preco_custo = db.Column(db.Numeric(10, 2))
    preco_venda = db.Column(db.Numeric(10, 2))
    estoque = db.Column(db.Integer)
    unidade = db.Column(db.String(20))
    imagem_url = db.Column(db.String(255))

# global usuarionome, nivel (desativado)

# Classe Usuario
# Modelo de usuário
class Usuario(UserMixin):
    def __init__(self, usuario, nivel):
        self.id = usuario
        self.nivel = nivel


# load_user
@login_manager.user_loader
def load_user(usuario):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM usuarios WHERE usuario = %s", (usuario,))
    user = cursor.fetchone()
    cursor.close()
    conn.close()
    if user:
        return Usuario(user['usuario'], user['nivel'])
    return None

# acesso_restrito
# Decorador de acesso
def acesso_restrito(*niveis):
    def wrapper(f):
        @wraps(f)
        def decorated_function(*args, **kwargs):
            if not current_user.is_authenticated or current_user.nivel not in niveis:
                return abort(403)
            return f(*args, **kwargs)
        return decorated_function
    return wrapper

	
# login	
# ======================================================
# LOGIN
# ======================================================
@app.route('/', methods=['GET', 'POST'])
def login():
    global usuarionome, nivel
    if request.method == 'POST':
        usuario = request.form['usuario']
        senha = request.form['senha']

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM usuarios WHERE usuario = %s", (usuario,))
        user = cursor.fetchone()
        cursor.close()
        conn.close()

        if user and check_password_hash(user['senha'], senha):
            nivel = user['nivel']
            usuarionome = user['usuario']
            login_user(Usuario(user['usuario'], user['nivel']))
            flash(f"Bem-vindo, {usuario}!", "success")
            return redirect('/smart_market')
        else:
            flash("Usuário ou senha inválidos. Tente novamente.", "danger")

    return render_template('login.html')
	
# registrar_cliente
# ======================================================
# CADASTRO DE NOVO CLIENTE (autocadastro)
# ======================================================
@app.route('/registrar_cliente', methods=['GET', 'POST'])
def registrar_cliente():
    if request.method == 'POST':
        usuario = request.form['usuario']
        senha = request.form['senha']

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        # Verifica se já existe o usuário
        cursor.execute("SELECT * FROM usuarios WHERE usuario = %s", (usuario,))
        existente = cursor.fetchone()
        if existente:
            flash("Usuário já existe. Escolha outro nome.", "warning")
            cursor.close()
            conn.close()
            return redirect(url_for('registrar_cliente'))

        # Criptografa senha antes de salvar
        senha_hash = generate_password_hash(senha)

        cursor.execute(
            "INSERT INTO usuarios (usuario, senha, nivel) VALUES (%s, %s, 'cliente')",
            (usuario, senha_hash)
        )
        conn.commit()
        cursor.close()
        conn.close()

        flash("Conta criada com sucesso! Faça login para continuar.", "success")
        return redirect(url_for('login'))

    return render_template('registrar_cliente.html')

	
# egistrar_clienteOld - Registrar usuario perfil de cliente
@app.route('/registrar_clienteOld', methods=['GET', 'POST'])
def registrar_clienteOld():
    if request.method == 'POST':
        usuario = request.form['usuario']
        senha = request.form['senha']

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        # Verifica se o usuário já existe
        cursor.execute("SELECT * FROM usuarios WHERE usuario = %s", (usuario,))
        existente = cursor.fetchone()

        if existente:
            flash("Usuário já existe. Escolha outro nome.", "warning")
            cursor.close()
            conn.close()
            return redirect(url_for('registrar_cliente'))

        # Cadastra novo cliente
        cursor.execute(
            "INSERT INTO usuarios (usuario, senha, nivel) VALUES (%s, %s, 'cliente')",
            (usuario, senha)
        )
        conn.commit()
        cursor.close()
        conn.close()

        flash("Conta criada com sucesso! Faça login para continuar.", "success")
        return redirect(url_for('login'))

    return render_template('registrar_cliente.html')

# cadastrar_usuario
# ======================================================
# CADASTRAR USUÁRIO (apenas admin)
# ======================================================
@app.route('/cadastrar_usuario', methods=['GET', 'POST'])
@acesso_restrito('admin')
def cadastrar_usuario():
    if request.method == 'POST':
        usuario = request.form['usuario']
        senha = request.form['senha']
        nivel = request.form['nivel']

        senha_hash = generate_password_hash(senha)

        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("INSERT INTO usuarios (usuario, senha, nivel) VALUES (%s, %s, %s)",
                       (usuario, senha_hash, nivel))
        conn.commit()
        cursor.close()
        conn.close()

        flash("Usuário cadastrado com sucesso!", "success")
        return redirect('/admin_usuarios')
    return render_template('cadastrar_usuario.html')

# esqueci_senha
@app.route('/esqueci_senha', methods=['GET', 'POST'])
def esqueci_senha():
    if request.method == 'POST':
        usuario = request.form['usuario']
        nova_senha = request.form['nova_senha']

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM usuarios WHERE usuario = %s", (usuario,))
        user = cursor.fetchone()

        if not user:
            flash("Usuário não encontrado. Verifique o nome e tente novamente.", "danger")
            cursor.close()
            conn.close()
            return redirect(url_for('esqueci_senha'))

        # Atualiza senha com hash
        senha_hash = generate_password_hash(nova_senha)
        cursor.execute("UPDATE usuarios SET senha=%s WHERE usuario=%s", (senha_hash, usuario))
        conn.commit()

        cursor.close()
        conn.close()

        flash("Senha redefinida com sucesso! Faça login novamente.", "success")
        return redirect(url_for('login'))

    return render_template('esqueci_senha.html')


# editar_usuario
# ======================================================
# EDITAR USUÁRIO (apenas admin)
# ======================================================
@app.route('/editar_usuario/<usuario>', methods=['GET', 'POST'])
@acesso_restrito('admin')
def editar_usuario(usuario):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    if request.method == 'POST':
        senha = request.form['senha']
        nivel = request.form['nivel']

        senha_hash = generate_password_hash(senha)

        cursor.execute("UPDATE usuarios SET senha=%s, nivel=%s WHERE usuario=%s",
                       (senha_hash, nivel, usuario))
        conn.commit()
        cursor.close()
        conn.close()

        flash("Usuário atualizado com sucesso!", "success")
        return redirect('/admin_usuarios')

    cursor.execute("SELECT * FROM usuarios WHERE usuario = %s", (usuario,))
    u = cursor.fetchone()
    cursor.close()
    conn.close()
    return render_template('editar_usuario.html', usuario=u)


# admin_atualizar_senhas - Atualizar_senhas antigas para formato criptografado
# usei uma única vez. nao usar mais..
@app.route('/admin_atualizar_senhas', methods=['GET', 'POST'])
@acesso_restrito('admin')
def admin_atualizar_senhas():
    """
    Rota administrativa que executa a atualização das senhas antigas (texto puro)
    para o formato criptografado PBKDF2.
    Só acessível a usuários com nível 'admin'.
    """
    if request.method == 'POST':
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT usuario, senha FROM usuarios")
        usuarios = cursor.fetchall()

        atualizados = 0
        for u in usuarios:
            if not u['senha'].startswith('pbkdf2:'):
                senha_hash = generate_password_hash(u['senha'])
                cursor.execute("UPDATE usuarios SET senha = %s WHERE usuario = %s", (senha_hash, u['usuario']))
                atualizados += 1

        conn.commit()
        cursor.close()
        conn.close()

        # Registro no log
        log_path = os.path.join(os.path.dirname(__file__), "senhas_atualizadas.log")
        with open(log_path, "a", encoding="utf-8") as log:
            log.write(f"\n[{datetime.now().strftime('%d/%m/%Y %H:%M:%S')}] Atualização feita via painel admin: {atualizados} senha(s) convertidas.\n")

        flash(f"{atualizados} senha(s) atualizadas com sucesso!", "success")
        return redirect(url_for('admin_usuarios'))

    return render_template('admin_atualizar_senhas.html')

# Logout
@app.route('/logout')
@login_required
def logout():
    logout_user()
    return redirect('/')

# smart_market - busca Lista de produtos
@app.route('/smart_market')
@login_required
def smart_market():
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT imagem_url,codigo, nome, categoria, preco_venda, estoque, unidade FROM produtos")
    produtos = cursor.fetchall()
    cursor.close()
    conn.close()
    return render_template('smart_market.html', produtos=produtos)

# admin_produtos  - Painel admin de produtos
@app.route('/admin_produtos')
@acesso_restrito('admin', 'gerente')
def admin_produtos():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM produtos ORDER BY nome")
    produtos = cursor.fetchall()
    cursor.close()
    conn.close()
    return render_template('admin_produtos.html', produtos=produtos)

# Cadastrar produto
@app.route('/cadastrar_produto', methods=['GET', 'POST'])
@acesso_restrito('admin', 'gerente')
def cadastrar_produto():
    if request.method == 'POST':
        dados = (
            request.form['codigo'],
            request.form['nome'],
            request.form['categoria'],
            request.form['preco_custo'],
            request.form['preco_venda'],
            request.form['estoque'],
            request.form['unidade'],
            request.form['imagem_url']
        )
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("""
            INSERT INTO produtos (codigo, nome, categoria, preco_custo, preco_venda, estoque, unidade, imagem_url)
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
        """, dados)
        conn.commit()
        cursor.close()
        conn.close()
        return redirect('/admin_produtos')
    return render_template('cadastrar_produto.html')

# Editar produto
@app.route('/editar_produto/<codigo>', methods=['GET', 'POST'])
@acesso_restrito('admin', 'gerente')
def editar_produto(codigo):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    if request.method == 'POST':
        dados = (
            request.form['nome'],
            request.form['categoria'],
            request.form['preco_custo'],
            request.form['preco_venda'],
            request.form['estoque'],
            request.form['unidade'],
            request.form['imagem_url'],
            codigo
        )
        cursor.execute("""
            UPDATE produtos SET nome=%s,categoria=%s, preco_custo=%s, preco_venda=%s, estoque=%s, unidade=%s, imagem_url=%s
            WHERE codigo=%s
        """, dados)
        conn.commit()
        cursor.close()
        conn.close()
        return redirect('/admin_produtos')

    cursor.execute("SELECT * FROM produtos WHERE codigo = %s", (codigo,))
    produto = cursor.fetchone()
    cursor.close()
    conn.close()
    return render_template('editar_produto.html', produto=produto)

# Excluir produto
@app.route('/excluir_produto/<codigo>')
@acesso_restrito('admin')
def excluir_produto(codigo):
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM produtos WHERE codigo = %s", (codigo,))
    conn.commit()
    cursor.close()
    conn.close()
    return redirect('/admin_produtos')

# Estoque
@app.route('/estoque', methods=['GET', 'POST'])
@acesso_restrito('admin', 'gerente')
def estoque():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    
    # Buscar produtos
    cursor.execute("SELECT codigo, nome, estoque FROM produtos ORDER BY nome ASC")
    produtos = cursor.fetchall()

    if request.method == 'POST':
        codigo = request.form['produto']
        tipo = request.form['tipo_movimento']
        quantidade = int(request.form['quantidade'])

        # Buscar estoque atual
        cursor.execute("SELECT estoque FROM produtos WHERE codigo = %s", (codigo,))
        produto = cursor.fetchone()

        if not produto:
            flash("Produto não encontrado.", "danger")
            return redirect(url_for('estoque'))

        estoque_atual = int(produto['estoque'])

        if tipo == 'entrada':
            novo_estoque = estoque_atual + quantidade
        elif tipo == 'saida':
            if estoque_atual == 0:
                flash("Estoque zerado! Não é possível fazer saída.", "warning")
                return redirect(url_for('estoque'))
            elif quantidade > estoque_atual:
                flash("Quantidade de saída maior que o estoque disponível!", "danger")
                return redirect(url_for('estoque'))
            else:
                novo_estoque = estoque_atual - quantidade
        else:
            flash("Tipo de movimento inválido.", "danger")
            return redirect(url_for('estoque'))

        # Atualizar saldo do estoque
        cursor.execute("UPDATE produtos SET estoque = %s WHERE codigo = %s", (novo_estoque, codigo))
        conn.commit()

        flash(f"Movimento de {tipo.upper()} realizado com sucesso! Estoque atualizado para {novo_estoque}.", "success")
        cursor.close()
        conn.close()
        return redirect(url_for('estoque'))

    cursor.close()
    conn.close()
    return render_template('estoque.html', produtos=produtos)


# vendas 
@app.route('/vendas', methods=['GET', 'POST'])
@acesso_restrito('admin', 'gerente', 'caixa', 'cliente')
def vendas():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM produtos")
    produtos = cursor.fetchall()

    perfil = nivel     # ex: 'cliente', 'caixa', etc.
    usuario = usuarionome   # nome de login do usuário

    if request.method == 'POST':
        produto = request.form.getlist('produto')
        quantidade = request.form.getlist('quantidade')
        forma_pagamento = request.form.get('forma_pagamento', None)
        total = 0
        data = datetime.now()

        for i in range(len(produto)):
            for p in produtos:
                if p['codigo'] == produto[i]:
                    total += int(quantidade[i]) * float(p['preco_venda'])

        status = 'reserva' if perfil == 'cliente' else 'finalizada'

        cursor.execute("""
            INSERT INTO vendas (data, total, forma_pagamento, usuario, status)
            VALUES (%s, %s, %s, %s, %s)
        """, (data, total, forma_pagamento, usuario, status))
        venda_id = cursor.lastrowid

        for i in range(len(produto)):
            for p in produtos:
                if p['codigo'] == produto[i]:
                    cursor.execute("""
                        INSERT INTO itens_venda (venda_id, produto_codigo, quantidade, preco_unitario)
                        VALUES (%s, %s, %s, %s)
                    """, (venda_id, produto[i], quantidade[i], p['preco_venda']))

                    if status == 'finalizada':
                        cursor.execute("""
                            UPDATE produtos SET estoque = estoque - %s WHERE codigo = %s
                        """, (quantidade[i], produto[i]))

        conn.commit()
        cursor.close()
        conn.close()

        if status == 'reserva':
            # flash("Venda reserva registrada! O caixa será notificado.", "info")
            return redirect(url_for('vendas'))
        else:
            return redirect(url_for('comprovante_venda', venda_id=venda_id))

    cursor.close()
    conn.close()
    return render_template('vendas.html', produtos=produtos)


#
# vendas reserva
@app.route('/vendas_reserva', methods=['GET', 'POST'])
@acesso_restrito('admin', 'gerente', 'caixa', 'cliente')
def vendas_reserva():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM produtos")
    produtos = cursor.fetchall()

    perfil = nivel     # ex: 'cliente', 'caixa', etc.
    usuario = usuarionome   # nome de login do usuário

    if request.method == 'POST':
        produto = request.form.getlist('produto')
        quantidade = request.form.getlist('quantidade')
        forma_pagamento = request.form.get('forma_pagamento', None)
        total = 0
        data = datetime.now()

        for i in range(len(produto)):
            for p in produtos:
                if p['codigo'] == produto[i]:
                    total += int(quantidade[i]) * float(p['preco_venda'])

        status = 'reserva' if perfil == 'cliente' else 'finalizada'

        cursor.execute("""
            INSERT INTO vendas (data, total, forma_pagamento, usuario, status)
            VALUES (%s, %s, %s, %s, %s)
        """, (data, total, forma_pagamento, usuario, status))
        venda_id = cursor.lastrowid

        for i in range(len(produto)):
            for p in produtos:
                if p['codigo'] == produto[i]:
                    cursor.execute("""
                        INSERT INTO itens_venda (venda_id, produto_codigo, quantidade, preco_unitario)
                        VALUES (%s, %s, %s, %s)
                    """, (venda_id, produto[i], quantidade[i], p['preco_venda']))

                    if status == 'finalizada':
                        cursor.execute("""
                            UPDATE produtos SET estoque = estoque - %s WHERE codigo = %s
                        """, (quantidade[i], produto[i]))

        conn.commit()
        cursor.close()
        conn.close()

        if status == 'reserva':
            flash("Venda reserva registrada! O caixa será notificado.", "info")
            return redirect(url_for('vendas_reserva'))
        else:
            return redirect(url_for('comprovante_venda', venda_id=venda_id))

    cursor.close()
    conn.close()
    return render_template('vendas_reserva.html', produtos=produtos)


#
# comprovante de venda 
@app.route('/comprovante/<int:venda_id>')
@login_required
def comprovante_venda(venda_id):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)

    # Buscar dados da venda
    cursor.execute("SELECT * FROM vendas WHERE id = %s", (venda_id,))
    venda = cursor.fetchone()

    # Buscar itens da venda
    cursor.execute("""
        SELECT iv.quantidade, iv.preco_unitario, p.nome
        FROM itens_venda iv
        JOIN produtos p ON p.codigo = iv.produto_codigo
        WHERE iv.venda_id = %s
    """, (venda_id,))
    itens = cursor.fetchall()

    cursor.close()
    conn.close()

    return render_template('comprovante.html', venda=venda, itens=itens)



# relatorio_vendas - Relatório por data
@app.route('/relatorio_vendas', methods=['GET', 'POST'])
@acesso_restrito('admin', 'gerente','caixa')
def relatorio_vendas():
    vendas = []
    total_periodo = 0
    if request.method == 'POST':
        data_inicio = request.form['data_inicio']
        data_fim = request.form['data_fim']
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT * FROM vendas
            WHERE data BETWEEN %s AND %s
            ORDER BY data DESC
        """, (data_inicio + " 00:00:00", data_fim + " 23:59:59"))
        vendas = cursor.fetchall()
        total_periodo = sum(v['total'] for v in vendas)
        cursor.close()
        conn.close()
    return render_template('relatorio_vendas.html', vendas=vendas, total=total_periodo)


# detalhes_venda_modal
@app.route('/detalhes_venda_modal/<int:venda_id>')
@login_required
def detalhes_venda_modal(venda_id):
    from sqlalchemy.orm import joinedload
    venda = Venda.query.options(joinedload(Venda.itens).joinedload(ItemVenda.produto)).get_or_404(venda_id)
    itens = venda.itens
    return render_template('detalhes_venda_modal.html', venda=venda, itens=itens)


# detalhes_venda
@app.route('/detalhes_venda/<int:venda_id>')
@login_required
def detalhes_venda(venda_id):
    venda = Venda.query.get_or_404(venda_id)
    itens = ItemVenda.query.filter_by(venda_id=venda.id).all()
    return render_template('detalhes_venda.html', venda=venda, itens=itens)


# detalhes_venda_json

# ======================================================
# ROTA PARA EXIBIR DETALHES DE UMA VENDA (JSON)
# ======================================================
@app.route('/detalhes_venda_json/<int:venda_id>')
@login_required
def detalhes_venda_json(venda_id):
    venda = Venda.query.get_or_404(venda_id)
    itens = ItemVenda.query.filter_by(venda_id=venda.id).all()

    dados = {
        "id": venda.id,
		"usuario": venda.usuario,
        "data": venda.data.strftime("%d/%m/%Y %H:%M") if venda.data else "",
        "forma_pagamento": venda.forma_pagamento,
        "total": float(venda.total),
        "itens": []
    }

    for item in itens:
        produto = Produto.query.get(item.produto_codigo)
        dados["itens"].append({
            "codigo": produto.codigo if produto else item.produto_codigo,
            "nome": produto.nome if produto else "Produto não encontrado",
            "preco_unitario": float(item.preco_unitario),
            "quantidade": item.quantidade,
            "total_item": float(item.preco_unitario) * item.quantidade
        })

    return jsonify(dados)

# Produtos mais vendidos
@app.route('/mais_vendidos')
@acesso_restrito('admin', 'gerente','caixa')
def mais_vendidos():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("""
        SELECT p.codigo,
               p.nome,
               SUM(iv.quantidade) AS total_vendido,
               SUM(iv.quantidade * iv.preco_unitario) AS total_valor
        FROM itens_venda iv
        JOIN produtos p ON iv.produto_codigo = p.codigo
        GROUP BY p.codigo, p.nome
        ORDER BY total_vendido DESC
        LIMIT 10
    """)
    produtos = cursor.fetchall()
    cursor.close()
    conn.close()
    return render_template('mais_vendidos.html', produtos=produtos)


# vendas_reservas
@app.route('/reservas')
@acesso_restrito('admin', 'gerente', 'caixa','cliente')
def reservas():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("""
        SELECT v.id, v.data, v.total, v.usuario, u.usuario AS cliente_nome
        FROM vendas v
        LEFT JOIN usuarios u ON v.usuario = u.usuario
        WHERE v.status = 'reserva'
        ORDER BY v.data DESC
    """)
    reservas = cursor.fetchall()

    cursor.close()
    conn.close()
    return render_template('reservas.html', reservas=reservas)


# finalizar_reserva
@app.route('/finalizar_reserva/<int:venda_id>', methods=['GET', 'POST'])
@acesso_restrito('admin', 'gerente', 'caixa')
def finalizar_reserva(venda_id):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)

    # Buscar venda e itens
    cursor.execute("SELECT * FROM vendas WHERE id = %s", (venda_id,))
    venda = cursor.fetchone()

    cursor.execute("""
        SELECT iv.*, p.nome 
        FROM itens_venda iv
        JOIN produtos p ON p.codigo = iv.produto_codigo
        WHERE iv.venda_id = %s
    """, (venda_id,))
    itens = cursor.fetchall()

    # Se o caixa confirmar o pagamento
    if request.method == 'POST':
        forma_pagamento = request.form['forma_pagamento']

        # Atualizar venda para finalizada
        cursor.execute("""
            UPDATE vendas
            SET status='finalizada', forma_pagamento=%s
            WHERE id=%s
        """, (forma_pagamento, venda_id))

        # Baixar estoque
        for it in itens:
            cursor.execute("""
                UPDATE produtos
                SET estoque = estoque - %s
                WHERE codigo = %s
            """, (it['quantidade'], it['produto_codigo']))

        conn.commit()
        cursor.close()
        conn.close()

        # Redireciona para o comprovante de pagamento
        return redirect(url_for('comprovante_venda', venda_id=venda_id))

    cursor.close()
    conn.close()
    return render_template('finalizar_reserva.html', venda=venda, itens=itens)


# Dashboard com gráficos
@app.route('/dashboard', methods=['GET', 'POST'])
@acesso_restrito('admin', 'gerente')
def dashboard():
    data_inicio = request.form.get('data_inicio')
    data_fim = request.form.get('data_fim')
    filtros = ""
    valores = ()
    if data_inicio and data_fim:
        filtros = "WHERE data BETWEEN %s AND %s"
        valores = (data_inicio + " 00:00:00", data_fim + " 23:59:59" )
# + " 00:00:00"
# + " 23:59:59"
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute(f"SELECT DATE(data) AS dia, SUM(total) AS total FROM vendas {filtros} GROUP BY dia ORDER BY dia", valores)
    vendas_dia = cursor.fetchall()

    cursor.execute(f"SELECT forma_pagamento, SUM(total) AS total FROM vendas {filtros} GROUP BY forma_pagamento", valores)
    por_pagamento = cursor.fetchall()
	
# limit 5
    cursor.execute(f"""
        SELECT p.nome, SUM(iv.quantidade) AS qtd
        FROM itens_venda iv
        JOIN vendas v ON v.id = iv.venda_id
        JOIN produtos p ON p.codigo = iv.produto_codigo
        {filtros.replace('data', 'v.data')}
        GROUP BY p.codigo ORDER BY qtd DESC LIMIT 10
    """, valores)
    mais_vendidos = cursor.fetchall()
    cursor.close()
    conn.close()

    return render_template('dashboard_otimizado_v3.html',
                           vendas_dia=vendas_dia,
                           por_pagamento=por_pagamento,
                           mais_vendidos=mais_vendidos)

# Histórico por produto
@app.route('/historico_produto/<codigo>')
@acesso_restrito('admin', 'gerente')
def historico_produto(codigo):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT nome FROM produtos WHERE codigo = %s", (codigo,))
    produto = cursor.fetchone()

    cursor.execute("""
        SELECT DISTINCT v.id AS venda_id, v.usuario, v.data, v.total, v.forma_pagamento
        FROM itens_venda iv
        JOIN vendas v ON v.id = iv.venda_id
        WHERE iv.produto_codigo = %s
        ORDER BY v.data DESC
    """, (codigo,))
    vendas = cursor.fetchall()

    venda_ids = [v['venda_id'] for v in vendas]
    itens_map = {}

    if venda_ids:
        placeholders = ", ".join(["%s"] * len(venda_ids))
        query = f"""
            SELECT iv.venda_id, iv.produto_codigo, p.nome AS produto_nome,
                   iv.quantidade, iv.preco_unitario
            FROM itens_venda iv
            JOIN produtos p ON iv.produto_codigo = p.codigo
            WHERE iv.venda_id IN ({placeholders})
            ORDER BY iv.venda_id
        """
        cursor.execute(query, tuple(venda_ids))
        itens = cursor.fetchall()
        for it in itens:
            itens_map.setdefault(it['venda_id'], []).append(it)

    cursor.close()
    conn.close()
    return render_template('historico_produto.html', produto=produto, vendas=vendas, itens_map=itens_map)


# Histórico por produto_mais_vendidos
@app.route('/historico_produto_mais_vendidos/<codigo>')
@acesso_restrito('admin', 'gerente')
def historico_produto_mais_vendidos(codigo):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT nome FROM produtos WHERE codigo = %s", (codigo,))
    produto = cursor.fetchone()

    cursor.execute("""
        SELECT DISTINCT v.id AS venda_id, v.usuario, v.data, v.total, v.forma_pagamento
        FROM itens_venda iv
        JOIN vendas v ON v.id = iv.venda_id
        WHERE iv.produto_codigo = %s
        ORDER BY v.data DESC
    """, (codigo,))
    vendas = cursor.fetchall()

    venda_ids = [v['venda_id'] for v in vendas]
    itens_map = {}

    if venda_ids:
        placeholders = ", ".join(["%s"] * len(venda_ids))
        query = f"""
            SELECT iv.venda_id, iv.produto_codigo, p.nome AS produto_nome,
                   iv.quantidade, iv.preco_unitario
            FROM itens_venda iv
            JOIN produtos p ON iv.produto_codigo = p.codigo
            WHERE iv.venda_id IN ({placeholders})
            ORDER BY iv.venda_id
        """
        cursor.execute(query, tuple(venda_ids))
        itens = cursor.fetchall()
        for it in itens:
            itens_map.setdefault(it['venda_id'], []).append(it)

    cursor.close()
    conn.close()
    return render_template('historico_produto_mais_vendidos.html', produto=produto, vendas=vendas, itens_map=itens_map)


# ADMINISTRAÇÃO DE USUÁRIOS (apenas admin)
# admin_usuarios
@app.route('/admin_usuarios')
@acesso_restrito('admin')
def admin_usuarios():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM usuarios")
    usuarios = cursor.fetchall()
    cursor.close()
    conn.close()
    return render_template('admin_usuarios.html', usuarios=usuarios)

# cadastrar_usuarioOld
@app.route('/cadastrar_usuarioOld', methods=['GET', 'POST'])
@acesso_restrito('admin')
def cadastrar_usuarioOld():
    if request.method == 'POST':
        usuario = request.form['usuario']
        senha = request.form['senha']
        nivel = request.form['nivel']
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("INSERT INTO usuarios (usuario, senha, nivel) VALUES (%s, %s, %s)", (usuario, senha, nivel))
        conn.commit()
        cursor.close()
        conn.close()
        return redirect('/admin_usuarios')
    return render_template('cadastrar_usuario.html')


#editar_usuarioOld
@app.route('/editar_usuarioOld/<usuario>', methods=['GET', 'POST'])
@acesso_restrito('admin')
def editar_usuarioOld(usuario):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    if request.method == 'POST':
        senha = request.form['senha']
        nivel = request.form['nivel']
        cursor.execute("UPDATE usuarios SET senha=%s, nivel=%s WHERE usuario=%s", (senha, nivel, usuario))
        conn.commit()
        cursor.close()
        conn.close()
        return redirect('/admin_usuarios')
    cursor.execute("SELECT * FROM usuarios WHERE usuario = %s", (usuario,))
    u = cursor.fetchone()
    cursor.close()
    conn.close()
    return render_template('editar_usuario.html', usuario=u)

# excluir_usuario
@app.route('/excluir_usuario/<usuario>')
@acesso_restrito('admin')
def excluir_usuario(usuario):
    if usuario == current_user.id:
        return "Você não pode excluir a si mesmo."
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM usuarios WHERE usuario = %s", (usuario,))
    conn.commit()
    cursor.close()
    conn.close()
    return redirect('/admin_usuarios')

# Inicia a aplicação
# debug ligado para depuração do codigo (True) 
if __name__ == '__main__':
    # app.run()
     app.run(debug=True)
