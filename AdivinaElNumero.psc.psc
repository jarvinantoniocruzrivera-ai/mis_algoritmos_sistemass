Algoritmo AdivinaElNumero
    Definir numeroSecreto, intento, intentosRestantes, diferencia Como Entero;
    
    // Generar número aleatorio entre 1 y 100
    numeroSecreto <- azar(100) + 1;
    intentosRestantes <- 4;
    
    Escribir "¡Bienvenido al juego de adivinar el número!";
    Escribir "Tienes 4 intentos para adivinar un número entre 1 y 100.";
    
    Mientras intentosRestantes > 0 Hacer
        Escribir "Te quedan ", intentosRestantes, " intentos. Introduce tu número:";
        Leer intento;
		si intento < 0 Entonces
			escribir"numero negativo no valido";
			intentosRestantes <-0;
		SiNo
			si intento = numeroSecreto Entonces
				escribir"¡felicidades! has adivinado al numero";
				intentosRestantes <- 0;
			sino
				intentosRestantes <- intentosRestantes -1;
				si intentosRestantes > 0 Entonces
					diferencia <- abs(numeroSecreto - intento);
					si  diferencia <= 10 Entonces
						escribir "estas muy caliente!(cerca)";
					SiNo
						escribir"estas frio (lejos)";
					FinSi
				SiNo
				escribir"¡se acabaran tus intentos ! el numero era:",numeroSecreto;	
				FinSi
			FinSi
		FinSi
	FinMientras
	
FinAlgoritmo
