Algoritmo ejercicios_operadores_aritmeticos_1
    Definir n, op, actual Como Entero
    Definir areas Como Real
	
    Escribir "Ingrese el tamaño máximo del arreglo de áreas:"
    Leer n
    Dimension areas[n]
    actual <- 0
	
    Repetir
        op <- MostrarMenu
        Segun op Hacer
            1:
                CrearArea(areas, n, actual)
            2:
                ListarAreas(areas, actual)
            3:
                ActualizarArea(areas, actual)
            4:
                Escribir "Saliendo..."
            De Otro Modo:
                Escribir "Opción inválida."
        FinSegun
    Hasta Que op = 4
FinAlgoritmo


Funcion op <- MostrarMenu
    Definir op Como Entero
    Escribir ""
    Escribir "---- MENU CRUD (Áreas de triángulos) ----"
    Escribir "1. Crear (Calcular y guardar área)"
    Escribir "2. Leer / Listar áreas"
    Escribir "3. Actualizar un área"
    Escribir "4. Salir"
    Escribir "Seleccione una opción (1-4):"
    Leer op
FinFuncion


Funcion  CrearArea(areas Por Referencia, n, actual Por Referencia)
    Definir base, altura, area Como Real
    Si actual = n Entonces
        Escribir "El arreglo está lleno."
    Sino
        Escribir "Ingrese la base:"
        Leer base
        Escribir "Ingrese la altura:"
        Leer altura
        area <- (base * altura) / 2
        actual <- actual + 1
        areas[actual] <- area
        Escribir "Área guardada en posición ", actual, ": ", area
    FinSi
FinFuncion



Funcion  ListarAreas(areas, actual)
    Definir i Como Entero
    Si actual = 0 Entonces
        Escribir "No hay áreas calculadas."
    Sino
        Escribir "Listado de áreas:"
        Para i <- 1 Hasta actual Hacer
            Escribir i, " -> ", areas[i]
        FinPara
    FinSi
FinFuncion



Funcion  ActualizarArea(areas Por Referencia, actual Por Referencia)
    Definir pos Como Entero
    Definir base, altura Como Real
    Si actual = 0 Entonces
        Escribir "No hay áreas para actualizar."
    Sino
        Escribir "Ingrese posición a actualizar (1..", actual, "):"
        Leer pos
        Si pos >= 1 Y pos <= actual Entonces
            Escribir "Valor actual: ", areas[pos]
            Escribir "Ingrese nueva base:"
            Leer base
            Escribir "Ingrese nueva altura:"
            Leer altura
            areas[pos] <- (base * altura) / 2
            Escribir "Área actualizada: ", areas[pos]
        Sino
            Escribir "Posición inválida."
        FinSi
    FinSi
FinFuncion


