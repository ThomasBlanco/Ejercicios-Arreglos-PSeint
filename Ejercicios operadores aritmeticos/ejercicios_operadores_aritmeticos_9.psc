Algoritmo ejercicios_operadores_aritmeticos_9
    Definir max_tamaño, op, actual Como Entero
    Definir areas Como Real
	
    Escribir "Ingrese el tamaño máximo del arreglo de áreas:"
    Leer max_tamaño
    Si max_tamaño <= 0 Entonces
        Escribir "Tamaño inválido. Usando 10 por defecto."
        max_tamaño <- 10
    FinSi
	
    Dimension areas[max_tamaño]
    actual <- 0
	
    Repetir
        MostrarMenu()
        Leer op
		
        Segun op Hacer
            1:
                CrearArea(areas, actual, max_tamaño)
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

Funcion MostrarMenu()
    Escribir ""
    Escribir "---- MENU CRUD (ÁREAS DE TRAPECIOS) ----"
    Escribir "1. Crear (calcular y guardar)"
    Escribir "2. Leer / Listar áreas"
    Escribir "3. Actualizar un área"
    Escribir "4. Salir"
    Escribir "Seleccione una opción (1-4):"
FinFuncion


Funcion CrearArea(areas Por Referencia, actual Por Referencia, max_tamaño)
    Definir baseMayor, baseMenor, altura, area Como Real
    Si actual = max_tamaño Entonces
        Escribir "El arreglo está lleno. No se puede agregar."
    Sino
        Escribir "Ingrese base mayor (B):"
        Leer baseMayor
        Escribir "Ingrese base menor (b):"
        Leer baseMenor
        Escribir "Ingrese altura (h):"
        Leer altura
        area <- ((baseMayor + baseMenor) * altura) / 2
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
        Escribir "Listado de áreas (posición -> área):"
        Para i <- 1 Hasta actual Con Paso 1 Hacer
            Escribir i, " -> ", areas[i]
        FinPara
    FinSi
FinFuncion

Funcion ActualizarArea(areas Por Referencia, actual)
    Definir pos Como Entero
    Definir baseMayor, baseMenor, altura, area Como Real
    Si actual = 0 Entonces
        Escribir "No hay áreas para actualizar."
    Sino
        Escribir "Ingrese la posición a actualizar (1..", actual, "):"
        Leer pos
        Si pos >= 1 Y pos <= actual Entonces
            Escribir "Valor actual: ", areas[pos]
            Escribir "Ingrese nueva base mayor (B):"
            Leer baseMayor
            Escribir "Ingrese nueva base menor (b):"
            Leer baseMenor
            Escribir "Ingrese nueva altura (h):"
            Leer altura
            area <- ((baseMayor + baseMenor) * altura) / 2
            areas[pos] <- area
            Escribir "Área actualizada en posición ", pos, ": ", areas[pos]
        Sino
            Escribir "Posición inválida."
        FinSi
    FinSi
FinFuncion




