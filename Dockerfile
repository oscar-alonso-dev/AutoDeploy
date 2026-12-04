
# 1. Imagen base: Python 3.12 ligero
FROM python:3.12-slim

# 2. Directorio de trabajo dentro del contenedor
WORKDIR /app

# 3. Copiar el archivo de dependencias
COPY requirements.txt .

# 4. Instalar las dependencias
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copiar el código de nuestra aplicación
COPY ./app ./app

# 6. Documentar el puerto que utiliza la aplicación
EXPOSE 8000

# 7. Comando que arranca la API
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
