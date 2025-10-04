Algoritmo ejercicios_operadores_aritmeticos_7
    Definir n, op, actual Como Entero
    Definir celsius_arr, fahr_arr Como Real
	
    Escribir "Ingrese el tamaño máximo del arreglo de conversiones:"
    Leer n
    Si n <= 0 Entonces
        Escribir "Tamaño inválido. Usando 10 por defecto."
        n <- 10
    FinSi
	
    Dimension celsius_arr[n]
    Dimension fahr_arr[n]
    actual <- 0
	
    Repetir
        MostrarMenu()
        Leer op
		
        Segun op Hacer
            1:
                CrearConversion(celsius_arr, fahr_arr, actual, n)
            2:
                ListarConversiones(celsius_arr, fahr_arr, actual)
            3:
                ActualizarConversion(celsius_arr, fahr_arr, actual)
            4:
                Escribir "Saliendo..."
            De Otro Modo:
                Escribir "Opción inválida."
        FinSegun
    Hasta Que op = 4
FinAlgoritmo

Funcion MostrarMenu
    Escribir ""
    Escribir "---- MENU CRUD (Celsius -> Fahrenheit) ----"
    Escribir "1. Crear (convertir y guardar)"
    Escribir "2. Leer / Listar conversiones"
    Escribir "3. Actualizar una conversión"
    Escribir "4. Salir"
    Escribir "Seleccione una opción (1-4):"
FinFuncion


Funcion  CrearConversion(celsius_arr Por Referencia, fahr_arr Por Referencia, actual Por Referencia, n)
    Definir celsius, fahrenheit Como Real
    Si actual = n Entonces
        Escribir "Arreglo lleno."
    Sino
        Escribir "Ingrese temperatura en °C:"
        Leer celsius
        fahrenheit <- (celsius * 9 / 5) + 32
        actual <- actual + 1
        celsius_arr[actual] <- celsius
        fahr_arr[actual] <- fahrenheit
        Escribir "Guardado en posición ", actual, ": ", celsius, "°C -> ", fahrenheit, "°F"
    FinSi
FinFuncion


Funcion  ListarConversiones(celsius_arr, fahr_arr, actual)
    Definir i Como Entero
    Si actual = 0 Entonces
        Escribir "No hay conversiones guardadas."
    Sino
        Escribir "Pos -> °C -> °F"
        Para i <- 1 Hasta actual Con Paso 1 Hacer
            Escribir i, " -> ", celsius_arr[i], "°C -> ", fahr_arr[i], "°F"
        FinPara
    FinSi
FinFuncion


Funcion  ActualizarConversion(celsius_arr Por Referencia, fahr_arr Por Referencia, actual)
    Definir pos Como Entero
    Definir celsius Como Real
	
    Si actual = 0 Entonces
        Escribir "No hay conversiones para actualizar."
    Sino
        Escribir "Ingrese posición a actualizar (1..", actual, "):"
        Leer pos
        Si pos >= 1 Y pos <= actual Entonces
            Escribir "Valor actual: ", celsius_arr[pos], "°C -> ", fahr_arr[pos], "°F"
            Escribir "Ingrese nuevo valor en °C:"
            Leer celsius
            celsius_arr[pos] <- celsius
            fahr_arr[pos] <- (celsius * 9 / 5) + 32
            Escribir "Actualizado: ", celsius_arr[pos], "°C -> ", fahr_arr[pos], "°F"
        Sino
            Escribir "Posición inválida."
        FinSi
    FinSi
FinFuncion




