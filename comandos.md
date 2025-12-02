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
- `backend/`: Código del backend Node.js
- `frontend/`: Código del frontend Flutter

```bash
# Ver archivos
dir backend
dir frontend
```

## Notas
- Carpeta `backend/`: código Node.js enlazado al contenedor
- Carpeta `frontend/`: código Flutter enlazado al contenedor
- Los cambios en estas carpetas se reflejan en tiempo real
- Ajusta los puertos según necesites
