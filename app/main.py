
from fastapi import FastAPI

# Creamos la aplicación FastAPI
app = FastAPI(
    title="AutoDeploy API",
    description="Aplicación de demostración para practicar CI/CD y Docker",
    version="1.0.0"
)


# Endpoint principal
@app.get("/")
def home():
    return {
        "application": "AutoDeploy",
        "message": "Aplicación funcionando correctamente",
        "version": "1.0.0"
    }


# Endpoint de comprobación de salud
@app.get("/health")
def health():
    return {
        "status": "healthy"
    }
