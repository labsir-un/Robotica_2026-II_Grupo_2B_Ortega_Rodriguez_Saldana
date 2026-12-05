### Laboratorio 3.

Para observar el resultado final del laboratorio y su implementación en el robot real, lo invitamos a visitar el siguiente link:

## 1. Cuadro Comparativo Robots

Los manipuladores industriales Motoman MH6, ABB IRB140 y Epson T3-401S presentan diferencias en su configuración mecánica, capacidad de carga, alcance y movilidad. Estas características determinan su desempeño y las aplicaciones industriales para las cuales resultan más adecuados.

En la siguiente tabla se comparan sus principales especificaciones técnicas, de acuerdo con la documentación de sus fabricantes.

| Característica | Motoman MH6 | ABB IRB140 | Epson T3-401S |
|---|---|---|---|
| Fabricante | Yaskawa Motoman | ABB | Epson |
| Tipo de robot | Antropomórfico | Antropomórfico | SCARA |
| Grados de libertad | 6 | 6 | 4 |
| Configuración cinemática | R-R-R-R-R-R | R-R-R-R-R-R | R-R-P-R |
| Carga máxima | 6 kg | 6 kg | 3 kg |
| Alcance horizontal máximo | 1422 mm | 810 mm | 400 mm |
| Repetibilidad de posición | ±0.08 mm | 0.03 mm | ±0.02 mm |
| Masa del manipulador | 130 kg | 98 kg | 16 kg |
| Espacio de trabajo | Tridimensional de amplio alcance | Tridimensional compacto | Predominantemente cilíndrico, con límites articulares |
| Velocidad máxima de los ejes | J1: 220 °/s; J2: 200 °/s; J3: 220 °/s; J4: 410 °/s; J5: 410 °/s; J6: 610 °/s | J1: 200 °/s; J2: 200 °/s; J3: 260 °/s; J4: 360 °/s; J5: 360 °/s; J6: 450 °/s | J1 y J2: 3700 mm/s (movimiento combinado); J3: 1000 mm/s; J4: 2600 °/s |
| Tipo de montaje | Piso, pared o techo | Piso, pared o techo | Mesa o superficie horizontal |
| Controlador de referencia | DX100 | IRC5 | Controlador integrado |
| Lenguaje de programación | INFORM | RAPID | SPEL+ |
| Software del fabricante | MotoSim | RobotStudio | Epson RC+ 7.0 |
| Orientación del efector final | Rotación alrededor de los tres ejes | Rotación alrededor de los tres ejes | Rotación alrededor del eje vertical |
| Aplicaciones típicas | Soldadura, manipulación de materiales, ensamblaje y alimentación de máquinas | Ensamblaje, manipulación de piezas, empaquetado y atención de máquinas | Pick and Place, clasificación, ensamblaje y manipulación de objetos livianos |
| Principal ventaja | Mayor alcance y flexibilidad de movimiento | Equilibrio entre repetibilidad, capacidad de carga y movilidad | Alta repetibilidad, velocidad y diseño compacto |
| Principal limitación | Mayor masa y espacio requerido para su instalación | Menor alcance respecto al Motoman MH6 | Menor alcance, capacidad de carga y libertad de orientación |

**Nota:** R representa una articulación rotacional y P una articulación prismática. Las velocidades indicadas corresponden a las especificaciones máximas de cada fabricante. No se pueden comparar directamente todas ellas, debido a las diferencias entre las configuraciones cinemáticas y las unidades de medida empleadas.

#### Análisis comparativo

Los manipuladores Motoman MH6 y ABB IRB140 poseen seis grados de libertad, lo que les permite controlar tanto la posición como la orientación del efector final en el espacio tridimensional. Esta característica les proporciona mayor versatilidad para desarrollar tareas que requieren diferentes ángulos de aproximación, como la soldadura, el ensamblaje y la manipulación de piezas.

El Motoman MH6 destaca por su mayor alcance horizontal, mientras que el ABB IRB140 presenta una estructura más compacta y una menor desviación de posicionamiento repetitivo según las fichas técnicas consultadas.

Por otra parte, el Epson T3-401S posee cuatro grados de libertad, distribuidos en tres articulaciones rotacionales y una prismática. Su configuración SCARA favorece los movimientos rápidos en el plano XY, los desplazamientos verticales y la rotación de la herramienta alrededor del eje Z.

Para la aplicación desarrollada en este laboratorio, el Epson T3-401S resulta adecuado, ya que la manipulación de los huevos requiere principalmente desplazamientos horizontales entre las casillas de la cubeta y movimientos verticales para su recogida y depósito. Por lo tanto, no se requieren los seis grados de libertad de un robot antropomórfico, sino una buena repetibilidad y un movimiento controlado de la ventosa.

## 2. Configuración de la posición Home

En el Epson T3-401S, la posición `Home` es una postura de reposo definida por el usuario. Para configurarla en Epson RC+, se lleva el robot a la postura deseada mediante `Jog & Teach`. Luego, en `Robot Manager → Home Config`, la opción `Read Current Position` permite registrar la posición de las cuatro articulaciones (J1, J2, J3 y J4) en pulsos de encoder.

En este laboratorio, la rutina utiliza `Home` al inicio y al final del recorrido, de modo que el robot comienza y termina el ciclo en la misma postura de referencia.

La siguiente tabla se completará con las lecturas del robot real en la postura Home.

