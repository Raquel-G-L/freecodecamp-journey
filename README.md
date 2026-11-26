# freeCodeCamp — mi diario de aprendizaje

[![freeCodeCamp](https://img.shields.io/badge/freeCodeCamp-en%20curso-0a0a23)](
https://www.freecodecamp.org/)
[![HTML5](https://img.shields.io/badge/HTML5-E34F26?logo=html5&logoColor=white)](
https://developer.mozilla.org/es/docs/Web/HTML)
[![CSS3](https://img.shields.io/badge/CSS3-1572B6?logo=css3&logoColor=white)](
https://developer.mozilla.org/es/docs/Web/CSS)
[![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?logo=javascript&logoColor=black)](
https://developer.mozilla.org/es/docs/Web/JavaScript)

Cada archivo de este repositorio es un **ejercicio completado en
[freeCodeCamp](https://www.freecodecamp.org/learn/)**. Cada commit guarda la
fecha y el nombre del ejercicio, de modo que el avance queda visible en el
historial y en el gráfico de contribuciones.

---

## 📊 Progreso

| Proyecto | Tecnologías | Estado |
| --- | --- | --- |
| AppPhotoCat | HTML | ✅ Terminado |
| Cafe Menu | HTML, CSS | ✅ Terminado |
| Color Markers | HTML, CSS | ✅ Terminado |
| Formulario | HTML, CSS | ✅ Terminado |
| Formulario de registro | HTML, CSS | ✅ Terminado |

> Actualiza esta tabla cada vez que añadas un proyecto nuevo.

---

## 📁 Estructura

```
freecodecamp-journey/
├── 00-proyectos-fcc/   # todos los proyectos y ejercicios terminados
│   ├── AppPhotoCat/
│   ├── Cafe Menu/
│   ├── Color Markers/
│   ├── Formulario/
│   └── Formulario de registro/
└── scripts/            # se conserva: es lo que sube los cambios
    ├── sync.ps1
    └── sync.cmd
```

Una carpeta por proyecto. Ejemplos de nombre: `06-calculadora-js`,
`07-landing-page`, `08-automatizacion-python`.

---

## 🚀 Cómo subir un ejercicio

1. Termina el ejercicio en freeCodeCamp y copia tu código.
2. Crea una carpeta con su nombre dentro de `00-proyectos-fcc/` y pega ahí los archivos.
3. Desde la raíz del repositorio ejecuta:

```powershell
.\scripts\sync.cmd "nombre del ejercicio"
```

El script crea automáticamente un commit con el mensaje
`FCC: nombre del ejercicio (AAAA-MM-DD)` y lo sube a GitHub.

Si prefieres llamar directamente al script de PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\sync.ps1 "nombre del ejercicio"
```

> El archivo `.cmd` ya incluye el bypass, así que es la opción más cómoda.

---

## 🔧 Requisitos

- **Git**: instalado por separado o incluido en GitHub Desktop (el script
  detecta automáticamente la ruta de GitHub Desktop si `git` no está en el PATH).
- **PowerShell 5.1 o superior** (viene instalado con Windows).
- Tener creado el repositorio en GitHub y conectado como `origin`.

---

## 🆕 Configuración inicial (una sola vez)

1. Crea en GitHub un repositorio público llamado `freecodecamp-journey`
   **sin README ni licencia** (para evitar conflictos).
2. Dentro de esta carpeta ejecuta (el bloque localiza el Git de GitHub Desktop
   automáticamente; si tienes Git instalado en el PATH, puedes usar `git` directamente):

```powershell
Set-Location 'C:\Users\User\Documents\freecodecamp-journey'
$git = (Get-ChildItem "$env:LOCALAPPDATA\GitHubDesktop" -Directory -Filter 'app-*' |
        Sort-Object Name -Descending | Select-Object -First 1).FullName + '\resources\app\git\cmd\git.exe'
& $git init -b main
& $git remote add origin https://github.com/Raquel-G-L/freecodecamp-journey.git
```

3. Sube la estructura inicial:

```powershell
.\scripts\sync.cmd "estructura inicial"
```

---

## 🔗 Enlaces

- GitHub: https://github.com/Raquel-G-L
- CV: https://raquel-g-l.github.io/cv/
- LinkedIn: https://www.linkedin.com/in/raquel-garc%C3%ADa-lara/

---

> Los proyectos grandes y de certificación se publican en su propio
> repositorio con demo en vivo. Aquí se guarda el día a día.
