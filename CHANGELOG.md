# Changelog

Todos los cambios notables en este proyecto serán documentados en este archivo.

El formato está basado en [Keep a Changelog](https://keepachangelog.com/es/1.0.0/),
y este proyecto adhiere a [Semantic Versioning](https://semver.org/lang/es/).

## [1.0.0] - 2026-02-12

### Agregado
- ✨ Soporte inicial para lenguaje GeneXus en Notepad++
- 📝 Resaltado de sintaxis para comandos principales (For Each, If, Do Case, etc.)
- 🎨 Esquema de colores optimizado con 8 categorías diferentes
- 🔧 Soporte para funciones integradas (Str, Len, Trim, YMD, etc.)
- 📊 Reconocimiento de tipos de datos (Attribute, Domain, Variable, etc.)
- 🌐 Palabras clave para Web y API (WebPanel, HTTPRequest, JSON, etc.)
- 💾 Palabras clave de base de datos (Table, Index, Foreign Key, etc.)
- 📅 Funciones de fecha/hora (Today, Now, ServerNow, etc.)
- 🎯 Eventos (Start, Refresh, Click, OnValidate, etc.)
- 📋 Propiedades y reglas (Default, Readonly, Valid Values, etc.)
- 💬 Soporte para comentarios de línea (//)
- 🔢 Reconocimiento de números
- 📄 Soporte para strings con delimitadores
- ⚙️ Operadores aritméticos y lógicos
- 📦 Instalador automático para Windows (.bat)
- 🐧 Instalador automático para Linux/Mac (.sh)
- 📚 Documentación completa (README.md)
- 📖 Guía de instalación detallada (INSTALL.md)
- ⚖️ Licencia MIT
- 🔄 Detección automática de archivos .gx y .prg
- 📁 Estructura de proyecto GitHub completa

### Características del Esquema de Colores
- **Comandos**: Azul negrita (For Each, If, Do Case)
- **Control de flujo**: Azul oscuro (Where, Order By)
- **Funciones**: Púrpura (Str, Len, Trim)
- **Tipos**: Verde azulado (Attribute, Domain)
- **Propiedades**: Rojo oscuro (Rules, Default)
- **Eventos**: Magenta (Start, Click)
- **Base de datos**: Marrón (Table, Index)
- **Web/API**: Verde oscuro (WebPanel, JSON)
- **Comentarios**: Verde cursiva
- **Strings**: Rojo
- **Números**: Naranja

### Palabras Clave Incluidas

#### Comandos (100+ comandos)
- Estructuras de control: For Each, Do Case, If, While
- Operaciones de datos: New, Delete, Call, Commit
- Salida: Print, PrintBlock, Msg
- Flujo: Return, Exit, Continue, Break

#### Funciones (80+ funciones)
- Strings: Str, Len, Trim, Upper, Lower, Substr
- Fechas: YMD, Today, Now, ServerNow, Hour, Day, Month
- Matemáticas: Round, Int, Abs, Sqrt
- Conversión: Val, ToChar, DToC, CToD
- UI: Confirm, Msg, MsgBox, Ask

#### Tipos y Estructuras
- Tipos básicos: Character, Numeric, Date, DateTime, Boolean
- Tipos avanzados: BLOB, Image, GeoPoint
- Objetos: Transaction, Procedure, WebPanel, DataProvider
- Estructuras: SDT, Collection, List

## [Unreleased]

### Planeado para futuras versiones
- [ ] Autocompletado (autocomplete) XML
- [ ] Snippets para patrones comunes
- [ ] Mejora del code folding
- [ ] Tema oscuro alternativo
- [ ] Validación básica de sintaxis
- [ ] Soporte para más extensiones de archivo
- [ ] Integración con GXtest keywords
- [ ] Palabras clave de GXflow
- [ ] API de GeneXus Server
- [ ] Función lists para navegación
- [ ] Soporte para pragmas y directivas
- [ ] Reconocimiento de SDTs complejos
- [ ] Highlighting de variables con &

---

## Formato de Versiones

### [Major.Minor.Patch] - YYYY-MM-DD

### Tipos de Cambios
- **Agregado**: Para nuevas funcionalidades
- **Cambiado**: Para cambios en funcionalidad existente
- **Deprecated**: Para funcionalidades que serán removidas
- **Removido**: Para funcionalidades removidas
- **Corregido**: Para corrección de bugs
- **Seguridad**: Para vulnerabilidades de seguridad

---

## Versionado

Este proyecto usa [Semantic Versioning](https://semver.org/):

- **MAJOR**: Cambios incompatibles en la API
- **MINOR**: Nueva funcionalidad compatible con versiones anteriores
- **PATCH**: Correcciones de bugs compatibles

Ejemplo: `1.2.3`
- `1` = Major version
- `2` = Minor version  
- `3` = Patch version

---

## Comparar Versiones

- [Unreleased](https://github.com/fcañete/genexus-notepadpp/compare/v1.0.0...HEAD)
- [1.0.0](https://github.com/fcañete/genexus-notepadpp/releases/tag/v1.0.0)

---

## Notas de Migración

### De desarrollo a 1.0.0
- Primera versión estable pública
- No requiere migración, instalación nueva

---

## Contribuyendo

Si deseas contribuir y agregar nuevas funcionalidades:

1. Haz fork del proyecto
2. Crea una rama para tu característica (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

Por favor actualiza el CHANGELOG con tus cambios en la sección `[Unreleased]`.

---

## Contacto

**Fernando Cañete** - Systems Analyst & GeneXus Developer

Para reportar bugs o solicitar features, abre un [Issue en GitHub](https://github.com/fcañete/genexus-notepadpp/issues).

---

Última actualización: 2026-02-12