| Articulación | Movimiento | Posición Home (pulsos de encoder) |
|---|---|---:|
| J1 | Giro del primer brazo respecto a la base | Pendiente |
| J2 | Giro del segundo brazo respecto al primero | Pendiente |
| J3 | Desplazamiento vertical de la ventosa | Pendiente |
| J4 | Giro de la ventosa alrededor del eje vertical | Pendiente |

## 3. Movimiento Manuales
## 4. Niveles de Velocidad
## 5. Programación, comunicación y ejecución de movimientos en Epson RC+ 7.0

Epson RC+ 7.0 es el entorno de desarrollo utilizado para programar el robot SCARA Epson T3-401S. Desde el computador se escribe la rutina, se configuran los puntos de trabajo y se supervisa la ejecución. El simulador permite observar el recorrido en un modelo virtual. Al trabajar con el robot físico, su controlador integrado ejecuta el programa y coordina el movimiento de las cuatro articulaciones.

#### Principales funcionalidades

| Herramienta | Aplicación en el laboratorio |
|---|---|
| Editor de programas | Permite escribir en SPEL+ la secuencia de movimientos para recoger, transportar y depositar cada huevo. |
| Robot Manager | Permite mover el robot por ejes, enseñar puntos con `Jog & Teach` y configurar la postura `Home`. |
| Simulador 3D | Permite visualizar el recorrido de la ventosa y revisar la secuencia de aproximación, descenso y retiro en la cubeta. |
| Monitor de entradas y salidas | Permite observar el estado de señales digitales como `DO_09`, utilizada para accionar la ventosa. |

#### Comunicación entre Epson RC+ 7.0 y el manipulador

Epson RC+ 7.0 se ejecuta en el computador de desarrollo y se comunica con el controlador integrado del Epson T3-401S mediante USB o Ethernet. Ambas conexiones permiten transferir el proyecto, ajustar la configuración del robot y supervisar la ejecución de la rutina.

| Puerto del Epson T3 | Función | Uso en Epson RC+ 7.0 |
|---|---|---|
| USB para el computador de desarrollo (sección 7) | Establece una conexión directa por cable entre el computador y el robot. | En `Setup → PC to Controller Communications`, se selecciona `No.1 USB` y se pulsa `Connect`. |
| Puerto de memoria USB (sección 8) | Permite guardar el estado del controlador en una memoria USB mediante el botón físico `Trigger`. | Los datos guardados pueden cargarse posteriormente en Epson RC+ para diagnóstico o restauración. |
| Puerto LAN (sección 9) | Permite conectar el computador por Ethernet. También admite comunicación TCP/IP con otros controladores o equipos desde la aplicación del robot. | En `Setup → PC to Controller Communications`, se pulsa `Add`, se asigna un nombre a la conexión y se ingresa la dirección IP del robot. Luego se pulsa `Apply` y `Connect`. |

Tanto por USB como por Ethernet, el estado `Connected` confirma que Epson RC+ estableció comunicación con el controlador. Para Ethernet se utiliza la dirección IP configurada en el robot del laboratorio. Como referencia, el manual indica que la configuración de fábrica es `192.168.0.1` con máscara `255.255.255.0`.

#### De la programación al movimiento

Con la conexión establecida, la opción `Build` compila el programa en SPEL+ y transfiere al controlador el programa y los archivos de puntos. Al iniciar la rutina, el controlador ejecuta las instrucciones y coordina las cuatro articulaciones para llevar la ventosa a cada destino. En esta práctica, `Pallet` define la distribución de las 30 casillas de la cubeta, las instrucciones de movimiento llevan la ventosa a la casilla correspondiente y la salida digital `DO_09` controla la sujeción y liberación del huevo.

#### ¿Cómo se ejecuta un movimiento?

1. **Definición del destino.** El programa indica a qué punto debe llegar la herramienta. En esta práctica, la instrucción `Pallet` utiliza tres puntos enseñados (`Origen`, `PuntoX` y `PuntoY`) para definir la distribución de las 30 casillas de la cubeta en 6 columnas y 5 filas.
2. **Compilación y transferencia.** Con `Build`, Epson RC+ compila el programa y reporta los errores encontrados. Cuando la compilación termina correctamente, transfiere el programa y los archivos de puntos al controlador seleccionado.
3. **Movimiento del robot.** Al iniciar la rutina, el controlador ejecuta las instrucciones SPEL+ y coordina las articulaciones para que la ventosa alcance el destino según el tipo de movimiento, la velocidad y la aceleración programados.
4. **Accionamiento de la ventosa.** En el punto de recogida, el programa activa `DO_09` para sujetar el huevo. Tras transportarlo a la casilla de destino, desactiva la salida para liberarlo y retira la herramienta antes del siguiente movimiento.

## 6. Cuadro Comparativo - Entornos de Programación
## 7. Configuración E/S Digitales
## 8. Diagrama de Flujo: Rutina de Movimiento
![Diagrama de Flujo](images/RutinaScara.png)
## 9. Plano de Planta
## 10. Código de Rutina

#### Referencias

- [Yaskawa Motoman MH6 – Ficha técnica](https://pdf.directindustry.com/pdf/yaskawa-europe-gmbh/mh6-enpdf/14473-229957.html)
- [ABB IRB140 – Ficha técnica](https://library.e.abb.com/public/7a042a12d98d4e8ca8ff1bfe28597020/IRB%20140_Datasheet_US%20Letter.pdf)
- [Epson T3-401S – Ficha técnica](https://download.epson.com.sg/product_brochures/industrial_robot/ESD/Epson_Robot_T3_Dec2019-v1.pdf)
