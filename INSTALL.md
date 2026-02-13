# Guía de Instalación - GeneXus Language for Notepad++

Esta guía proporciona instrucciones paso a paso para instalar el paquete de lenguaje GeneXus en Notepad++.

## Requisitos Previos

- Notepad++ versión 7.0 o superior
- Acceso de escritura a la carpeta de configuración de Notepad++

## Métodos de Instalación

### Opción 1: Instalador Automático (Windows)

El método más rápido y sencillo para usuarios de Windows.

#### Pasos:

1. **Descarga el instalador**
   ```
   install-genexus-udl.bat
   ```

2. **Cierra Notepad++** (si está abierto)

3. **Ejecuta el instalador**
   - Haz doble clic en `install-genexus-udl.bat`
   - O desde CMD: `install-genexus-udl.bat`

4. **Verifica la instalación**
   - El instalador mostrará mensajes de confirmación
   - Si hay errores, consulta la sección de Solución de Problemas

5. **Reinicia Notepad++**

6. **Comprueba el lenguaje**
   - Abre un archivo `.gx` o `.prg`
   - El resaltado de sintaxis debería aplicarse automáticamente
   - O ve a: `Lenguaje` → `GeneXus`

### Opción 2: Instalador Automático (Linux/Mac)

Para usuarios de Linux o macOS con Notepad++ instalado vía Wine.

#### Pasos:

1. **Descarga el instalador**
   ```bash
   wget https://github.com/fcañete/genexus-notepadpp/raw/main/install-genexus-udl.sh
   ```

2. **Dale permisos de ejecución**
   ```bash
   chmod +x install-genexus-udl.sh
   ```

3. **Ejecuta el instalador**
   ```bash
   ./install-genexus-udl.sh
   ```

4. **Sigue las instrucciones** en pantalla

5. **Reinicia Notepad++**

### Opción 3: Instalación Manual

Método universal que funciona en todos los sistemas operativos.

#### Pasos Detallados:

1. **Localiza la carpeta de configuración de Notepad++**

   **Windows:**
   ```
   %APPDATA%\Notepad++\
   ```
   
   Para acceder rápidamente:
   - Presiona `Win + R`
   - Escribe: `%APPDATA%\Notepad++`
   - Presiona Enter

   **Linux/Mac (con Wine):**
   ```
   ~/.wine/drive_c/users/[tu_usuario]/Application Data/Notepad++/
   ```

2. **Crea la carpeta userDefineLangs** (si no existe)
   
   Dentro de la carpeta de Notepad++, busca o crea:
   ```
   userDefineLangs/
   ```

3. **Descarga el archivo GeneXus.xml**
   
   Desde el repositorio GitHub:
   ```
   https://github.com/fcañete/genexus-notepadpp/raw/main/GeneXus.xml
   ```

4. **Copia GeneXus.xml**
   
   Copia el archivo descargado a:
   ```
   %APPDATA%\Notepad++\userDefineLangs\GeneXus.xml
   ```

5. **Reinicia Notepad++**
   
   Cierra completamente Notepad++ y vuelve a abrirlo.

6. **Verifica la instalación**
   
   - Ve a: `Lenguaje` → Deberías ver `GeneXus` en la lista
   - Abre un archivo `.gx` y verifica el resaltado de sintaxis

### Opción 4: Importar desde Notepad++

Método alternativo usando la interfaz de Notepad++.

#### Pasos:

1. **Abre Notepad++**

2. **Accede al diálogo de User Defined Language**
   - Menú: `Lenguaje` → `Definir tu lenguaje...`
   - O presiona `Alt + L` → `Definir tu lenguaje...`

3. **Importa el archivo**
   - Haz clic en el botón `Importar...`
   - Navega hasta donde descargaste `GeneXus.xml`
   - Selecciona el archivo y haz clic en `Abrir`

4. **Confirma la importación**
   - Deberías ver un mensaje de confirmación
   - El lenguaje aparecerá en la lista desplegable

5. **Cierra el diálogo**
   - Haz clic en `Cerrar`

6. **Prueba el lenguaje**
   - Abre o crea un archivo `.gx`
   - Ve a: `Lenguaje` → `GeneXus`

## Verificación de Instalación

### Test Rápido

1. Abre Notepad++
2. Crea un archivo nuevo
3. Guárdalo como `test.gx`
4. Copia este código de ejemplo:

