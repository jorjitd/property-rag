from fastapi import FastAPI

app = FastAPI(title="Ingestion Service", version="0.1.0")

@app.get("/health")
def health() -> dict[str, str]:
    """ Liveness check: is the ingestion process up?"""
    return {"status": "ok", "service": "ingestion", "version": app.version}