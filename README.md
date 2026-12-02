# 🏡 La Comarca — Web estática dockerizada

![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-alpine-009639?logo=nginx&logoColor=white)
![Docker Hub](https://img.shields.io/badge/Docker%20Hub-juanjesus111%2Fcomarca%3A1.0-blue)

> Proyecto de la práctica **PI-1 · Documentación y gestión del conocimiento**
> 2º CFGS ASIR · IES Politécnico Jesús Marín · Curso 2026-27

**La Comarca** es una página web estática ("Bienvenido a La Comarca") empaquetada en una **imagen Docker propia** basada en `nginx:alpine`, publicada en Docker Hub y desplegada en un VPS de OVH de dos formas: con `docker run` y con `docker compose`.

El nombre sigue la temática de *El Señor de los Anillos* que uso en toda mi infraestructura (servidores *mordor* y *sauron*); no tiene relación con el contenido técnico.

---

## 🚀 Inicio rápido

```bash
docker run -d --name comarca -p 8090:80 juanjesus111/comarca:1.0
```

Abrir en el navegador: `http://<IP-del-servidor>:8090`

---

## 🧰 Tecnologías

| Tecnología | Uso |
|---|---|
| **Nginx (alpine)** | Servidor web ligero que sirve el HTML estático |
| **Docker** | Empaquetado de la web en una imagen propia (`Dockerfile`) |
| **Docker Hub** | Registro público donde se publica la imagen `juanjesus111/comarca:1.0` |
| **Docker Compose** | Despliegue declarativo del servicio (`docker-compose.yml`) |
| **VPS OVH (Ubuntu)** | Servidor de producción (IP `141.227.179.52`) |
| **Mermaid.js** | Diagramas como código en esta documentación |

---

## 🌐 Entornos desplegados

| Contenedor | Método | URL |
|---|---|---|
| `comarca` | `docker run` | http://141.227.179.52:8090 |
| `comarca-compose` | `docker compose` | http://141.227.179.52:8091 |

---

## 📚 Documentación completa

| Documento | Contenido |
|---|---|
| [🏗️ Arquitectura](docs/architecture.md) | Diagramas de contenedores, red, flujo de construcción y publicación |
| [🚢 Despliegue](docs/deployment.md) | Guía paso a paso para desplegar desde cero |
| [📖 Manual de usuario y troubleshooting](docs/user_manual.md) | Uso, operación diaria y resolución de problemas |

---

## 📁 Estructura del repositorio

```
comarca/
├── README.md             ← Esta portada
├── Dockerfile            ← Definición de la imagen
├── docker-compose.yml    ← Despliegue con Compose
├── .dockerignore         ← Archivos excluidos de la imagen
├── index.html            ← La página web
└── docs/
    ├── architecture.md
    ├── deployment.md
    └── user_manual.md
```

---

## 🔎 Repositorio de referencia

Para estructurar esta documentación he tomado como referencia **[docker/awesome-compose](https://github.com/docker/awesome-compose)**, el repositorio oficial de Docker con ejemplos de Compose: cada ejemplo tiene un README con descripción, estructura de archivos, comandos de despliegue y resultado esperado.

---

## 👤 Autor

**Juan Jesús** — Docker Hub: [juanjesus111](https://hub.docker.com/u/juanjesus111)
