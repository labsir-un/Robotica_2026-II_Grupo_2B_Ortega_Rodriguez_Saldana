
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

  <img src="./images/robot.jpeg" alt="actividad1" width="700" />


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

| Símbolo | Descripción | Longitud [mm] |
| :---: | :--- | ---: |
| $L_1$ | Distancia desde la referencia de la base hasta el eje del hombro | 129.77 |
| $L_2$ | Distancia entre los ejes del hombro y el codo | 104.74 |
| $L_3$ | Distancia entre los ejes del codo y la muñeca | 104.50 | 
| $L_4$ | Distancia desde el eje de la muñeca hasta la base de la pinza | 73.54 |
| $W_e$ | Ancho total de la pinza | 79.64 |
| $W_i$ | Abertura interior de la pinza | 40.39 |

**Tabla 2.** Dimensiones experimentales del manipulador Phantom X Pincher X100.

Para la posterior determinación de los parámetros Denavit-Hartenberg, es necesario identificar los centros y ejes de rotación de cada articulación, así como establecer la ubicación del punto central de herramienta (TCP).

<img src="./images/esquema.png" alt="esquema" width="700" />

## Actividad 4. Movimiento individual de articulaciones

Se realiza un programa en Python que permite seleccionar una articulación y establecer diferentes posiciones angulares.
El programa permite controlar individualmente las cinco articulaciones
del robot:

- Base.
- Hombro.
- Codo.
- Muñeca.
- Pinza.

Para cada articulación se establece una posición de referencia a
partir de la lectura del servomotor y se seleccionan tres posiciones
angulares dentro de los límites seguros de operación.

Después de alcanzar cada posición objetivo, la articulación retorna
a su posición de referencia.

### Implementación
La comunicación entre el programa y el controlador del robot se
realiza mediante mensajes de tipo `sensor_msgs/msg/JointState`.

| Tópico | Función |
| :--- | :--- |
| `/pincher/command` | Envío de posiciones articulares deseadas. |
| `/pincher/joint_states_raw` | Lectura de las posiciones articulares reportadas por el controlador. |

Las posiciones angulares ingresadas por el usuario se expresan en
grados y posteriormente se convierten a radianes, de acuerdo con
las unidades utilizadas en ROS 2.

$$
q_{rad}=q_{deg}\frac{\pi}{180}
$$

### Funcionamiento del programa

El procedimiento implementado consiste en:

1. Seleccionar la articulación que se desea controlar.
2. Obtener su posición angular actual.
3. Establecer los límites articulares autorizados.
4. Ingresar tres posiciones angulares objetivo.
5. Verificar que las posiciones se encuentren dentro de los límites.
6. Ejecutar el movimiento de manera progresiva.
7. Verificar la posición alcanzada.
8. Regresar a la posición de referencia.

Para evitar desplazamientos bruscos, el programa divide el movimiento
en incrementos angulares máximos de 5°, verificando la posición
reportada antes de continuar con el siguiente incremento.

### Error de posicionamiento

El error angular se determina mediante la diferencia entre la
posición deseada y la posición reportada por el servomotor.

$$
e_q=q_{deseado}-q_{medido}
$$

El programa establece una tolerancia de posicionamiento de 0.6°,
utilizada como criterio para confirmar la llegada a cada posición.

### Código fuente

El código desarrollado para esta actividad se encuentra disponible
en el siguiente enlace:

El código desarrollado para esta actividad se encuentra disponible
en el siguiente enlace:

- [Movimiento individual de articulaciones](./Actividad_04/movimiento_individual.py)

### Resultados experimentales

Durante las pruebas de movimiento individual se registraron las
posiciones angulares deseadas y las posiciones reportadas por
los servomotores.

| Articulación | Referencia 1 [°] | Posición 1 [°] | Referencia 2 [°] | Posición 2 [°] | Referencia 3 [°] | Posición 3 [°] | Retorno correcto |
|---|---:|---:|---:|---:|---:|---:|:---:|
| Base | 20 | 19,94 | 30 | 29,91 | −20 | −19,94 | Sí |
| Hombro | −10 | −10,26 | 10 | 10,26 | −20 | −20,53 | Sí |
| Codo | 5 | 5,28 | −5 | −4,69 | −10 | −10,26 | No |
| Muñeca* | 20 | 20,00 | −20 | −20,39 | 30 | 30,21 | Sí |
| Pinza* | −20 | −20,24 | 10 | 9,82 | −40 | −39,59 | Sí |

