FROM python:3.10-slim

# Define diretório de trabalho
WORKDIR /app

# Instala dependências
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copia o código da aplicação para /app
COPY . /app

# Expose porta (Render usa a env PORT)
EXPOSE 8000

# Define variáveis de ambiente para produção
ENV ENVIRONMENT=production
ENV GOOGLE_APPLICATION_CREDENTIALS=/firebase.json

# Roda FastAPI na porta definida pelo Render
# O Firebase será carregado de FIREBASE_CREDS (variável de ambiente)
# ou de /firebase.json se existir no build
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
