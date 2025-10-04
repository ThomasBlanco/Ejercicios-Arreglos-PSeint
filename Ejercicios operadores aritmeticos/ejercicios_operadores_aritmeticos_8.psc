Algoritmo ejercicios_operadores_aritmeticos_8
    Definir n, op, actual Como Entero
    Definir usd_arr, eur_arr Como Real
	
    Escribir "Ingrese el tamaño máximo del arreglo de conversiones:"
    Leer n
    Si n <= 0 Entonces
        Escribir "Tamaño inválido. Usando 10 por defecto."
        n <- 10
    FinSi
	
    Dimension usd_arr[n]
    Dimension eur_arr[n]
    actual <- 0
	
    Repetir
        MostrarMenu
        Leer op
		
        Segun op Hacer
            1:
                CrearConversion(usd_arr, eur_arr, actual, n)
            2:
                ListarConversiones(usd_arr, eur_arr, actual)
            3:
                ActualizarConversion(usd_arr, eur_arr, actual)
            4:
                Escribir "Saliendo..."
            De Otro Modo:
                Escribir "Opción inválida."
        FinSegun
    Hasta Que op = 4
FinAlgoritmo

Funcion  MostrarMenu
    Escribir ""
    Escribir "---- MENU CRUD (USD -> EUR) ----"
    Escribir "1. Crear (convertir y guardar)"
    Escribir "2. Leer / Listar conversiones"
    Escribir "3. Actualizar una conversión"
    Escribir "4. Salir"
    Escribir "Seleccione una opción (1-4):"
FinFuncion

Funcion  CrearConversion(usd_arr Por Referencia, eur_arr Por Referencia, actual Por Referencia, n)
    Definir usd, tasa, eur Como Real
    Si actual = n Entonces
        Escribir "Arreglo lleno. No se puede agregar."
    Sino
        Escribir "Ingrese cantidad en USD:"
        Leer usd
        Escribir "Ingrese la tasa de cambio (1 USD = ? EUR):"
        Leer tasa
        eur <- usd * tasa
        actual <- actual + 1
        usd_arr[actual] <- usd
        eur_arr[actual] <- eur
        Escribir "Guardado en posición ", actual, ": ", usd, " USD -> ", eur, " EUR (tasa ", tasa, ")"
    FinSi
FinFuncion

SubProceso ListarConversiones(usd_arr, eur_arr, actual)
    Definir i Como Entero
    Si actual = 0 Entonces
        Escribir "No hay conversiones guardadas."
    Sino
        Escribir "Pos -> USD -> EUR"
        Para i <- 1 Hasta actual Con Paso 1 Hacer
            Escribir i, " -> ", usd_arr[i], " USD -> ", eur_arr[i], " EUR"
        FinPara
    FinSi
FinSubProceso

Funcion ActualizarConversion(usd_arr Por Referencia, eur_arr Por Referencia, actual)
    Definir pos Como Entero
    Definir usd, tasa Como Real
	
    Si actual = 0 Entonces
        Escribir "No hay conversiones para actualizar."
    Sino
        Escribir "Ingrese posición a actualizar (1..", actual, "):"
        Leer pos
        Si pos >= 1 Y pos <= actual Entonces
            Escribir "Actual: ", usd_arr[pos], " USD -> ", eur_arr[pos], " EUR"
            Escribir "Ingrese nueva cantidad en USD:"
            Leer usd
            Escribir "Ingrese nueva tasa (1 USD = ? EUR):"
            Leer tasa
            usd_arr[pos] <- usd
            eur_arr[pos] <- usd * tasa
            Escribir "Actualizado: ", usd_arr[pos], " USD -> ", eur_arr[pos], " EUR"
        Sino
            Escribir "Posición inválida."
        FinSi
    FinSi
FinFuncion


