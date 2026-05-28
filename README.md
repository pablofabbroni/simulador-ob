# BinaryOps — Simulador de Estrategias de Trading (Opciones Binarias)

Este proyecto es una herramienta interactiva diseñada para la gestión de riesgos, simulación determinística basada en Valor Esperado (EV) y control del plan de trading de opciones binarias con un win rate objetivo >65% y payout >85%.

La aplicación está construida de manera autocontenida en una única página (Single Page Application) con **HTML5, CSS3 moderno (con temas oscuros y glassmorphism) y Javascript Vanilla**.

---

## 🚀 Características Principales

- **Sesión Activa**: Registro de operaciones en tiempo real, cálculo automático de interés compuesto, gestión estricta de Stop Loss diario (-10%) y Take Profit diario (+15%).
- **Checklist Operativo**: Criterios de entrada rígidos y críticos para evitar el FOMO o el trading por revancha.
- **Simulador Determinístico**: Proyección matemática y diaria del capital basada en el valor esperado por operación.
- **Historial Global**: Registro de operaciones almacenado localmente en el dispositivo (`localStorage`).
- **Etapas de Escalado**: Un plan de 4 etapas progresivas (Consolidación, Crecimiento, Aceleración, Preservación) para escalar de manera responsable.

---

## 💻 Ejecución Local (Sin Docker)

Dado que es una aplicación web estática, puedes ejecutarla directamente en cualquier computadora:
1. Haz doble clic en el archivo `guia_trading.html` para abrirlo en tu navegador web preferido (Chrome, Edge, Firefox, Brave, etc.).
2. ¡Listo! Todo funciona localmente y guarda tu progreso en el navegador.

---

## 🛠️ Ejecución Local con Docker

Si quieres probar el contenedor localmente antes de desplegarlo en tu VPS (requiere tener **Docker Desktop** instalado y abierto):

1. **Construir y levantar la aplicación**:
   ```bash
   docker compose up -d
   ```
2. **Acceder a la aplicación**:
   Abre tu navegador e ingresa a: `http://localhost:8080`

3. **Detener el contenedor**:
   ```bash
   docker compose down
   ```

---

## 📁 Subir el Proyecto a tu GitHub

Sigue estos pasos desde la terminal de tu computadora en la carpeta de este proyecto para subirlo a tu repositorio de GitHub (`https://github.com/pablofabbroni/simulador-ob.git`):

1. **Inicializar el repositorio Git local**:
   ```bash
   git init
   ```

2. **Añadir los archivos del proyecto al área de preparación**:
   ```bash
   git add .
   ```

3. **Confirmar los cambios con un mensaje inicial**:
   ```bash
   git commit -m "feat: contenerización con Docker, gitignore y documentación de despliegue"
   ```

4. **Configurar la rama principal como `main`**:
   ```bash
   git branch -M main
   ```

5. **Vincular tu repositorio remoto de GitHub**:
   ```bash
   git remote add origin https://github.com/pablofabbroni/simulador-ob.git
   ```

6. **Subir tu código a GitHub** *(puede que te pida credenciales/token de GitHub)*:
   ```bash
   git push -u origin main
   ```

---

## 🌐 Despliegue en el VPS (con Docker y Docker Compose)

Una vez que hayas subido el proyecto a GitHub, conéctate a tu VPS por SSH y sigue estos pasos:

### 1. Requisitos Previos en el VPS
Asegúrate de tener instalados **Git**, **Docker** y **Docker Compose** en tu VPS. Si usas Ubuntu/Debian, puedes instalarlos rápidamente si no los tienes:
```bash
sudo apt update
sudo apt install -y git docker.io docker-compose
```

### 2. Clonar el Repositorio en el VPS
Clona el repositorio desde GitHub y muévete a la carpeta del proyecto:
```bash
git clone https://github.com/pablofabbroni/simulador-ob.git
cd simulador-ob
```

### 3. Levantar la Aplicación en Segundo Plano
Ejecuta Docker Compose para construir la imagen ligera de Nginx y arrancar el contenedor en segundo plano:
```bash
sudo docker-compose up -d --build
```

### 4. Acceder al Simulador
¡Eso es todo! Tu simulador ya estará corriendo y accesible desde la web. Puedes acceder ingresando la IP pública de tu VPS seguida del puerto `8080`:
```text
http://TU_VPS_IP:8080
```
*(Nota: Asegúrate de que el puerto `8080` esté abierto en el firewall de tu VPS/proveedor de hosting, como AWS, DigitalOcean, Hetzner, etc.)*

---

## 🔄 Cómo Actualizar la Aplicación en el VPS

Cuando realices modificaciones locales en `guia_trading.html`:

1. **En tu PC local**: Guarda los cambios, confírmalos y súbelos a GitHub:
   ```bash
   git add .
   git commit -m "update: descripción de tus cambios"
   git push origin main
   ```

2. **En tu VPS**: Conéctate por SSH, navega a la carpeta y actualiza el código con los comandos:
   ```bash
   cd simulador-ob
   git pull origin main
   sudo docker-compose up -d --build
   ```
   Docker Compose detectará los cambios en `guia_trading.html`, volverá a construir la imagen ligera de Nginx en segundos y recargará el contenedor de manera transparente y sin interrumpir el servicio.
