// ----------------------------------------------------------------
// TRABAJO INTEGRADOR FINAL
// Ejercicio: Contador de Vocales
// Descripción: Solicita una frase o palabra, la analiza carácter
//              por carácter y cuenta el total de vocales presentes.
// ----------------------------------------------------------------
Algoritmo ContadorVocales
    // Definición de variables
    Definir frase, frase_minuscula, letra Como Caracter
    Definir longitud_frase, i, cantidad_vocales Como Entero
    
    // Inicialización de variables
    cantidad_vocales <- 0
    
    Escribir "=== Analizador de Texto: Contador de Vocales ==="
    Escribir "Ingrese una palabra o frase:"
    Leer frase
    
    // Convertimos todo a minúsculas para simplificar la comparación (evalúa 'A' y 'a' por igual)
    frase_minuscula <- Minusculas(frase)
    
    // Obtenemos el tamaño del texto para saber cuántas vueltas dar
    longitud_frase <- Longitud(frase_minuscula)
    
    // Bucle para recorrer la frase posición por posición (en PSeInt las cadenas empiezan en 1)
    Para i <- 1 Hasta longitud_frase Con Paso 1 Hacer
        // Extraemos un solo carácter de la posición actual
        letra <- Subcadena(frase_minuscula, i, i)
        
        // Verificamos si el carácter extraído es una vocal
        Si letra = "a" O letra = "e" O letra = "i" O letra = "o" O letra = "u" Entonces
            cantidad_vocales <- cantidad_vocales + 1
        FinSi
    FinPara
    
    // Presentación de resultados
    Escribir "--------------------------------------------------------------------------------"
    Escribir "Texto original analizado: ", frase
    Escribir "Total de vocales encontradas: ", cantidad_vocales
    Escribir "--------------------------------------------------------------------------------"
    
FinAlgoritmo