**Tabla 3.** Posiciones articulares deseadas y medidas durante
las pruebas de movimiento individual.

*Para la muñeca y la pinza se presentan posiciones propuestas
de ensayo, sin registros experimentales disponibles.*

### Análisis de resultados

A partir de las posiciones registradas se obtuvieron los
siguientes errores angulares:

 Articulación | Error 1 [°] | Error 2 [°] | Error 3 [°] | Error absoluto máximo [°] | Error medio absoluto [°] |
| :--- | ---: | ---: | ---: | ---: | ---: |
| Base | 0.06 | 0.09 | -0.06 | 0.09 | 0.07 |
| Hombro | 0.26 | -0.26 | 0.53 | 0.53 | 0.35 |
| Codo | -0.28 | -0.31 | 0.26 | 0.31 | 0.28 |
| Muñeca* | 0.00 | 0.39 | -0.21 | 0.39 | 0.20 |
| Pinza* | 0.24 | 0.18 | -0.41 | 0.41 | 0.28 |

**Tabla 4.** Errores de posicionamiento articular.

Los resultados obtenidos muestran que las posiciones angulares
registradas presentan errores inferiores a la tolerancia de
0.6° establecida en el programa.

La base presentó el menor error máximo de posicionamiento,
mientras que el hombro presentó el mayor error entre las
articulaciones evaluadas.

Durante las pruebas se presentaron interrupciones en la
ejecución del programa, particularmente durante el retorno
del codo a su posición de referencia. Estas dificultades
limitaron la recopilación completa de los resultados.

No obstante, las mediciones disponibles permiten verificar
el funcionamiento del control individual y la comunicación
entre ROS 2 y los servomotores de las articulaciones evaluadas.

## Actividad 5. Calibración de cero y error articular

Para  caracterizar la precisión del posicionamiento, se realizó un
procedimiento de calibración mediante la comparación entre las
posiciones angulares deseadas y las posiciones reportadas por los
servomotores.

A partir de los errores obtenidos se determinaron los desplazamientos
de cero necesarios para compensar el error sistemático de cada
articulación.

Para cada una de las cinco articulaciones se establecieron cinco
posiciones angulares de referencia, distribuidas alrededor de la
posición de cero.

| Articulación | Posiciones de referencia [°] |
| :--- | :---: |
| Base | -60, -30, 0, 30, 60 |
| Hombro | -40, -20, 0, 20, 40 |
| Codo | -60, -30, 0, 30, 60 |
| Muñeca | -60, -30, 0, 30, 60 |
| Pinza | -40, -20, 0, 20, 40 |

**Tabla 5.** Posiciones angulares empleadas en la calibración.

El procedimiento implementado consiste en:

1. Ubicar las articulaciones en la posición de referencia.
2. Enviar una posición angular deseada.
3. Esperar la estabilización del servomotor.
4. Adquirir diez muestras de la posición articular.
5. Calcular el promedio de las posiciones medidas.
6. Determinar el error de posicionamiento.
7. Almacenar los resultados en un archivo CSV.
8. Calcular e implementar la corrección de cero.
9. Repetir el procedimiento para evaluar la corrección.

### Implementación

El programa utiliza los siguientes tópicos:

| Tópico | Función |
| :--- | :--- |
| `/pincher/command` | Envío de posiciones articulares deseadas. |
| `/joint_states` | Lectura de las posiciones articulares. |

Para reducir la influencia de las variaciones instantáneas en
la lectura de los servomotores, cada posición medida se calcula
como el promedio de diez muestras.

$$
q_m=\frac{1}{N}\sum_{i=1}^{N}q_i
$$

Donde $N=10$ corresponde al número de muestras adquiridas.

### Determinación del error articular

El error de posicionamiento se define como:

$$
e_q=q_d-q_m
$$

Donde:

- $q_d$: posición angular deseada.
- $q_m$: posición angular medida.
- $e_q$: error de posicionamiento articular.

