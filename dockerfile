# Usa uma imagem oficial e leve do Python
FROM python:3.12-slim

# Define variáveis de ambiente para evitar a criação de arquivos .pyc e garantir
# que a saída do Python seja exibida diretamente no terminal (sem buffer)
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Define o diretório de trabalho dentro do container
WORKDIR /app

# Copia o arquivo de requisitos primeiro (aproveita o cache do Docker)
COPY requirements.txt /app/

# Instala as dependências do projeto
RUN pip install --upgrade pip && pip install -r requirements.txt

# Copia o resto do código do projeto para o diretório de trabalho
COPY . /app/

# Expõe a porta que o Django vai usar
EXPOSE 8000

# Comando para rodar a aplicação quando o container iniciar
# Para desenvolvimento, usamos o servidor embutido do Django.
# Para produção, você usaria algo como Gunicorn.
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]