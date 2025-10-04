Algoritmo ejercicios_operadores_aritmeticos_3
	Definir n, op, i, pos, actual Como Entero
    Definir long, ancho, area Como Real
    Definir areas Como Real
	Escribir "Ingrese el tamaño máximo del arreglo de áreas:"
	Leer n
	Dimension areas[n]
	actual <- 0
	
	Repetir
		Escribir ""
		Escribir "---- MENU CRUD (Áreas de Rectángulos) ----"
		Escribir "1. Crear (Calcular y guardar área)"
		Escribir "2. Leer / Listar áreas"
		Escribir "3. Actualizar un área"
		Escribir "4. Salir"
		Escribir "Seleccione una opción (1-4):"
		Leer op
		
		Segun op Hacer
			1:
				CrearArea(areas, actual, n)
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
	
    Funcion CrearArea(areas Por Referencia, actual Por Referencia, n)
        Definir long, ancho, area Como Real
        Si actual = n Entonces
            Escribir "El arreglo está lleno."
        Sino
            Escribir "Ingrese la longitud:"
            Leer long
            Escribir "Ingrese el ancho:"
            Leer ancho
            area <- long * ancho
            actual <- actual + 1
            areas[actual] <- area
            Escribir "Área guardada en posición ", actual, ": ", area
        FinSi
FinFuncion

Funcion ListarAreas(areas, actual)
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

Funcion ActualizarArea(areas Por Referencia, actual)
	Definir pos, long, ancho Como Real
	Si actual = 0 Entonces
		Escribir "No hay áreas para actualizar."
	Sino
		Escribir "Ingrese posición a actualizar (1..", actual, "):"
		Leer pos
		Si pos >= 1 Y pos <= actual Entonces
			Escribir "Valor actual: ", areas[pos]
			Escribir "Ingrese nueva longitud:"
			Leer long
			Escribir "Ingrese nuevo ancho:"
			Leer ancho
			areas[pos] <- long * ancho
			Escribir "Área actualizada: ", areas[pos]
		Sino
			Escribir "Posición inválida."
		FinSi
	FinSi
FinFuncion