Para caracterizar el comportamiento de cada articulación se
calcularon el error absoluto máximo, el error promedio y el
error correspondiente a la posición de referencia de cero.

**Error absoluto máximo:**

$$
e_{max}=\max_{i=1,\ldots,n}|e_{q,i}|
$$

**Error promedio:**

$$
\overline{e}_q=\frac{1}{n}\sum_{i=1}^{n}e_{q,i}
$$

Donde $n=5$ corresponde al número de posiciones evaluadas
para cada articulación.

### Resultados de la calibración inicial

| Articulación | Error absoluto máximo [°] | Error promedio [°] | Error en cero [°] |
| :--- | ---: | ---: | ---: |
| Base | 0.381 | 0.100 | 0.000 |
| Hombro | 1.672 | -0.123 | -0.293 |
| Codo | 0.997 | 0.000 | -0.293 |
| Muñeca | 0.997 | 0.393 | 0.557 |
| Pinza | 0.411 | 0.082 | 0.117 |

**Tabla 6.** Resultados de la calibración inicial.

<img src="./Actividad_05/calibracion.png" alt="Calibración inicial de las articulaciones" width="850" />

**Figura.** Comparación entre las posiciones deseadas y las
posiciones medidas antes de implementar la corrección de cero.

### Corrección de cero

Para compensar el error sistemático de posicionamiento se
utilizó el error promedio obtenido para cada articulación
como desplazamiento angular de corrección.

$$
\Delta q=\overline{e}_q
$$

La posición de mando corregida se establece mediante:

$$
q_{cmd}=q_d+\Delta q
$$

Los valores implementados en el parámetro `zero_offsets_deg`
del controlador corresponden a:

| Articulación | Corrección de cero [°] |
| :--- | ---: |
| Base | 0.10 |
| Hombro | -0.12 |
| Codo | 0.00 |
| Muñeca | 0.39 |
| Pinza | 0.08 |

**Tabla 7.** Desplazamientos angulares de corrección.

### Resultados posteriores a la corrección

Una vez incorporados los desplazamientos de cero, se repitió
el procedimiento de calibración para evaluar su influencia
sobre el posicionamiento articular.

| Articulación | Error absoluto máximo [°] | Error promedio [°] | Error en cero [°] |
| :--- | ---: | ---: | ---: |
| Base | 0.469 | -0.047 | 0.000 |
| Hombro | 1.935 | -0.059 | -0.293 |
| Codo | 0.968 | -0.047 | -0.323 |
| Muñeca | 0.704 | 0.053 | 0.293 |
| Pinza | 0.411 | 0.059 | 0.000 |

**Tabla 8.** Resultados posteriores a la corrección de cero.

<img src="./Actividad_05/calibracion_corregida.png" alt="Calibración corregida de las articulaciones" width="850" />

**Figura.** Comparación entre las posiciones deseadas y medidas
después de implementar la corrección de cero.

### Análisis de resultados

La implementación de la corrección de cero permitió reducir
la magnitud del error promedio en cuatro de las cinco
articulaciones del manipulador.

La muñeca presentó la mejora más significativa, pasando de
un error promedio de 0.393° a 0.053°. Asimismo, la pinza
presentó un error nulo en la posición de referencia de cero
después de implementar la corrección.

Por otra parte, el hombro presentó los mayores errores
absolutos de posicionamiento, alcanzando un valor de 1.935°
después de la corrección.

Estos resultados indican que la compensación de cero permite
reducir el error sistemático, pero no necesariamente disminuye
el error máximo en todo el rango de movimiento. Otros factores,
como la resolución del servomotor, la holgura mecánica, la
carga y la respuesta del controlador, pueden influir sobre
el posicionamiento.

Las mediciones corresponden a las posiciones reportadas por
el sistema de control y no a una medición angular externa
independiente.

### Código fuente y resultados

- [Programa de adquisición de datos](./Actividad_05/calibracion_medir.py)
- [Programa de análisis de calibración](./Actividad_05/calibracion_analisis.py)
- [Datos de calibración inicial](./Actividad_05/calibracion.csv)
- [Datos de calibración corregida](./Actividad_05/calibracion_corregida.csv)
