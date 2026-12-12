
### Laboratorio 5.

Para observar el resultado final del laboratorio y su implementación en el robot real, lo invitamos a visitar el siguiente link:

## Actividad 1. Preparación del robot

Para el desarrollo del laboratorio se utiliza el manipulador Phantom X Pincher X100, equipado con cinco servomotores DYNAMIXEL AX-12A, mediante los cuales se controlan las cuatro articulaciones del brazo robótico y el mecanismo de apertura y cierre de la pinza.

El entorno de trabajo está compuesto por Ubuntu 26.04 LTS, ROS 2 Lyrical Luth y RViz, utilizando los paquetes proporcionados por el Laboratorio de Sistemas Inteligentes y Robótica (LabSIR).

### Preparación y puesta en funcionamiento

Antes de realizar los movimientos del manipulador, se establece el siguiente procedimiento:

1. Ubicar el robot sobre una superficie estable y libre de obstáculos.
2. Verificar las conexiones eléctricas y de comunicación de los servomotores DYNAMIXEL.
3. Energizar el sistema siguiendo las recomendaciones del docente.
4. Inicializar el entorno de ROS 2 y los nodos correspondientes al control del manipulador.
5. Visualizar el modelo tridimensional del robot mediante RViz.
6. Comprobar la correspondencia entre la configuración articular del robot físico y su representación virtual.
7. Establecer una posición inicial segura para el desarrollo de las pruebas posteriores.

Durante la operación del manipulador es necesario garantizar que los movimientos respeten los límites articulares, evitando posibles colisiones, esfuerzos mecánicos excesivos y desplazamientos bruscos.

  <img src="./images/robot.png" alt="actividad1" width="700" />


## Actividad 2. Identificación de motores y articulaciones

El Phantom X Pincher X100 es un manipulador serial constituido por cuatro articulaciones rotacionales que permiten modificar la posición y orientación del efector final. Adicionalmente, cuenta con un mecanismo de apertura y cierre de la pinza, accionado mediante un quinto servomotor.

Cada articulación es accionada por un servomotor DYNAMIXEL AX-12A, identificado mediante un ID individual que permite establecer la comunicación y enviar comandos de posición de manera independiente.

### Identificación de las articulaciones

A partir de la inspección física del manipulador y de los datos registrados durante la práctica, se obtiene la siguiente identificación:

| Articulación | ID | Referencia del servomotor | Sentido positivo | Función |
| :--- | :---: | :---: | :---: | :--- |
| Base | 1 | DYNAMIXEL AX-12A | Default | Rotación del manipulador alrededor del eje vertical. |
| Hombro | 2 | DYNAMIXEL AX-12A | Default | Elevación e inclinación del primer eslabón móvil. |
| Codo | 3 | DYNAMIXEL AX-12A | Default | Flexión y extensión del brazo, modificando su alcance. |
| Muñeca | 4 | DYNAMIXEL AX-12A | Default | Modificación de la orientación del efector final. |
| Pinza | 5 | DYNAMIXEL AX-12A | Default | Apertura y cierre para la sujeción de objetos. |

**Tabla 1.** Identificación de los servomotores y articulaciones del manipulador.

El sentido positivo de movimiento se conserva según la configuración predeterminada del sistema de control (Default). La dirección física correspondiente al movimiento positivo y la posición angular de referencia de cada articulación deberán verificarse experimentalmente.

### Configuración articular del manipulador

Para representar matemáticamente la configuración del robot se define el vector de coordenadas articulares:

$$
\mathbf{q} =
\begin{bmatrix}
q_1 & q_2 & q_3 & q_4 & q_5
\end{bmatrix}^{T}
$$

Donde:

- $q_1$: posición angular de la base.
- $q_2$: posición angular del hombro.
- $q_3$: posición angular del codo.
- $q_4$: posición angular de la muñeca.
- $q_5$: posición angular del servomotor de la pinza.

Para el desarrollo de la cinemática directa e inversa se consideran las primeras cuatro coordenadas articulares, puesto que estas determinan la posición y orientación del efector final. La quinta coordenada se emplea para controlar la apertura y cierre de la pinza.

### Identificación física del robot

  <img src="./images/articulaciones.png" alt="articulaciones" width="700" />


## Actividad 3. Medición del robot

Con el propósito de establecer el modelo geométrico del manipulador y obtener los parámetros necesarios para el posterior desarrollo de la cinemática directa e inversa, se realizó una caracterización dimensional del robot físico.

Para facilitar la identificación de las dimensiones, se ubicó el manipulador en una configuración extendida verticalmente y se registraron las principales distancias entre sus componentes.

### Esquema geométrico del manipulador

<img src="./images/medidas.png" alt="medidas" width="700" />

**Figura.** Identificación de las dimensiones principales del Phantom X Pincher X100.

### Resultados de las mediciones

Las dimensiones obtenidas experimentalmente se presentan en la siguiente tabla. La interpretación geométrica de cada medida se establece preliminarmente a partir del esquema registrado durante la práctica.

| Identificador | Descripción preliminar | Longitud [mm] |
| :---: | :--- | ---: | ---: |
| M1 | Altura parcial del conjunto de la base. | 35.22 |
| M2 | Altura del soporte inferior. | 48.54 |
| M3 | Tramo inferior hasta la articulación del hombro. | 44.17 |
| M4 | Distancia entre el hombro y el codo. | 104.74 |
| M5 | Distancia entre el codo y la muñeca. | 104.50 |
| M6 | Distancia entre la muñeca y el extremo de la pinza. | 73.54 |
| M3 + M1 | Medición conjunta del tramo inferior. | 81.23 |
| Ancho exterior | Ancho exterior de la pinza. | 79.64 |
| Abertura interior | Espacio interno entre los elementos de sujeción. | 40.39 |

**Tabla 2.** Dimensiones experimentales del manipulador Phantom X Pincher X100.

Para la posterior determinación de los parámetros Denavit-Hartenberg, es necesario identificar los centros y ejes de rotación de cada articulación, así como establecer la ubicación del punto central de herramienta (TCP).

<img src="./images/esquema.png" alt="esquema" width="700" />
