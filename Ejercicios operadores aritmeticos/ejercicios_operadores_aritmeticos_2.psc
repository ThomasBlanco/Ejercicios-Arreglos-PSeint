Algoritmo ejercicios_operadores_aritmeticos_2
    Definir n, op, actual Como Entero
    Definir volumenes Como Real
	
    Escribir "Ingrese el tamaño máximo del arreglo de volúmenes:"
    Leer n
    Dimension volumenes[n]
    actual <- 0
	
    Repetir
        op <- MostrarMenu
        Segun op Hacer
            1:
                CrearVolumen(volumenes, n, actual)
            2:
                ListarVolumenes(volumenes, actual)
            3:
                ActualizarVolumen(volumenes, actual)
            4:
                Escribir "Saliendo..."
            De Otro Modo:
                Escribir "Opción inválida."
        FinSegun
    Hasta Que op = 4
FinAlgoritmo


Funcion opcion <- MostrarMenu
    Definir opcion Como Entero
    Escribir ""
    Escribir "---- MENU CRUD (Volúmenes de Esferas) ----"
    Escribir "1. Crear (Calcular y guardar volumen)"
    Escribir "2. Leer / Listar volúmenes"
    Escribir "3. Actualizar un volumen"
    Escribir "4. Salir"
    Escribir "Seleccione una opción (1-4):"
    Leer opcion
FinFuncion


Funcion  CrearVolumen(volumenes Por Referencia, n, actual Por Referencia)
    Definir radio, volumen Como Real
    Si actual = n Entonces
        Escribir "El arreglo está lleno."
    Sino
        Escribir "Ingrese el radio de la esfera:"
        Leer radio
        volumen <- (4.0/3.0) * 3.1416 * radio^3
        actual <- actual + 1
        volumenes[actual] <- volumen
        Escribir "Volumen guardado en posición ", actual, ": ", volumen
    FinSi
FinFuncion



Funcion  ListarVolumenes(volumenes, actual)
    Definir i Como Entero
    Si actual = 0 Entonces
        Escribir "No hay volúmenes calculados."
    Sino
        Escribir "Listado de volúmenes:"
        Para i <- 1 Hasta actual Hacer
            Escribir i, " -> ", volumenes[i]
        FinPara
    FinSi
FinFuncion


Funcion  ActualizarVolumen(volumenes Por Referencia, actual)
    Definir pos Como Entero
    Definir radio Como Real
    Si actual = 0 Entonces
        Escribir "No hay volúmenes para actualizar."
    Sino
        Escribir "Ingrese posición a actualizar (1..", actual, "):"
        Leer pos
        Si pos >= 1 Y pos <= actual Entonces
            Escribir "Valor actual: ", volumenes[pos]
            Escribir "Ingrese nuevo radio:"
            Leer radio
            volumenes[pos] <- (4.0/3.0) * 3.1416 * radio^3
            Escribir "Volumen actualizado: ", volumenes[pos]
        Sino
            Escribir "Posición inválida."
        FinSi
    FinSi
FinFuncion


