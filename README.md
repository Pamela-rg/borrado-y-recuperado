Este proyecto consiste en un par de scripts para gestionar una papelera personalizada en Linux. Permite mover archivos a un directorio de seguridad en lugar de eliminarlos definitivamente y recuperarlos de forma sencilla cuando sea necesario.

Scripts incluidos
borrera.sh

Este script funciona como un reemplazo seguro del comando rm. En lugar de destruir los datos, traslada los archivos a una carpeta de seguridad.

Ruta de destino por defecto: $HOME/.trash

Funcionamiento:

Verifica la existencia del directorio de destino y lo crea si no existe.

Comprueba que cada archivo pasado como argumento exista.

Mueve los elementos a la papelera.

Ejemplo de uso:

./papelera.sh mi_archivo.txt carpeta_que_quieras_borrar/
recuperar.sh

Complemento del script anterior. Permite rescatar cualquier elemento que se encuentre actualmente en la papelera y devolverlo al directorio donde se está trabajando.

Ruta de origen por defecto: $HOME/.trash

Funcionamiento:

Verifica que el archivo solicitado esté en la papelera.

Mueve el archivo al directorio actual (.).

Informa al usuario si el archivo no fue encontrado.

Ejemplo de uso:

./recuperar.sh mi_archivo.txt
Buenas prácticas implementadas

Uso de $@: Permite procesar múltiples archivos al mismo tiempo, conservando espacios en los nombres.

Validaciones con test: Comprobación constante de existencia de archivos y directorios (-e, -d).

Feedback en consola: Mensajes claros sobre el estado de cada operación, indicando qué archivos se movieron o recuperaron y cuáles no fueron encontrados.