```genexus
// Test de instalación GeneXus
For Each Customer
    Where CustomerActive = 1
    &Name = CustomerName.Trim()
    Msg("Cliente: " + &Name)
EndFor
```

5. El código debería verse con colores:
   - `For Each`, `EndFor`, `Where` en azul
   - `Trim()`, `Msg()` en púrpura
   - `// Test...` en verde cursiva
   - Strings `"Cliente: "` en rojo

### Verificación de Extensiones

Comprueba que las extensiones `.gx` y `.prg` se detectan automáticamente:

1. Crea un archivo `test.gx`
2. El lenguaje GeneXus debería aplicarse automáticamente
3. Verifica en la barra de estado (esquina inferior derecha)

## Configuración Adicional

### Cambiar Extensiones de Archivo

Si quieres agregar más extensiones:

1. Ve a: `Lenguaje` → `Definir tu lenguaje...`
2. Selecciona `GeneXus` de la lista
3. En el campo `Ext.` agrega tus extensiones separadas por espacios:
   ```
   gx prg genexus src
   ```
4. Haz clic en `Cerrar`

### Personalizar Colores

Para modificar el esquema de colores:

1. Ve a: `Lenguaje` → `Definir tu lenguaje...`
2. Selecciona `GeneXus`
3. Haz clic en las pestañas:
   - `Folder & Default` para colores generales
   - `Keywords Lists` para palabras clave
   - `Comment & Number` para comentarios y números
   - `Operators & Delimiters` para operadores
4. Haz clic en los botones de color para cambiarlos
5. Los cambios se guardan automáticamente

## Desinstalación

Para eliminar el lenguaje GeneXus:

### Método 1: Desde Notepad++
1. Ve a: `Lenguaje` → `Definir tu lenguaje...`
2. Selecciona `GeneXus`
3. Haz clic en `Eliminar`
4. Confirma la eliminación

### Método 2: Manual
1. Cierra Notepad++
2. Navega a: `%APPDATA%\Notepad++\userDefineLangs\`
3. Elimina el archivo `GeneXus.xml`
4. Reinicia Notepad++

## Solución de Problemas

### Problema: El lenguaje no aparece en el menú

**Solución:**
1. Verifica que el archivo `GeneXus.xml` está en la carpeta correcta
2. Asegúrate de que Notepad++ está completamente cerrado antes de copiar el archivo
3. Reinicia Notepad++
4. Verifica que el XML no tiene errores de sintaxis

### Problema: No se detectan automáticamente los archivos .gx

**Solución:**
1. Ve a: `Lenguaje` → `Definir tu lenguaje...`
2. Verifica que en el campo `Ext.` aparece: `gx prg`
3. Si no está, agrégalo manualmente
4. Reinicia Notepad++

### Problema: Los colores no se ven bien

**Solución:**
1. Verifica que no estás usando un tema oscuro incompatible
2. Ve a: `Configuración` → `Configurador de estilo`
3. Ajusta el tema global
4. O personaliza los colores en `Definir tu lenguaje...`

### Problema: El archivo XML da error al importar

**Solución:**
1. Descarga nuevamente el archivo desde la fuente oficial
2. Verifica que no se corrompió durante la descarga
3. Asegúrate de descargar el archivo "Raw" desde GitHub
4. No copies y pegues el contenido, usa el archivo XML directamente

### Problema: Conflicto con otro lenguaje

**Solución:**
1. Ve a: `Lenguaje` → `Definir tu lenguaje...`
2. Verifica que no hay otro lenguaje con las mismas extensiones
3. Edita el otro lenguaje para quitar las extensiones conflictivas
4. O cambia las extensiones de GeneXus

## Actualizaciones

Para actualizar a una nueva versión:

1. Descarga la nueva versión de `GeneXus.xml`
2. Elimina la versión anterior (ver Desinstalación)
3. Instala la nueva versión siguiendo las instrucciones anteriores

O simplemente sobrescribe el archivo anterior con el nuevo.

## Soporte

Si tienes problemas no cubiertos en esta guía:

- Abre un Issue en GitHub
- Consulta la documentación de Notepad++ sobre UDL
- Contacta al autor del proyecto

## Referencias

- [Documentación UDL de Notepad++](https://npp-user-manual.org/docs/user-defined-language-system/)
- [Repositorio GitHub del proyecto](https://github.com/fcañete/genexus-notepadpp)
- [GeneXus Wiki](https://wiki.genexus.com)

---

Última actualización: Febrero 2026
