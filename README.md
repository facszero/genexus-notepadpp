# GeneXus Language Support for Notepad++

![GeneXus Logo](https://www.genexus.com/media/images/gx-logo.png)

Paquete de lenguaje personalizado (User Defined Language) para Notepad++ que proporciona resaltado de sintaxis completo para código GeneXus.

## Características

✅ **Resaltado de sintaxis completo** para comandos, funciones y palabras clave de GeneXus  
✅ **Esquema de colores optimizado** para facilitar la lectura del código  
✅ **Soporte para comentarios** con formato `//`  
✅ **Detección automática** de archivos `.gx` y `.prg`  
✅ **Compatible** con GeneXus 9 hasta GeneXus 18+  
✅ **Fácil instalación** con instalador automático  

## Instalación

### Método 1: Instalador Automático (Recomendado - Windows)

1. Descarga el archivo `install-genexus-udl.bat`
2. Haz doble clic para ejecutarlo
3. El instalador copiará automáticamente el archivo a la ubicación correcta
4. Reinicia Notepad++

### Método 2: Instalación Manual

1. **Descarga** el archivo `GeneXus.xml`

2. **Localiza la carpeta de configuración** de Notepad++:
   - Windows: `%APPDATA%\Notepad++\userDefineLangs\`
   - Si la carpeta `userDefineLangs` no existe, créala

3. **Copia** el archivo `GeneXus.xml` en la carpeta `userDefineLangs`

4. **Reinicia** Notepad++

5. **Verifica** la instalación:
   - Abre un archivo `.gx` o `.prg`
   - Ve a `Lenguaje` → Deberías ver `GeneXus` en la lista

### Método 3: Importar desde Notepad++

1. Abre Notepad++
2. Ve a `Lenguaje` → `Definir tu lenguaje...`
3. Haz clic en `Importar...`
4. Selecciona el archivo `GeneXus.xml`
5. Haz clic en `Abrir`
6. Reinicia Notepad++

## Uso

Una vez instalado, el resaltado de sintaxis se aplicará automáticamente a los archivos con extensiones `.gx` y `.prg`.

Para aplicar manualmente el lenguaje a un archivo:
1. Abre el archivo en Notepad++
2. Ve a `Lenguaje` → `GeneXus`

## Esquema de Colores

El paquete utiliza un esquema de colores profesional y consistente:

| Elemento | Color | Estilo |
|----------|-------|--------|
| **Comandos** (For Each, If, Do Case) | Azul | Negrita |
| **Control de flujo** (Where, Order By) | Azul oscuro | Normal |
| **Funciones** (Str, Len, Trim, YMD) | Púrpura | Normal |
| **Tipos de datos** (Attribute, Domain, Variable) | Verde azulado | Normal |
| **Propiedades** (Rules, Default, Readonly) | Rojo oscuro | Normal |
| **Eventos** (Start, Refresh, Click) | Magenta | Normal |
| **Base de datos** (Table, Index, Foreign Key) | Marrón | Normal |
| **Web/API** (WebPanel, HTTPRequest, JSON) | Verde oscuro | Normal |
| **Comentarios** | Verde | Cursiva |
| **Strings** | Rojo | Normal |
| **Números** | Naranja | Normal |
| **Operadores** | Negro | Negrita |

## Palabras Clave Soportadas

### Comandos Principales
```
For Each, Endfor, Do Case, EndCase, When, Otherwise, If, Endif, Else, ElseIf
New, Delete, Call, Commit, Return, Exit, Print, PrintBlock, Udp, Msg
Do While, EndDo, Defined, Continue, Break, Sub, EndSub, Parm
```

### Funciones Integradas
```
Str, Len, Trim, LTrim, RTrim, Upper, Lower, Substr, Val
YMD, YMDTOD, YMDHMS, YmdHmsToT, Today, Now, ServerNow, ServerDateTime
DToC, CToD, DTToT, TToD, Hour, Minute, Second, Day, Month, Year
Round, Int, Frac, Abs, Sqrt, Exp, Format
Confirm, Msg, MsgBox, Ask, Prompt
```

### Tipos y Estructuras
```
Attribute, Domain, Character, VarChar, Numeric, Date, DateTime, Time, Boolean
Transaction, Procedure, WebPanel, DataProvider, Business Component
SDT, Collection, List, Item
```

## Ejemplos de Código

```genexus
// Ejemplo de procedimiento con For Each
For Each Customer
    Where CustomerActive = 1
    Order CustomerName
    
    &TotalSales = 0
    
    For Each Invoice
        Where InvoiceDate >= &FromDate
        &TotalSales += InvoiceAmount
    EndFor
    
    If &TotalSales > 1000
        Msg("Cliente VIP: " + CustomerName.Trim())
    Endif
EndFor

// Ejemplo de manejo de fechas
&Today = Today()
&FormattedDate = DToC(&Today)
&Year = Year(&Today)

// Ejemplo de WebPanel
Event Start
    &CustomerList.Load()
    If &CustomerList.Count > 0
        Grid1.Refresh()
    Else
        Msg("No hay clientes")
    Endif
End
```

## Estructura del Proyecto

```
genexus-notepadpp/
├── GeneXus.xml                  # Archivo UDL principal
├── README.md                    # Documentación (este archivo)
├── LICENSE                      # Licencia MIT
├── INSTALL.md                   # Instrucciones de instalación detalladas
├── CHANGELOG.md                 # Registro de cambios
├── install-genexus-udl.bat      # Instalador para Windows
├── install-genexus-udl.sh       # Instalador para Linux/Mac
└── screenshots/                 # Capturas de pantalla
    ├── example-code.png
    └── color-scheme.png
```

## Compatibilidad

- **Notepad++**: Versión 7.0 o superior
- **GeneXus**: Versiones 9, 10, 11, 12, 13, 14, 15, 16, 17, 18
- **Sistemas Operativos**: Windows, Linux (con Wine), macOS (con Wine)

## Contribuir

Las contribuciones son bienvenidas. Si encuentras palabras clave faltantes o tienes sugerencias:

1. Abre un Issue en GitHub
2. Envía un Pull Request con tus cambios
3. Incluye ejemplos de código si es posible

## Problemas Conocidos

- Algunos IDEs de GeneXus usan extensiones propietarias no documentadas
- El plegado de código (code folding) está limitado por las capacidades de UDL

## Roadmap

- [ ] Agregar autocompletado (autocomplete) para funciones comunes
- [ ] Crear snippets para patrones de código frecuentes
- [ ] Mejorar el code folding para bloques anidados
- [ ] Agregar validación de sintaxis básica
- [ ] Crear tema oscuro alternativo

## Autor

**Fernando Cañete**  
Systems Analyst & GeneXus Developer  
📍 Montevideo, Uruguay  
📧 [Contacto](mailto:fernando@example.com)

## Licencia

Este proyecto está licenciado bajo la Licencia MIT. Ver el archivo [LICENSE](LICENSE) para más detalles.

## Agradecimientos

- Equipo de desarrollo de GeneXus
- Comunidad de Notepad++
- Todos los contribuidores al proyecto

## Enlaces

- [GeneXus Official](https://www.genexus.com)
- [Notepad++ Official](https://notepad-plus-plus.org)
- [GeneXus Wiki](https://wiki.genexus.com)
- [Repositorio GitHub](https://github.com/fcañete/genexus-notepadpp)

---

**Nota**: Este es un proyecto no oficial y no está afiliado con Artech (GeneXus).
