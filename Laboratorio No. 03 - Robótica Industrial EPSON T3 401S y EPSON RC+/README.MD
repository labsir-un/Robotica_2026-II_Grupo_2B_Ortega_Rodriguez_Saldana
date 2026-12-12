### Laboratorio 3.

Para observar el resultado final del laboratorio y su implementación en el robot real, lo invitamos a visitar el siguiente link: [LabSIR UNAL](https://youtu.be/1m9_xxO0AkY)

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

## 2. Configuración de la posición Home

En el Epson T3-401S, la posición `Home` es una postura de reposo definida por el usuario. Para configurarla en Epson RC+, se lleva el robot a la postura deseada mediante `Jog & Teach`. Luego, en `Robot Manager → Home Config`, la opción `Read Current Position` permite registrar la posición de las cuatro articulaciones (J1, J2, J3 y J4) en pulsos de encoder.

En este laboratorio, la rutina utiliza `Home` al inicio y al final del recorrido, de modo que el robot comienza y termina el ciclo en la misma postura de referencia.

La siguiente tabla se completará con las lecturas del robot real en la postura Home.

| Articulación | Movimiento | Posición Home (pulsos de encoder) |
|---|---|---:|
| J1 | Giro del primer brazo respecto a la base | 204800 |
| J2 | Giro del segundo brazo respecto al primero | 0 |
| J3 | Desplazamiento vertical de la ventosa | 0  |
| J4 | Giro de la ventosa alrededor del eje vertical | 0 |

## 3. Movimiento Manuales
<img src="images/Manipulador_EPSON.jpeg" alt="Descripción" width="600">

EPSON RC+ 7.0 permite realizar movimientos manuales del manipulador mediante la herramienta **Jog & Teach**, disponible dentro de Robot Manager. Esta herramienta facilita el posicionamiento del efector final, la exploración del espacio de trabajo y el registro de puntos que posteriormente pueden ser utilizados en las rutinas programadas.

### 3.1. Configuración inicial

Para realizar movimientos manuales del manipulador se debe seguir el siguiente procedimiento:

1. Establecer la comunicación entre EPSON RC+ 7.0 y el controlador del robot, o seleccionar el controlador virtual si se trabaja en simulación.
2. Acceder a `Tools > Robot Manager`, o presionar la tecla `F6`.
3. En la pestaña `Control Panel`, verificar las condiciones de seguridad y habilitar los motores mediante `Motor On`.
4. Seleccionar la pestaña `Jog & Teach`.
5. En el apartado `Jogging`, seleccionar el modo de movimiento, la velocidad y la distancia de desplazamiento.
6. Utilizar los pulsadores direccionales de la interfaz para posicionar el manipulador.

### 3.2. Movimiento por articulaciones (Joint)

En el modo **Joint**, cada articulación del manipulador puede desplazarse de manera independiente. Para acceder a este modo, se selecciona la opción `Joint` en el menú desplegable `Mode` de Jog & Teach.

Los pulsadores disponibles corresponden a las cuatro articulaciones del robot:

| Articulación | Pulsadores | Tipo de movimiento | Descripción |
|---|---|---|---|
| J1 | J1+ / J1− | Rotacional | Rotación del primer brazo respecto a la base. |
| J2 | J2+ / J2− | Rotacional | Rotación del segundo brazo respecto al primero. |
| J3 | J3+ / J3− | Prismático | Desplazamiento vertical del efector final. |
| J4 | J4+ / J4− | Rotacional | Rotación del eje de la herramienta. |

Este modo resulta especialmente útil para modificar la configuración articular, realizar ajustes individuales y posicionar el robot en configuraciones específicas, como la posición Home.


### 3.3. Movimiento cartesiano (World)

Al seleccionar el modo **World**, los movimientos se realizan con respecto al sistema de coordenadas cartesiano de referencia. Para trabajar respecto a la base del robot se selecciona el sistema Local 0.

A diferencia del modo articular, el usuario establece directamente la dirección de desplazamiento del efector final y el controlador determina los movimientos articulares necesarios para alcanzar la posición solicitada.

| Pulsadores | Movimiento | Unidad |
|---|---|---|
| X+ / X− | Traslación sobre el eje X. | mm |
| Y+ / Y− | Traslación sobre el eje Y. | mm |
| Z+ / Z− | Traslación vertical sobre el eje Z. | mm |
| U+ / U− | Rotación de la herramienta alrededor del eje Z. | ° |

Debido a la configuración cinemática SCARA del EPSON T3-401S, únicamente es posible controlar tres traslaciones y una rotación. Por esta razón, no se encuentran disponibles los movimientos independientes V y W, correspondientes a las rotaciones alrededor de los ejes Y y X, respectivamente.


### 3.4. Otros sistemas de referencia

Además de los modos Joint y World, EPSON RC+ 7.0 permite seleccionar otros sistemas de referencia para realizar movimientos manuales.

| Modo | Descripción |
|---|---|
| World | Movimiento cartesiano respecto al sistema de referencia seleccionado. |
| Joint | Movimiento independiente de cada articulación. |
| Tool | Movimiento respecto al sistema de coordenadas asociado a la herramienta. |
| Local | Movimiento respecto a un sistema de coordenadas definido por el usuario. |
| ECP | Movimiento respecto a un punto de control externo, cuando se dispone de esta opción. |

La selección del sistema de referencia depende de la aplicación y de la dirección en la que se desea desplazar el efector final.

### 3.5. Desplazamiento y registro de puntos

Los movimientos manuales pueden realizarse mediante desplazamientos discretos o continuos, seleccionando alguna de las opciones disponibles en `Jog Distance`.

| Modo | Desplazamiento predeterminado |
|---|---|
| Short | 0,1 mm o 0,1°. |
| Medium | 1 mm o 1°. |
| Long | 10 mm o 10°. |
| Continuous | Movimiento continuo mientras se mantiene presionado el pulsador. |

Los pulsadores de movimiento se accionan mediante el mouse. En los modos discretos, cada pulsación genera un desplazamiento definido, mientras que en el modo continuo el movimiento se mantiene mientras se acciona el pulsador. Una vez alcanzada la posición deseada, se puede registrar mediante la opción `Teach`, asignándole un número y una etiqueta para su posterior identificación dentro del programa.

Durante el desarrollo del laboratorio, esta herramienta permitió definir experimentalmente los puntos de referencia de la cubeta de huevos, denominados `Origen`, `PuntoX` y `PuntoY`, empleados posteriormente en la función `Pallet` para generar las 30 posiciones de trabajo del manipulador.

## 4. Niveles de Velocidad

Epson RC+ 7.0 permite modificar la velocidad de los movimientos manuales del manipulador mediante el Administrador de robot (`Robot Manager`). Esta configuración facilita tanto los desplazamientos generales dentro del espacio de trabajo como el ajuste preciso de la posición del efector final.

#### Niveles de velocidad disponibles

| Nivel | Identificación en Epson RC+ | Descripción | Aplicación |
|---|---|---|---|
| Baja | `Low / Baja` | Permite realizar movimientos a velocidad reducida, facilitando el control de la posición del robot. | Enseñanza de puntos, aproximación a objetos y ajuste de la posición de la ventosa. |
| Alta | `High / Alta` | Permite realizar desplazamientos manuales a una velocidad superior. | Recorridos entre puntos alejados y desplazamientos en espacios libres de obstáculos. |

Por defecto, al iniciar Epson RC+ y acceder a la ventana `Mover y enseñar (Jog & Teach)`, la velocidad se encuentra configurada en el nivel bajo.

#### Configuración y cambio del nivel de velocidad

Para modificar la velocidad de los movimientos manuales se realiza el siguiente procedimiento:

1. Acceder al Administrador de robot (`Robot Manager`).
2. Desde el `Panel de control`, verificar las condiciones de seguridad y habilitar los motores mediante `MOTOR ON`.
3. Acceder a la pestaña `Mover y enseñar (Jog & Teach)`.
4. Localizar el menú desplegable `Velocidad`, ubicado junto al selector del modo de movimiento.
5. Seleccionar el nivel `Baja` o `Alta`, según el desplazamiento que se desea realizar.
6. Accionar los botones correspondientes a la dirección de movimiento deseada.

El nivel establecido se identifica directamente mediante el valor mostrado en el menú desplegable `Velocidad`.

#### Modos de potencia del manipulador

Adicionalmente, desde el panel de control es posible configurar el modo de potencia del robot.

![Panel de control Epson RC+](images/panel.jpeg)

| Modo | Descripción |
|---|---|
| `POWER LOW` | Limita la velocidad y el desempeño del sistema de servomotores. Se utiliza principalmente durante las pruebas y verificaciones iniciales. |
| `POWER HIGH` | Permite operar el manipulador con las capacidades de movimiento correspondientes al modo de alta potencia, respetando los límites y parámetros configurados. |

El modo de potencia seleccionado se identifica en la parte superior derecha del panel de control, mediante el indicador `Potencia: BAJA` o `Potencia: ALTA`.

Es importante aclarar que los niveles de potencia no equivalen a los niveles de velocidad manual. Los desplazamientos realizados mediante `Jog & Teach` se ejecutan en modo de baja potencia, independientemente de la velocidad manual seleccionada.

#### Configuración de la distancia de movimiento

Epson RC+ también permite establecer la magnitud del desplazamiento realizado al accionar los botones de movimiento manual.

| Configuración | Desplazamiento predeterminado | Descripción |
|---|---|---|
| Continuo | Variable | El robot se desplaza mientras se mantiene presionado el botón. |
| Largo | 10 mm o 10° | Permite realizar desplazamientos por incrementos grandes. |
| Medio | 1 mm o 1° | Permite realizar ajustes intermedios de posición. |
| Corto | 0.1 mm o 0.1° | Permite realizar ajustes finos de posición y orientación. |

Estos incrementos pueden modificarse desde la interfaz y sus unidades dependen del eje seleccionado.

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

<img src="images/logos.png" alt="Logos" width="700">

Durante el desarrollo de los laboratorios de robótica se utilizaron diferentes herramientas de simulación, programación y control de manipuladores. Aunque estas comparten funcionalidades como la creación de estaciones de trabajo, definición de trayectorias y programación de movimientos, cada una presenta características particulares asociadas a su propósito y al fabricante del robot.

### 6.1. EPSON RC+ 7.0

EPSON RC+ 7.0 es un entorno de desarrollo especializado en la programación, configuración y operación de manipuladores industriales EPSON. Utiliza el lenguaje de programación SPEL+, mediante el cual es posible implementar movimientos, estructuras de control, manejo de variables y comunicación con dispositivos externos mediante entradas y salidas digitales.

Una de sus principales ventajas es la integración directa entre el entorno de programación, el simulador y el controlador del manipulador. Adicionalmente, dispone de herramientas específicas para aplicaciones industriales, como la función `Pallet`, que permite generar conjuntos de posiciones organizadas a partir de puntos de referencia.

### 6.2. RoboDK

RoboDK es una herramienta de simulación y programación fuera de línea orientada a manipuladores industriales de diferentes fabricantes. Su principal característica es la versatilidad para trabajar con distintos modelos de robots desde un mismo entorno de desarrollo.

Mediante su API es posible integrar lenguajes de programación como Python, facilitando la generación automatizada de trayectorias, el procesamiento de información y la implementación de algoritmos externos. Durante las prácticas anteriores, esta característica permitió generar trayectorias mediante expresiones matemáticas y funciones programadas en Python, sin necesidad de definir manualmente cada punto del recorrido.

### 6.3. RobotStudio

RobotStudio es una herramienta desarrollada por ABB para la simulación, programación y configuración de estaciones robóticas. Utiliza el lenguaje RAPID y dispone de controladores virtuales que permiten reproducir el funcionamiento del software de control empleado por los manipuladores ABB.

Se destaca por sus capacidades de modelado y simulación de estaciones industriales, programación de trayectorias, integración de periféricos y verificación de programas antes de su implementación física. Su principal limitación frente a RoboDK es que las funcionalidades de programación y control nativo se encuentran orientadas principalmente al ecosistema de manipuladores ABB.

### 6.4. Cuadro comparativo

| Característica | EPSON RC+ 7.0 | RoboDK | RobotStudio |
|---|---|---|---|
| Fabricante | EPSON | RoboDK | ABB |
| Compatibilidad | Manipuladores EPSON. | Manipuladores de múltiples fabricantes. | Principalmente manipuladores ABB. |
| Lenguaje de programación | SPEL+ | API en Python, C#, C++, entre otros; generación de código nativo. | RAPID |
| Simulación 3D | Sí | Sí | Sí |
| Programación fuera de línea | Sí | Sí | Sí |
| Controlador virtual | Propio de EPSON. | Simulación y generación de programas mediante postprocesadores. | Controlador virtual ABB. |
| Conexión con el robot real | Directa con controladores EPSON compatibles. | Mediante drivers y métodos compatibles con cada controlador. | Directa con controladores ABB compatibles. |
| Configuración de E/S | Integrada con el controlador EPSON. | Simulación y control según el controlador y driver. | Integrada con el controlador ABB. |
| Generación de trayectorias | Comandos SPEL+ y funciones especializadas como Pallet. | Generación gráfica y mediante algoritmos externos. | Herramientas gráficas y programación RAPID. |
| Principal ventaja | Integración entre programación y operación del robot EPSON. | Flexibilidad y compatibilidad con múltiples fabricantes. | Simulación detallada del sistema de control ABB. |
| Principal limitación | Dependencia del ecosistema EPSON. | Dependencia de la compatibilidad de drivers y postprocesadores. | Dependencia del ecosistema ABB para el control nativo. |
| Aplicaciones típicas | Manipulación, clasificación, ensamblaje y Pick and Place. | Mecanizado, trayectorias personalizadas, investigación y automatización. | Soldadura, ensamblaje, manipulación y diseño de celdas industriales. |

### 6.5. Comparación de instrucciones de movimiento

Aunque las tres herramientas utilizan diferentes lenguajes de programación, presentan instrucciones que permiten ejecutar movimientos con propósitos similares.

| Tipo de movimiento | EPSON RC+ 7.0 | RoboDK (API Python) | RobotStudio (RAPID) |
|---|---|---|---|
| Punto a punto mediante interpolación articular | Go | MoveJ | MoveJ |
| Interpolación lineal | Move | MoveL | MoveL |
| Interpolación circular | Arc / Arc3 | MoveC | MoveC |
| Movimiento de aproximación, traslado y descenso | Jump | Secuencia de MoveJ y MoveL. | Secuencia de MoveJ y MoveL. |
| Generación de posiciones de una matriz | Pallet | Algoritmos y arreglos de posiciones. | Arreglos, ciclos y transformaciones de posiciones. |

Estas instrucciones presentan equivalencias funcionales, aunque los perfiles de movimiento, parámetros de velocidad y estrategias de interpolación dependen del controlador de cada manipulador.

Para el caso particular de la manipulación de huevos, el comando `Jump` resulta conveniente debido a que permite retirar verticalmente la herramienta, trasladarla hasta la posición de destino y posteriormente descender, reduciendo la posibilidad de interferencia con la cubeta y los demás objetos.

### 6.6. Análisis a partir de la experiencia en los laboratorios

Desde la experiencia adquirida durante las prácticas, RoboDK representa una herramienta versátil para la experimentación y el desarrollo de algoritmos de generación de trayectorias, especialmente cuando se requiere trabajar con manipuladores de diferentes fabricantes.

Por otra parte, RobotStudio ofrece un entorno especializado para el diseño y la validación de estaciones industriales ABB, permitiendo aproximar el comportamiento de la simulación al funcionamiento del controlador real.

Finalmente, EPSON RC+ 7.0 proporciona una integración directa entre la programación y la operación del manipulador EPSON. Sus herramientas de enseñanza de puntos, control de entradas y salidas y generación de matrices de posiciones resultan particularmente útiles para aplicaciones repetitivas de manipulación.

Por lo tanto, la selección de una herramienta no depende únicamente de sus capacidades de simulación, sino también del tipo de aplicación, del fabricante del manipulador y del nivel de integración requerido con el sistema físico.

## 7. Configuración de Entradas y Salidas Digitales

EPSON RC+ 7.0 permite configurar y supervisar las entradas y salidas digitales del controlador del manipulador. Estas señales permiten establecer una comunicación entre el robot y dispositivos externos, como sensores, electroválvulas y actuadores.

Para esta práctica, se utilizaron las señales digitales disponibles en el controlador integrado del EPSON T3-401S para controlar la activación y desactivación de la ventosa durante la rutina de movimiento.

#### Asignación de entradas y salidas digitales

Se definieron las etiquetas `DI_09` y `DO_09`, correspondientes al bit 9 de las entradas y salidas digitales, respectivamente.

| Señal | Bit | Tipo | Función en el laboratorio |
|---|---:|---|---|
| `DI_09` | 9 | Entrada digital | Entrada disponible para recibir una señal externa. No se utiliza en la rutina implementada. |
| `DO_09` | 9 | Salida digital | Control de la activación y desactivación de la ventosa. |

La asignación de etiquetas permite identificar las señales mediante nombres dentro del código, facilitando su programación y evitando tener que referenciar directamente el número de bit.

#### Monitor de entradas y salidas

El monitor de E/S (`I/O Monitor`) de EPSON RC+ 7.0 permite visualizar el estado lógico de las entradas y salidas digitales, así como identificar las etiquetas asignadas a cada una.

![Monitor de entradas y salidas digitales](images/ES.jpeg)

*Figura. Monitor de entradas y salidas digitales de EPSON RC+ 7.0.*

En la interfaz se presentan dos paneles: el izquierdo corresponde a las entradas digitales y el derecho a las salidas digitales. Cada señal cuenta con un indicador que permite identificar su estado.

| Indicador | Estado lógico | Descripción |
|---|---:|---|
| Círculo verde | 1 | Señal activa (ON). |
| Círculo blanco | 0 | Señal inactiva (OFF). |

Adicionalmente, el monitor permite visualizar señales propias del controlador, entre las cuales se encuentran:

| Señal | Descripción |
|---|---|
| `Ready` | Controlador preparado para operar. |
| `Running` | Programa en ejecución. |
| `Paused` | Ejecución del programa pausada. |
| `Error` | Presencia de un error en el controlador. |
| `Warning` | Presencia de una advertencia. |
| `EStopOff` | Parada de emergencia no activa. |

La imagen corresponde al modo de E/S virtual, que permite observar el comportamiento lógico de las señales durante la simulación sin requerir la conexión física de los dispositivos externos.

#### Control de las salidas digitales mediante SPEL+

Para controlar la ventosa desde el programa se utilizaron las instrucciones `On` y `Off`, propias del lenguaje SPEL+.

```vb
On DO_09
Wait 1

Off DO_09
Wait 1
```

| Instrucción | Función |
|---|---|
| `On DO_09` | Activa la salida digital para realizar la sujeción del huevo. |
| `Off DO_09` | Desactiva la salida digital para liberar el huevo. |
| `Wait 1` | Introduce un tiempo de espera de un segundo para permitir la sujeción o liberación. |

Al comienzo de la rutina se establece la salida `DO_09` en estado inactivo. Posteriormente, esta señal se activa cuando el manipulador alcanza la casilla de origen y se desactiva cuando llega a la casilla de destino. Es importante meniconar que la lógica está invertida.


## 8. Diagrama de Flujo: Rutina de Movimiento
![Diagrama de Flujo](images/RutinaScara.png)

##  9. Plano de planta 
<img src="images/plano2.png" alt="Plano2" width="700"  class="centrada">
<img src="images/plano1.png" alt="Plano1" width="700">

Las coordenadas de ubicación de los puntos tuvieron que ser modificadas durante el ejercicio de práctica con el robot, debido a que la cubeta no se encontraba en una posición estandarizada, por lo tanto, las dimensiones indicadas en el plano son medidas preeliminares de los puntos de Origen, PuntoX y PuntoY que se definieron para la simulación y ejecución de la rutina. 

## 10. Código de Rutina

La rutina fue desarrollada en el lenguaje **SPEL+**, propio del entorno de programación EPSON RC+ 7.0. El código se organizó en tres funciones principales, con el propósito de facilitar su comprensión, evitar la repetición de instrucciones y permitir la ejecución ordenada de los movimientos del manipulador.

| Función | Descripción |
|---|---|
| `main()` | Inicializa el manipulador, configura los parámetros de movimiento y ejecuta la rutina principal. |
| `Palletized()` | Define la distribución de la cubeta, almacena la trayectoria y coordina el movimiento alternado de los huevos. |
| `MoverHuevo()` | Ejecuta la recogida, transporte y liberación de un huevo entre dos casillas. |

#### Inicialización del manipulador

En la función `main()` se habilitan los motores, se configuran la velocidad y la aceleración, se selecciona la herramienta correspondiente a la ventosa y se establece el estado inicial de la salida digital `DO_09`.

Adicionalmente, se utiliza la instrucción `Home` para que la rutina comience y finalice en la misma postura de referencia.

#### Definición de la cubeta y puntos de referencia

Para evitar la enseñanza individual de las 30 posiciones de la cubeta, se empleó la instrucción `Pallet`, la cual permite generar una distribución matricial de posiciones a partir de tres puntos de referencia.

```vb
Pallet 1, Origen, PointX, PointY, 6, 5
```

Los parámetros utilizados en esta instrucción se describen a continuación:

| Parámetro | Descripción |
|---|---|
| `1` | Identificador del Pallet generado. |
| `Origen` | Punto correspondiente a la primera casilla de la cubeta, desde el cual se define la distribución de las demás posiciones. |
| `PointX` | Punto correspondiente a la última casilla de la primera fila. Define la dirección y extensión de las columnas. |
| `PointY` | Punto correspondiente a la última casilla de la primera columna. Define la dirección y extensión de las filas. |
| `6` | Número de columnas de la cubeta. |
| `5` | Número de filas de la cubeta. |

A partir de estos tres puntos, el software determina las separaciones entre las casillas y calcula las coordenadas de las 30 posiciones. De esta manera, no es necesario introducir manualmente las distancias entre los huevos ni enseñar cada una de las posiciones de forma independiente.

La siguiente imagen muestra los tres puntos de referencia registrados en el archivo de puntos `robot1.pts` mediante el Administrador de robot.

![Puntos de referencia de la cubeta](images/points.jpeg)

*Figura. Definición de los puntos Origen, PointX y PointY en EPSON RC+ 7.0.*

#### Determinación experimental de los puntos

Durante la implementación física de la rutina, los puntos de referencia se definieron experimentalmente una vez ubicada la cubeta dentro del espacio de trabajo del manipulador.

Para ello, se utilizó la herramienta `Mover y enseñar (Jog & Teach)` del Administrador de robot, la cual permite realizar desplazamientos manuales del efector final y registrar sus coordenadas.

![Herramienta Jog and Teach](images/jogandteach.jpeg)

*Figura. Interfaz de movimiento manual y enseñanza de puntos en EPSON RC+ 7.0.*

El procedimiento empleado consistió en:

1. Ubicar la cubeta de huevos dentro del espacio de trabajo del robot.
2. Seleccionar la herramienta correspondiente a la ventosa (`Tool 1`).
3. Desplazar manualmente la ventosa hasta la primera casilla de la cubeta, ajustando su posición y altura.
4. Registrar la posición mediante la opción `Enseñar`, asignándole la etiqueta `Origen`.
5. Repetir el procedimiento para la última casilla de la primera fila, registrando el punto `PointX`.
6. Realizar el mismo procedimiento para la última casilla de la primera columna, registrando el punto `PointY`.
7. Guardar los puntos y verificar que las posiciones generadas mediante `Pallet` coincidan con la distribución física de la cubeta.

Este método permite adaptar la rutina a diferentes ubicaciones y orientaciones de la cubeta sin modificar la secuencia de movimientos programada. En caso de cambiar su posición, basta con actualizar los tres puntos de referencia y verificar nuevamente la trayectoria.

#### Generación de la trayectoria

Se definió un arreglo denominado `ruta`, compuesto por 30 elementos, que almacena el orden en el cual deben visitarse las casillas de la cubeta.

La secuencia corresponde a un recorrido cerrado del caballo de ajedrez, en el cual cada desplazamiento comprende dos casillas en una dirección y una casilla en la dirección perpendicular.

El huevo A comienza en la casilla 1, mientras que el huevo B comienza en la casilla 30, correspondiente al índice 13 del mismo arreglo. Mediante un ciclo `For` se realizan 29 desplazamientos para cada huevo, alternando sus movimientos.

Para el huevo B se implementó una condición que permite regresar al primer elemento del arreglo cuando se alcanza el último.

```vb
siguienteB = j + 1

If siguienteB = 30 Then
    siguienteB = 0
EndIf
```

De esta forma, ambos huevos utilizan la misma trayectoria con diferentes posiciones iniciales, visitando las 30 casillas de la cubeta sin ocupar simultáneamente una misma posición.

#### Ejecución de los movimientos

La función `MoverHuevo()` recibe como parámetros la casilla de origen y la casilla de destino. Para cada desplazamiento se ejecuta la siguiente secuencia:

1. Posicionamiento de la ventosa en la casilla de origen mediante la instrucción `Jump`.
2. Activación de la salida digital `DO_09` para sujetar el huevo.
3. Tiempo de espera de un segundo para permitir la sujeción.
4. Transporte del huevo hacia la casilla de destino mediante `Jump`.
5. Desactivación de la salida digital para liberar el huevo.
6. Tiempo de espera de un segundo antes de continuar con el siguiente movimiento.

```vb
Function MoverHuevo(inicio As Integer, destino As Integer)

    Jump Pallet(1, inicio)

    On DO_09
    Wait 1

    Jump Pallet(1, destino)

    Off DO_09
    Wait 1

Fend
```

El uso de la instrucción `Jump` permite realizar movimientos de retiro vertical, desplazamiento hacia la posición de destino y aproximación vertical, adecuados para las operaciones de recogida y depósito de los huevos.

La activación y desactivación de la ventosa se realiza directamente desde el programa mediante la salida digital `DO_09`, de manera sincronizada con los movimientos del manipulador.

En total, la rutina ejecuta 58 operaciones de traslado, correspondientes a los 29 desplazamientos de cada huevo, permitiendo que ambos visiten las 30 posiciones de la cubeta. Finalmente, el manipulador retorna a su posición `Home`, dando por terminado el recorrido.

#### Anexos

A continuación, se adjuntan el código fuente de la rutina y el proyecto completo desarrollado en EPSON RC+ 7.0.

| Archivo | Descripción |
|---|---|
| [Main.prg](Codigo/Main.prg) | Código fuente de la rutina implementada en lenguaje SPEL+. |
| [Junior_01.rar](Codigo/Junior_01.rar) | Proyecto completo de EPSON RC+ 7.0, que incluye los archivos necesarios para su apertura y simulación. |


#### Referencias

- [Yaskawa Motoman MH6 – Ficha técnica](https://pdf.directindustry.com/pdf/yaskawa-europe-gmbh/mh6-enpdf/14473-229957.html)
- [ABB IRB140 – Ficha técnica](https://library.e.abb.com/public/7a042a12d98d4e8ca8ff1bfe28597020/IRB%20140_Datasheet_US%20Letter.pdf)
- [Epson T3-401S – Ficha técnica](https://download.epson.com.sg/product_brochures/industrial_robot/ESD/Epson_Robot_T3_Dec2019-v1.pdf)
