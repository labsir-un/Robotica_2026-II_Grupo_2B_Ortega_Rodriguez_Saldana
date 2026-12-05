' Laboratorio 03 - Robotica Industrial
' EPSON T3-401S
' Recorrido completo de dos huevos
' Patron de caballo de ajedrez

Function main

    Motor On
    Power Low
    Accel 100, 100
    Speed 100

    Tool 1
    LimZ 0

    Off DO_09

    ' Posicion inicial
    Home
    Wait 1

    ' Ejecutar trayectoria
    Call Palletized

    ' Posicion final
    Home

    Print "Rutina finalizada"

Fend


Function Palletized

    Integer i
    Integer j
    Integer siguienteB
    Integer ruta(30)

    ' Definir cubeta de 30 posiciones
    Pallet 1, Origen, PointX, PointY, 6, 5

    ' Recorrido completo del caballo
    ruta(0) = 1
    ruta(1) = 9
    ruta(2) = 5
    ruta(3) = 18
    ruta(4) = 29
    ruta(5) = 16
    ruta(6) = 24
    ruta(7) = 28
    ruta(8) = 20
    ruta(9) = 7
    ruta(10) = 3
    ruta(11) = 11
    ruta(12) = 22
    ruta(13) = 30
    ruta(14) = 17
    ruta(15) = 6
    ruta(16) = 10
    ruta(17) = 2
    ruta(18) = 13
    ruta(19) = 26
    ruta(20) = 15
    ruta(21) = 4
    ruta(22) = 12
    ruta(23) = 23
    ruta(24) = 27
    ruta(25) = 19
    ruta(26) = 8
    ruta(27) = 21
    ruta(28) = 25
    ruta(29) = 14

    ' El huevo B comienza en ruta(13)
    ' Es decir, en la casilla 30
    j = 13

    ' 29 movimientos para cada huevo
    For i = 1 To 29

        Print "Ciclo: ", i

        ' Movimiento del huevo A
        Print "Huevo A: ", ruta(i - 1), " -> ", ruta(i)

        Call MoverHuevo(ruta(i - 1), ruta(i))

        ' Calcular siguiente posicion del huevo B
        siguienteB = j + 1

        ' Reiniciar indice al completar el arreglo
        If siguienteB = 30 Then
            siguienteB = 0
        EndIf

        ' Movimiento del huevo B
        Print "Huevo B: ", ruta(j), " -> ", ruta(siguienteB)

        Call MoverHuevo(ruta(j), ruta(siguienteB))

        ' Actualizar posicion del huevo B
        j = siguienteB

    Next

    Print "Huevo A: 30 casillas visitadas"
    Print "Huevo B: 30 casillas visitadas"
    Print "Recorrido completado"

Fend


Function MoverHuevo(inicio As Integer, destino As Integer)

    ' Llegar a la posicion del huevo
    Jump Pallet(1, inicio)

    ' Activar ventosa
    On DO_09
    Wait 1

    ' Transportar huevo
    Jump Pallet(1, destino)

    ' Liberar huevo
    Off DO_09
    Wait 1

Fend
