# Guía de Contribución

¡Gracias por tu interés en contribuir al proyecto GeneXus Language Package for Notepad++! 🎉

Esta guía te ayudará a entender cómo puedes contribuir al proyecto de manera efectiva.

## Tabla de Contenidos

- [Código de Conducta](#código-de-conducta)
- [¿Cómo puedo contribuir?](#cómo-puedo-contribuir)
- [Reportar Bugs](#reportar-bugs)
- [Sugerir Mejoras](#sugerir-mejoras)
- [Agregar Palabras Clave](#agregar-palabras-clave)
- [Pull Requests](#pull-requests)
- [Guía de Estilo](#guía-de-estilo)
- [Estructura del Proyecto](#estructura-del-proyecto)

## Código de Conducta

Este proyecto y todos los participantes están gobernados por nuestro Código de Conducta. Al participar, se espera que respetes este código.

Principios básicos:
- Ser respetuoso y considerado con otros contribuidores
- Aceptar críticas constructivas
- Enfocarse en lo que es mejor para la comunidad
- Mostrar empatía hacia otros miembros de la comunidad

## ¿Cómo puedo contribuir?

Hay muchas formas de contribuir al proyecto:

### 1. Reportar Bugs
Encontraste un problema? Por favor repórtalo!

### 2. Sugerir Mejoras
¿Tienes ideas para mejorar el paquete? Nos encantaría escucharlas.

### 3. Agregar Palabras Clave
¿Falta alguna palabra clave de GeneXus? Ayúdanos a completar la lista.

### 4. Mejorar la Documentación
La documentación siempre puede ser más clara y completa.

### 5. Traducir
Ayuda a traducir la documentación a otros idiomas.

## Reportar Bugs

Antes de crear un reporte de bug:
- Verifica que estás usando la última versión
- Revisa si el bug ya fue reportado en [Issues](https://github.com/fcañete/genexus-notepadpp/issues)
- Recolecta información sobre el bug

### Cómo reportar un bug

Crea un issue en GitHub con la siguiente información:

**Título:** Descripción breve y clara del problema

**Descripción del bug:**
```
Una descripción clara y concisa de qué es el bug.
```

**Para reproducir:**
```
Pasos para reproducir el comportamiento:
1. Abre Notepad++
2. Carga el archivo 'test.gx'
3. Ve al menú '...'
4. El error ocurre
```

**Comportamiento esperado:**
```
Descripción clara de lo que esperabas que sucediera.
```

**Screenshots:**
```
Si aplica, agrega screenshots para ayudar a explicar el problema.
```

**Ambiente:**
- OS: [ej. Windows 10, Ubuntu 20.04, macOS 12]
- Notepad++ Version: [ej. 8.4.5]
- GeneXus Language Package Version: [ej. 1.0.0]
- GeneXus Version: [ej. 16, 17, 18]

**Contexto adicional:**
```
Agrega cualquier otro contexto sobre el problema aquí.
```

## Sugerir Mejoras

Las sugerencias de mejoras son bienvenidas. Para sugerir una mejora:

1. **Verifica** que la mejora no haya sido sugerida antes
2. **Crea un issue** en GitHub con:
   - Título descriptivo
   - Explicación detallada de la mejora
   - Casos de uso
   - Beneficios esperados
   - Ejemplos de código si aplica

**Template para sugerencias:**

```markdown
### Título de la mejora

**Descripción:**
[Descripción clara de qué quieres que se agregue o mejore]

**Justificación:**
[Por qué esta mejora sería útil]

**Caso de uso:**
[Ejemplo de cómo se usaría esta mejora]

**Ejemplo:**
```genexus
// Código de ejemplo
```

**Alternativas consideradas:**
[Describe cualquier solución alternativa que hayas considerado]
```

## Agregar Palabras Clave

Si falta alguna palabra clave, función o comando de GeneXus:

### Proceso:

1. **Identifica la categoría** correcta:
   - Keywords1: Comandos (For Each, If, etc.)
   - Keywords2: Control de flujo (Where, Order By)
   - Keywords3: Funciones (Str, Len, etc.)
   - Keywords4: Tipos (Attribute, Domain)
   - Keywords5: Propiedades (Rules, Default)
   - Keywords6: Eventos (Start, Click)
   - Keywords7: Base de datos (Table, Index)
   - Keywords8: Web/API (WebPanel, JSON)

2. **Verifica** que la palabra clave no exista ya

3. **Crea un Pull Request** con:
   - La palabra clave agregada en la categoría correcta
   - Ejemplo de uso en código GeneXus
   - Versión de GeneXus donde aplica

### Template para agregar palabras clave:

```markdown
### Agregar palabra clave: [NOMBRE]

**Categoría:** Keywords[N] - [Descripción de la categoría]

**Palabra clave:** `NombreDeLaPalabraClave`

**Versión GeneXus:** [ej. 16+, todas]

**Ejemplo de uso:**
```genexus
// Código que muestra el uso de la palabra clave
```

**Documentación oficial:** [Link si existe]
```

## Pull Requests

### Proceso para crear un Pull Request:

1. **Fork** el repositorio
2. **Crea una rama** desde `main`:
   ```bash
   git checkout -b feature/nueva-caracteristica
   ```
   o
   ```bash
   git checkout -b fix/correccion-bug
   ```

3. **Realiza tus cambios**
   - Sigue la guía de estilo
   - Actualiza la documentación si es necesario
   - Agrega tu cambio al CHANGELOG.md en la sección [Unreleased]

4. **Haz commit** de tus cambios:
   ```bash
   git commit -m "feat: agregar soporte para nueva función X"
   ```

5. **Push** a tu fork:
   ```bash
   git push origin feature/nueva-caracteristica
   ```

6. **Abre un Pull Request** en GitHub

### Convenciones para mensajes de commit:

Usamos [Conventional Commits](https://www.conventionalcommits.org/):

```
tipo(alcance): descripción corta

Descripción más detallada si es necesaria.
```

**Tipos:**
- `feat`: Nueva característica
- `fix`: Corrección de bug
- `docs`: Cambios en documentación
- `style`: Cambios de formato (espacios, punto y coma, etc.)
- `refactor`: Refactorización de código
- `test`: Agregar o modificar tests
- `chore`: Cambios en build, configuración, etc.

**Ejemplos:**
```
feat(keywords): agregar funciones de date/time de GeneXus 18
fix(colors): corregir color de comentarios en tema oscuro
docs(readme): actualizar instrucciones de instalación
```

### Checklist antes de enviar PR:

- [ ] El código funciona correctamente
- [ ] He probado mis cambios
- [ ] He actualizado la documentación
- [ ] He agregado mi cambio al CHANGELOG.md
- [ ] El commit sigue las convenciones
- [ ] Los archivos XML son válidos

## Guía de Estilo

### Archivo XML (GeneXus.xml)

1. **Indentación:** 4 espacios
2. **Nombres:** CamelCase para Keywords
3. **Orden:** Alfabético dentro de cada categoría
4. **Formato:**
   ```xml
   <Keywords name="Keywords1">palabra1 palabra2 palabra3</Keywords>
   ```

### Documentación (Markdown)

1. **Títulos:** Usar # para nivel 1, ## para nivel 2, etc.
2. **Código:** Usar bloques de código con el lenguaje especificado
3. **Listas:** Usar - para listas no ordenadas
4. **Enlaces:** Usar [texto](url) para enlaces

### Colores

Mantener consistencia con el esquema de colores existente:

```xml
<!-- Comandos - Azul #0000FF -->
<!-- Funciones - Púrpura #8000FF -->
<!-- Comentarios - Verde #008000 -->
<!-- Strings - Rojo #FF0000 -->
<!-- etc. -->
```

## Estructura del Proyecto

```
genexus-notepadpp/
├── GeneXus.xml              # Archivo principal UDL
├── README.md                # Documentación principal
├── LICENSE                  # Licencia MIT
├── INSTALL.md               # Guía de instalación
├── CHANGELOG.md             # Historial de cambios
├── CONTRIBUTING.md          # Esta guía
├── .gitignore              # Archivos ignorados por git
├── install-genexus-udl.bat # Instalador Windows
└── install-genexus-udl.sh  # Instalador Linux/Mac
```

## Testing

Antes de enviar cambios, prueba:

1. **Instalación:** El instalador funciona correctamente
2. **Import:** Se puede importar el XML desde Notepad++
3. **Sintaxis:** El resaltado funciona para todos los grupos de keywords
4. **Archivos:** .gx y .prg se detectan automáticamente
5. **Ejemplos:** El código de ejemplo se renderiza correctamente

### Código de ejemplo para testing:

```genexus
// Test completo de sintaxis GeneXus
For Each Customer
    Where CustomerActive = 1
    Order CustomerName
    
    &Name = CustomerName.Trim()
    &Date = Today()
    &Amount = InvoiceAmount
    
    If &Amount > 1000
        Msg("VIP: " + &Name)
    Else
        Print("Regular: " + &Name)
    Endif
    
    Do Case
        Case &Amount < 100
            &Category = "Bronze"
        Case &Amount < 500
            &Category = "Silver"
        Otherwise
            &Category = "Gold"
    EndCase
    
    New
        CategoryName = &Category
    When Duplicate
        CategoryName = &Category
    EndNew
EndFor
```

## Preguntas?

Si tienes preguntas sobre cómo contribuir:

1. Revisa la documentación existente
2. Busca en Issues cerrados
3. Abre un nuevo Issue con tu pregunta
4. Contacta al mantenedor del proyecto

## Reconocimientos

Los contribuidores serán reconocidos en:
- README.md (sección de Agradecimientos)
- CHANGELOG.md (en el release correspondiente)
- Créditos en el archivo XML

## Licencia

Al contribuir a este proyecto, aceptas que tus contribuciones serán licenciadas bajo la Licencia MIT.

---

¡Gracias por contribuir al proyecto! 🙌

Mantenedor: Fernando Cañete  
Email: fernando@example.com  
GitHub: https://github.com/fcañete/genexus-notepadpp
