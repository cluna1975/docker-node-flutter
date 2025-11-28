# Comandos Docker para Node.js + Flutter

## Opción 1: Dockerfile Multi-Stage (Todo en uno)
```bash
docker build -t app-fullstack -f Dockerfile .
docker run -p 3000:3000 app-fullstack
```

## Opción 2: Docker Compose (Servicios separados)
```bash
# Construir y levantar servicios
docker-compose up --build

# Detener servicios
docker-compose down

# Ver logs
docker-compose logs -f
```

## Opción 3: Dockerfiles individuales
```bash
# Backend
docker build -t backend-node -f Dockerfile.backend .
docker run -p 3000:3000 backend-node

# Frontend
docker build -t frontend-flutter -f Dockerfile.flutter .
docker run -p 80:80 frontend-flutter
```

## Estructura de carpetas requerida
```
docker-node-flutter/
├── backend/
│   ├── package.json
│   ├── server.js
│   └── ...
├── frontend/
│   ├── pubspec.yaml
│   ├── lib/
│   └── ...
├── Dockerfile
├── Dockerfile.backend
├── Dockerfile.flutter
├── docker-compose.yml
├── nginx.conf
└── .dockerignore
```

## Volúmenes
```bash
# Ver volúmenes creados
docker volume ls

# Inspeccionar volumen
docker volume inspect docker-node-flutter_backend-data
docker volume inspect docker-node-flutter_frontend-data

# Eliminar volúmenes
docker-compose down -v
```

## Notas
- El backend debe estar en carpeta `backend/`
- El frontend Flutter debe estar en carpeta `frontend/`
- Volumen `backend-data`: persiste datos del backend en `/app/data`
- Volumen `frontend-data`: persiste assets del frontend
- Ajusta los puertos según necesites
- Para producción, usa docker-compose
