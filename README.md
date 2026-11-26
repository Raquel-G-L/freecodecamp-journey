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

| Módulo | Ejercicios | Estado | Última actualización |
| --- | --- | --- | --- |
| 00 · Proyectos iniciales | 5 | ✅ Importados | 2026-11-26 |
| 01 · HTML | — | ⏳ En curso | — |
| 02 · CSS | — | ⏳ Pendiente | — |
| 03 · JavaScript | — | ⏳ Pendiente | — |

> Actualiza esta tabla cuando cambies de módulo o cuando termines una sección.

---

## 📁 Estructura

```
freecodecamp-journey/
├── 00-proyectos-fcc/ # 5 proyectos iniciales importados (HTML y CSS)
├── 01-html/          # maquetación, semántica, formularios
├── 02-css/           # selectores, layout, flexbox, grid, responsive
├── 03-javascript/    # variables, funciones, DOM, eventos
└── scripts/
    ├── sync.ps1      # script principal
    └── sync.cmd      # envoltorio para Windows (evita bloqueos de PowerShell)
```

Un archivo por ejercicio. Ejemplos de nombre: `01-estructura-semantica.html`,
`02-formulario-validacion.html`, `03-contador-dom.js`.

---

## 🚀 Cómo subir un ejercicio

1. Termina el ejercicio en freeCodeCamp y copia tu código.
2. Pégalo en un archivo dentro de la carpeta del módulo correspondiente.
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
