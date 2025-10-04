Algoritmo ejercicios_operadores_aritmeticos_4
    Definir n, op, actual Como Entero
    Definir volumenes Como Real
	
    Escribir "Ingrese el tamaño máximo del arreglo de volúmenes: "
    Leer n
    Dimension volumenes[n]
    actual <- 0
	
    Repetir
        MostrarMenu
        Leer op
		
        Segun op Hacer
            1:
                CrearVolumen(volumenes, actual, n)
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

Funcion  MostrarMenu
    Escribir ""
    Escribir "---- MENU CRUD (Volúmenes de Cilindros) ----"
    Escribir "1. Crear (Calcular y guardar volumen)"
    Escribir "2. Leer / Listar volúmenes"
    Escribir "3. Actualizar un volumen"
    Escribir "4. Salir"
    Escribir "Seleccione una opción (1-4):"
FinFuncion


Funcion  CrearVolumen(volumenes Por Referencia, actual Por Referencia, n)
    Definir radio, altura, volumen Como Real
    Si actual = n Entonces
        Escribir "El arreglo está lleno."
    Sino
        Escribir "Ingrese el radio de la base:"
        Leer radio
        Escribir "Ingrese la altura:"
        Leer altura
        volumen <- 3.1416 * (radio^2) * altura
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
        Para i <- 1 Hasta actual Con Paso 1 Hacer
            Escribir i, " -> ", volumenes[i]
        FinPara
    FinSi
FinFuncion

Funcion ActualizarVolumen(volumenes Por Referencia, actual)
    Definir pos Como Entero
    Definir radio, altura Como Real
	
    Si actual = 0 Entonces
        Escribir "No hay volúmenes para actualizar."
    Sino
        Escribir "Ingrese posición a actualizar (1..", actual, "):"
        Leer pos
        Si pos >= 1 Y pos <= actual Entonces
            Escribir "Valor actual: ", volumenes[pos]
            Escribir "Ingrese nuevo radio:"
            Leer radio
            Escribir "Ingrese nueva altura:"
            Leer altura
            volumenes[pos] <- 3.1416 * (radio^2) * altura
            Escribir "Volumen actualizado: ", volumenes[pos]
        Sino
            Escribir "Posición inválida."
        FinSi
    FinSi
FinFuncion
