//####################################################################################################Parte Grafica######################################################################################

//Rellena el tablero con sus respectivos casilleros
Funcion llenarTablero(tablero)
	tablero[0, 0] <- "---------------";
	tablero[0, 1] <- "|             |"; 
	tablero[0, 2] <- "|             |";
	tablero[0, 3] <- "|    SALIDA   |";
	tablero[0, 4] <- "|    + $200   |";
	tablero[0, 5] <- "|             |";
	tablero[0, 6] <- "---------------";
	
	tablero[1, 0] <- "---------------";
	tablero[1, 1] <- "|             |";
	tablero[1, 2] <- "|-------------|";
	tablero[1, 3] <- "|    Wilde    |";
	tablero[1, 4] <- "|             |";
	tablero[1, 5] <- "|     $60     |";
	tablero[1, 6] <- "---------------";
	
	tablero[2, 0] <- "---------------";
	tablero[2, 1] <- "|             |";
	tablero[2, 2] <- "|             |";
	tablero[2, 3] <- "|    QUINI    |";
	tablero[2, 4] <- "|             |";
	tablero[2, 5] <- "|             |";
	tablero[2, 6] <- "---------------";
	
	tablero[3, 0] <- "---------------";
	tablero[3, 1] <- "|             |";
	tablero[3, 2] <- "|-------------|";
	tablero[3, 3] <- "|   Dock Sud  |";
	tablero[3, 4] <- "|             |";
	tablero[3, 5] <- "|     $60     |";
	tablero[3, 6] <- "---------------";
	
	tablero[4, 0] <- "---------------";
	tablero[4, 1] <- "|             |";
	tablero[4, 2] <- "| FERROCARRIL |";
	tablero[4, 3] <- "| SAN MARTIN  |";
	tablero[4, 4] <- "|             |";
	tablero[4, 5] <- "|     $200    |";
	tablero[4, 6] <- "---------------";
	
	tablero[5, 0] <- "---------------";
	tablero[5, 1] <- "|             |";
	tablero[5, 2] <- "|-------------|";
	tablero[5, 3] <- "|  Gutiérrez  |";
	tablero[5, 4] <- "|             |";
	tablero[5, 5] <- "|     $100    |";
	tablero[5, 6] <- "---------------";
	
	tablero[6, 0] <- "---------------";
	tablero[6, 1] <- "|             |";
	tablero[6, 2] <- "|-------------|";
	tablero[6, 3] <- "|    Hudson   |";
	tablero[6, 4] <- "|             |";
	tablero[6, 5] <- "|     $100    |";
	tablero[6, 6] <- "---------------";
	
	tablero[7, 0] <- "---------------";
	tablero[7, 1] <- "|             |"; 
	tablero[7, 2] <- "|-------------|"; 
	tablero[7, 3] <- "|   Ranelagh  |"; 
	tablero[7, 4] <- "|             |"; 
	tablero[7, 5] <- "|     $120    |"; 
	tablero[7, 6] <- "---------------";
	
	tablero[8, 0] <- "---------------";
	tablero[8, 1] <- "|             |";
	tablero[8, 2] <- "|    VISITA   |";
	tablero[8, 3] <- "|-------------|";
	tablero[8, 4] <- "|    CARCEL   |";
	tablero[8, 5] <- "|             |";
	tablero[8, 6] <- "---------------";
	
	tablero[9, 0] <- "---------------";
	tablero[9, 1] <- "|             |";
	tablero[9, 2] <- "|-------------|"; 
	tablero[9, 3] <- "|   Ezpleta   |"; 
	tablero[9, 4] <- "|             |"; 
	tablero[9, 5] <- "|     $140    |"; 
	tablero[9, 6] <- "---------------";
	
	tablero[10, 0] <- "---------------";
	tablero[10, 1] <- "|             |";
	tablero[10, 2] <- "|             |";
	tablero[10, 3] <- "|     AFIP    |";
	tablero[10, 4] <- "|             |";
	tablero[10, 5] <- "|             |";
	tablero[10, 6] <- "---------------";
	
	tablero[11, 0] <- "---------------";
	tablero[11, 1] <- "|             |"; 
	tablero[11, 2] <- "|-------------|"; 
	tablero[11, 3] <- "| S.F. Solano |"; 
	tablero[11, 4] <- "|             |"; 
	tablero[11, 5] <- "|     $160    |"; 
	tablero[11, 6] <- "---------------";
	
	tablero[12, 0] <- "---------------";
	tablero[12, 1] <- "|             |"; 
	tablero[12, 2] <- "| FERROCARRIL |"; 
	tablero[12, 3] <- "|     ROCA    |"; 
	tablero[12, 4] <- "|             |"; 
	tablero[12, 5] <- "|     $200    |"; 
	tablero[12, 6] <- "---------------";
	
	tablero[13, 0] <- "---------------";
	tablero[13, 1] <- "|             |"; 
	tablero[13, 2] <- "|-------------|"; 
	tablero[13, 3] <- "|   Adrogué   |"; 
	tablero[13, 4] <- "|             |"; 
	tablero[13, 5] <- "|     $180    |"; 
	tablero[13, 6] <- "---------------";
	
	tablero[14, 0] <- "---------------";
	tablero[14, 1] <- "|             |"; 
	tablero[14, 2] <- "|-------------|"; 
	tablero[14, 3] <- "|   Burzaco   |"; 
	tablero[14, 4] <- "|             |"; 
	tablero[14, 5] <- "|     $180    |"; 
	tablero[14, 6] <- "---------------";
	
	tablero[15, 0] <- "---------------";
	tablero[15, 1] <- "|             |"; 
	tablero[15, 2] <- "|-------------|"; 
	tablero[15, 3] <- "|     Glew    |"; 
	tablero[15, 4] <- "|             |"; 
	tablero[15, 5] <- "|     $200    |"; 
	tablero[15, 6] <- "---------------";
	
	tablero[16, 0] <- "---------------";
	tablero[16, 1] <- "|             |";
	tablero[16, 2] <- "|  ESTACION-  |";
	tablero[16, 3] <- "|   AMIENTO   |";
	tablero[16, 4] <- "|             |";
	tablero[16, 5] <- "|    24 Hs.   |";
	tablero[16, 6] <- "---------------";
	
	tablero[17, 0] <- "---------------";
	tablero[17, 1] <- "|             |"; 
	tablero[17, 2] <- "|-------------|"; 
	tablero[17, 3] <- "|  V. Fiorito |"; 
	tablero[17, 4] <- "|             |"; 
	tablero[17, 5] <- "|     $220    |"; 
	tablero[17, 6] <- "---------------";
	
	tablero[18, 0] <- "---------------";
	tablero[18, 1] <- "|             |";
	tablero[18, 2] <- "|             |";
	tablero[18, 3] <- "|    QUINI    |";
	tablero[18, 4] <- "|             |";
	tablero[18, 5] <- "|             |";
	tablero[18, 6] <- "---------------";
	
	tablero[19, 0] <- "---------------";
	tablero[19, 1] <- "|             |"; 
	tablero[19, 2] <- "|-------------|"; 
	tablero[19, 3] <- "|  Temperley  |"; 
	tablero[19, 4] <- "|             |"; 
	tablero[19, 5] <- "|     $220    |"; 
	tablero[19, 6] <- "---------------";
	
	tablero[20, 0] <- "---------------";
	tablero[20, 1] <- "|             |"; 
	tablero[20, 2] <- "| FERROCARRIL |"; 
	tablero[20, 3] <- "|  SARMIENTO  |"; 
	tablero[20, 4] <- "|             |"; 
	tablero[20, 5] <- "|     $200    |"; 
	tablero[20, 6] <- "---------------";
	
	tablero[21, 0] <- "---------------";
	tablero[21, 1] <- "|             |"; 
	tablero[21, 2] <- "|-------------|"; 
	tablero[21, 3] <- "|   La Reja   |"; 
	tablero[21, 4] <- "|             |"; 
	tablero[21, 5] <- "|     $260    |"; 
	tablero[21, 6] <- "---------------";
	
	tablero[22, 0] <- "---------------";
	tablero[22, 1] <- "|             |"; 
	tablero[22, 2] <- "|-------------|"; 
	tablero[22, 3] <- "|    Trujui   |"; 
	tablero[22, 4] <- "|             |"; 
	tablero[22, 5] <- "|     $260    |"; 
	tablero[22, 6] <- "---------------";
	
	tablero[23, 0] <- "---------------";
	tablero[23, 1] <- "|             |"; 
	tablero[23, 2] <- "|-------------|"; 
	tablero[23, 3] <- "| F. Alvarez  |"; 
	tablero[23, 4] <- "|             |"; 
	tablero[23, 5] <- "|     $280    |"; 
	tablero[23, 6] <- "---------------";
	
	tablero[24, 0] <- "---------------";
	tablero[24, 1] <- "|             |"; 
	tablero[24, 2] <- "|             |"; 
	tablero[24, 3] <- "|    PENAL    |"; 
	tablero[24, 4] <- "|    DEVOTO   |"; 
	tablero[24, 5] <- "|             |"; 
	tablero[24, 6] <- "---------------";
	
	tablero[25, 0] <- "---------------";
	tablero[25, 1] <- "|             |"; 
	tablero[25, 2] <- "|-------------|"; 
	tablero[25, 3] <- "|   Caseros   |"; 
	tablero[25, 4] <- "|             |"; 
	tablero[25, 5] <- "|     $300    |"; 
	tablero[25, 6] <- "---------------";
	
	tablero[26, 0] <- "---------------";
	tablero[26, 1] <- "|             |"; 
	tablero[26, 2] <- "|             |"; 
	tablero[26, 3] <- "|     AFIP    |"; 
	tablero[26, 4] <- "|             |"; 
	tablero[26, 5] <- "|             |"; 
	tablero[26, 6] <- "---------------";
	
	tablero[27, 0] <- "---------------";
	tablero[27, 1] <- "|             |"; 
	tablero[27, 2] <- "|-------------|"; 
	tablero[27, 3] <- "|  Ciudadela  |"; 
	tablero[27, 4] <- "|             |"; 
	tablero[27, 5] <- "|     $320    |"; 
	tablero[27, 6] <- "---------------";
	
	tablero[28, 0] <- "---------------";
	tablero[28, 1] <- "|             |"; 
	tablero[28, 2] <- "| FERROCARRIL |";
	tablero[28, 3] <- "|   B. NORTE  |"; 
	tablero[28, 4] <- "|             |"; 
	tablero[28, 5] <- "|     $200    |"; 
	tablero[28, 6] <- "---------------";
	
	tablero[29, 0] <- "---------------";
	tablero[29, 1] <- "|             |"; 
	tablero[29, 2] <- "|-------------|"; 
	tablero[29, 3] <- "|   Palermo   |"; 
	tablero[29, 4] <- "|             |"; 
	tablero[29, 5] <- "|     $350    |"; 
	tablero[29, 6] <- "---------------";
	
	tablero[30, 0] <- "---------------";
	tablero[30, 1] <- "|             |"; 
	tablero[30, 2] <- "|-------------|"; 
	tablero[30, 3] <- "|   Recoleta  |"; 
	tablero[30, 4] <- "|             |"; 
	tablero[30, 5] <- "|     $350    |"; 
	tablero[30, 6] <- "---------------";
	
	tablero[31, 0] <- "---------------";
	tablero[31, 1] <- "|             |"; 
	tablero[31, 2] <- "|-------------|"; 
	tablero[31, 3] <- "|  Balvanera  |"; 
	tablero[31, 4] <- "|             |"; 
	tablero[31, 5] <- "|     $400    |"; 
	tablero[31, 6] <- "---------------";
FinFuncion

// Rellena el vector grafico de los dados
Funcion inicializarGrafDados(grafDados)
    grafDados[0,0] <- "xxxxxxxxxxx";
    grafDados[0,1] <- "x         x";
    grafDados[0,2] <- "x    O    x";
    grafDados[0,3] <- "x         x";
    grafDados[0,4] <- "xxxxxxxxxxx";
	
    grafDados[1,0] <- "xxxxxxxxxxx";
    grafDados[1,1] <- "x O       x";
    grafDados[1,2] <- "x         x";
    grafDados[1,3] <- "x       O x";
    grafDados[1,4] <- "xxxxxxxxxxx";
	
    grafDados[2,0] <- "xxxxxxxxxxx";
    grafDados[2,1] <- "x O       x";
    grafDados[2,2] <- "x    O    x";
    grafDados[2,3] <- "x       O x";
    grafDados[2,4] <- "xxxxxxxxxxx";
	
    grafDados[3,0] <- "xxxxxxxxxxx";
    grafDados[3,1] <- "x O     O x";
    grafDados[3,2] <- "x         x";
    grafDados[3,3] <- "x O     O x";
    grafDados[3,4] <- "xxxxxxxxxxx";
	
    grafDados[4,0] <- "xxxxxxxxxxx";
    grafDados[4,1] <- "x O     O x";
    grafDados[4,2] <- "x    O    x";
    grafDados[4,3] <- "x O     O x";
    grafDados[4,4] <- "xxxxxxxxxxx";
	
    grafDados[5,0] <- "xxxxxxxxxxx";
    grafDados[5,1] <- "x O     O x";
    grafDados[5,2] <- "x O     O x";
    grafDados[5,3] <- "x O     O x";
    grafDados[5,4] <- "xxxxxxxxxxx";
FinFuncion

//Copia una cadena especifica de una casilla dada del tablero y se la pasa a una cadena de caracteres
Funcion copiarCadena(tablero, cadenaFila, casilla, fila, anchoCasilla)
	Para i <- 0 Hasta anchoCasilla-1 Hacer
		cadenaFila[i] <- Subcadena(tablero[casilla,fila], i, i);
	FinPara
	
	tablero[casilla,fila] <- "";
FinFuncion

//Modifica una cadena especifica de una casilla dada del tablero con una cadena de caracteres
Funcion modificarCadena(tablero, cadenaFila, casilla, fila, anchoCasilla)
	Para i <- 0 Hasta anchoCasilla-1 Hacer
		tablero[casilla,fila] <- Concatenar(tablero[casilla,fila], cadenaFila[i]);
	FinPara
FinFuncion

//Asigna las piezas iniciales de los jugadores segun su simbolo y la cantidad de jugadores que habran en la partida
Funcion asignarPiezas(tablero, cantJugadores, posCadena, simbolosJugadores)
	Definir cadenaFila Como Caracter;
	Definir anchoCasilla Como Entero;
	
	anchoCasilla <- Longitud(tablero[0,1]);
	
	Dimension cadenaFila[anchoCasilla];
	
	copiarCadena(tablero, cadenaFila, 0, 1, anchoCasilla);
	
	para i <- 0 Hasta cantJugadores-1 Hacer
		cadenaFila[posCadena[i]] <- simbolosJugadores[i];
		cadenaFila[posCadena[i]+1] <- ConvertirATexto(i+1);
	FinPara
	
	modificarCadena(tablero, cadenaFila, 0, 1, anchoCasilla);
FinFuncion

//Genera la cantidad recibida de espacios en horizontal
Funcion generarEspacios(cant)
	Definir espacios Como Cadena;
	espacios <- "";
	
	Para i <- 0 Hasta cant-1 Hacer
		espacios <- Concatenar(espacios, " ");
	FinPara
	
	Escribir Sin Saltar espacios;
FinFuncion

//Muestra el tablero en la pantalla
Funcion dibujarTablero(tablero, filas, casillas, altoCasilla)
	Definir grafLetras Como Cadena;
	
	Dimension grafLetras[3, altoCasilla];
	
	//Creo los graficos de las letras que iran en medio de la pantalla
	grafLetras[0,0] <- " **         ** ";
	grafLetras[0,1] <- " **         ** ";
	grafLetras[0,2] <- " **         ** ";
	grafLetras[0,3] <- " **         ** ";
	grafLetras[0,4] <- " **         ** ";
	grafLetras[0,5] <- "  **       **  ";
	grafLetras[0,6] <- "   *********   ";
	
	grafLetras[1,0] <- " ************* ";
	grafLetras[1,1] <- "      ***      ";
	grafLetras[1,2] <- "      ***      ";
	grafLetras[1,3] <- "      ***      ";
	grafLetras[1,4] <- "      ***      ";
	grafLetras[1,5] <- "      ***      ";
	grafLetras[1,6] <- "      ***      ";
	
	grafLetras[2,0] <- " ***        ** ";
	grafLetras[2,1] <- " *****      ** ";
	grafLetras[2,2] <- " ** ***     ** ";
	grafLetras[2,3] <- " **  ***    ** ";
	grafLetras[2,4] <- " **   ***   ** ";
	grafLetras[2,5] <- " **    ***  ** ";
	grafLetras[2,6] <- " **     ****** ";
	
	Borrar Pantalla;
	
	// Recorre cada fila de casillas del tablero
	Para fil <- 0 Hasta filas-1 Hacer
		
		// Recorre cada linea dentro de la casilla del tablero
		Para lin <- 0 Hasta altoCasilla-1 Hacer
			cadenaLinea <- "";
			
			//Recorre cada columna de casillas del tablero
			Para col <- 0 Hasta filas-1 Hacer
				cadenaLinea <- cadenaLinea + obtenerContenidoTabVacio(tablero, grafLetras, fil, col, lin, filas);
			FinPara
			Escribir cadenaLinea;
		FinPara
	FinPara
FinFuncion

// Subfuncion que decide que dibujar en la pantalla para el tablero normal
Funcion contenido <- obtenerContenidoTabVacio(tablero, grafLetras, fil, col, lin, filas)
	Si fil = 0 Entonces
		contenido <- tablero[col, lin];	// fila superior
	SiNo
		Si fil = filas - 1 Entonces
			contenido <- tablero[24 - col, lin]; // fila inferior
		SiNo
			Si col = 0 Entonces
				contenido <- tablero[32 - fil, lin]; // lado izquierdo
			SiNo
				Si col = filas - 1 Entonces
					contenido <- tablero[8 + fil, lin]; // lado derecho
				SiNo
					Si fil = 4 Y col >= 3 Y col <= 5 Entonces
						contenido <- grafLetras[col - 3, lin]; // letras centrales
					SiNo
						contenido <- "               "; // espacio vacío
					FinSi
				FinSi
			FinSi
		FinSi
	FinSi
FinFuncion

// Cambia el estado de una casilla indicada. El estado sera dado por un numero
// Por el momento, si el estado es 1, la casilla sera rodeada por "@" y sirve para indicar que hay un jugador o que se esta moviendo
// Si se ingresa otro numero como estado se vera normal
Funcion cambiarEstadoCasilla(tablero, altoCasilla, anchoCasilla, casilla, estado)
	Definir grafCasilla Como Cadena;
	Definir bordeHorizontal, bordeVertical Como Caracter;
	
	Dimension grafCasilla[altoCasilla, anchoCasilla];
	
	bordeHorizontal <- "-";
	bordeVertical <- "|";
	Si estado = 1 Entonces
		bordeHorizontal <- "@";
		bordeVertical <- "@";
	FinSi
	
	// Recorre los bordes de la casilla cambiandolos al estilo indicado
	Para i <- 0 Hasta altoCasilla-1 Hacer
		Para j <- 0 Hasta anchoCasilla-1 Hacer
			
			Si (i = 0 O i = altoCasilla-1) Entonces
				grafCasilla[i, j] <- bordeHorizontal;
			SiNo
				Si(j = 0 O j = anchoCasilla-1) Entonces
					grafCasilla[i, j] <- bordeVertical;
				SiNo
					grafCasilla[i, j] <- Subcadena(tablero[casilla, i], j, j);
				FinSi
			FinSi
			
		FinPara
		tablero[casilla, i] <- "";
	FinPara
	
	Para i <- 0 Hasta altoCasilla-1 Hacer
		Para j <- 0 Hasta anchoCasilla-1 Hacer
			tablero[casilla, i] <- Concatenar(tablero[casilla, i], grafcasilla[i,j]);
		FinPara
	FinPara
	
FinFuncion

// Mueve la pieza de el jugador una cantidad de pasos indicada
// Segun la velocidad, la pieza ira mas rapido o no
Funcion moverPieza(tablero, simboloJugador, posCadena, anchoCasilla, posActual, pasos, velocidad, casillas, altoCasilla, numJugador)
	Definir cadenaInicial, cadenaFinal Como Cadena;
	
	Dimension cadenaInicial[anchoCasilla], cadenaFinal[anchoCasilla];
	i <- posActual;
	
	cambiarEstadoCasilla(tablero, altoCasilla, anchoCasilla, posActual, 0);
	Si (posActual+pasos) > 31 Entonces
		cambiarEstadoCasilla(tablero, altoCasilla, anchoCasilla, (posActual+pasos)-32, 1);
	SiNo
		cambiarEstadoCasilla(tablero, altoCasilla, anchoCasilla, posActual+pasos, 1);
	FinSi
	
	dibujarTablero(tablero, casillas/4, casillas, altoCasilla);
	Esperar velocidad Milisegundos;
	
	Mientras i <= (posActual+pasos)-1 Hacer
		siguientePos <- i+1;
		Si i = 31 Entonces
			siguientePos <- 0;
		FinSi
		
		copiarCadena(tablero, cadenaInicial, i, 1, anchoCasilla);
		copiarCadena(tablero, cadenaFinal, siguientePos, 1, anchoCasilla);
		
		cadenaInicial[posCadena] <- " ";
		cadenaInicial[posCadena+1] <- " ";
		
		cadenaFinal[posCadena] <- simboloJugador;
		cadenaFinal[posCadena+1] <- ConvertirATexto(numJugador);
		
		tablero[i, 1] <- "";
		tablero[siguientePos, 1] <- "";
		
		modificarCadena(tablero, cadenaInicial, i, 1, anchoCasilla);
		modificarCadena(tablero, cadenaFinal, siguientePos, 1, anchoCasilla);
		
		i <- i+1;
		Si i = 32 Entonces
			pasos <- pasos - (i-posActual);
			posActual <- 0;
			i <- 0
		FinSi
		
		cambiarEstadoCasilla(tablero, altoCasilla, anchoCasilla, siguientePos, 1);
		
		dibujarTablero(tablero, casillas/4, casillas, altoCasilla);
		Esperar velocidad Milisegundos;
		Si(siguientePos <> (posActual+pasos)-32) Entonces
			cambiarEstadoCasilla(tablero, altoCasilla, anchoCasilla, siguientePos, 0);
		FinSi
	FinMientras
	
	cambiarEstadoCasilla(tablero, altoCasilla, anchoCasilla, posActual+pasos, 1);
	dibujarTablero(tablero, casillas/4, casillas, altoCasilla);
	
FinFuncion

// Subfuncion que decide que dibujar en la pantalla para el tablero con los dados centrales
Funcion contenido <- obtenerContenidoTabDados(tablero, grafDados, fil, col, lin, filas, dado1, dado2)
	Si fil = 0 Entonces
		contenido <- tablero[col, lin];	// fila superior
	SiNo
		Si fil = filas - 1 Entonces
			contenido <- tablero[24 - col, lin]; // fila inferior
		SiNo
			Si col = 0 Entonces
				contenido <- tablero[32 - fil, lin]; // lado izquierdo
			SiNo
				Si col = filas - 1 Entonces
					contenido <- tablero[8 + fil, lin]; // lado derecho
				SiNo
					Si fil = 4 Y col = 3 Y (lin > 0 Y lin < 6) Entonces
						contenido <- "  " + grafDados[dado1, lin-1] + "  "; //Primer dado
					SiNo
						Si fil = 4 Y col = 5 Y (lin > 0 Y lin < 6) Entonces
							contenido <- "  " + grafDados[dado2, lin-1] + "  "; // Segundo dado
						SiNo
							contenido <- "               "; // espacio vacío
						FinSi
					FinSi
				FinSi
			FinSi
		FinSi
	FinSi
FinFuncion

Funcion agregarEstacion(tablero, posJugador, cantEstaciones, anchoCasilla)
	Definir cadenaFila como Cadena;
	
	Dimension cadenaFila[anchoCasilla];
	
	copiarCadena(tablero, cadenaFila, posJugador, 4, anchoCasilla);
		
	Segun cantEstaciones Hacer
		0:
			cadenaFila[2] <- "/";
			cadenaFila[3] <- "\";
		1:
			cadenaFila[5] <- "/";
			cadenaFila[6] <- "\";
		2:
			cadenaFila[8] <- "/";
			cadenaFila[9] <- "\";
		3:
			cadenaFila[11] <- "/";
			cadenaFila[12] <- "\";
	FinSegun
	
	modificarCadena(tablero, cadenaFila, posJugador, 4, anchoCasilla);
FinFuncion

Funcion borrarEstacion(tablero, posJugador, cantEstaciones, anchoCasilla)
	Definir cadenaFila como Cadena;
	
	Dimension cadenaFila[anchoCasilla];
	
	copiarCadena(tablero, cadenaFila, posJugador, 4, anchoCasilla);
		
	Segun cantEstaciones Hacer
		1:
			cadenaFila[2] <- " ";
			cadenaFila[3] <- " ";
		2:
			cadenaFila[5] <- " ";
			cadenaFila[6] <- " ";
		3:
			cadenaFila[8] <- " ";
			cadenaFila[9] <- " ";
		4:
			cadenaFila[11] <- " ";
			cadenaFila[12] <- " ";
	FinSegun
	
	modificarCadena(tablero, cadenaFila, posJugador, 4, anchoCasilla);
FinFuncion

Funcion gestionarHotel(tablero, posJugador, anchoCasilla, esAgregar)
	Definir cadenaFila como Cadena;
	
	Dimension cadenaFila[anchoCasilla];
	
	copiarCadena(tablero, cadenaFila, posJugador, 4, anchoCasilla);
	
	para i <- 1 Hasta anchoCasilla-2 Hacer
		cadenaFila[i] <- " ";
	FinPara

	Si(esAgregar) Entonces
		cadenaFila[3] <- "-";
		cadenaFila[4] <- "+";
		cadenaFila[5] <- "-";
		cadenaFila[6] <- "[";
		cadenaFila[7] <- "H";
		cadenaFila[8] <- "]";
		cadenaFila[9] <- "-";
		cadenaFila[10]<- "+";
		cadenaFila[11]<- "-";
	SiNo
		cadenaFila[2] <- "/";
		cadenaFila[3] <- "\";
		cadenaFila[5] <- "/";
		cadenaFila[6] <- "\";
		cadenaFila[8] <- "/";
		cadenaFila[9] <- "\";
		cadenaFila[11] <- "/";
		cadenaFila[12] <- "\";
	FinSi
	
	modificarCadena(tablero, cadenaFila, posJugador, 4, anchoCasilla);
FinFuncion

funcion asignarCasilleroComprado(tablero, posJugador, anchoCasilla, numJugador, simboloJugador)
	Definir cadenaFila como Cadena;
	
	Dimension cadenaFila[anchoCasilla];
	
	copiarCadena(tablero, cadenaFila, posJugador, 5, anchoCasilla);
	
	cadenaFila[1] <- "-";
	cadenaFila[2] <- simboloJugador;
	cadenaFila[3] <- ConvertirATexto(numJugador+1);
	cadenaFila[4] <- "-";
	
	modificarCadena(tablero, cadenaFila, posJugador, 5, anchoCasilla);
	
FinFuncion

Funcion cambiarEstadoJugador(tablero, altoCasilla, anchoCasilla, numJugador, posJugadores, simboloJugador, posEnCadena, estaPreso)
	Definir cadenaFinal, cadenaActual Como Caracter;
	Definir posActual, posFinal, numCadenaActual, numCadenaFinal Como Entero;
	
	Dimension cadenaFinal[anchoCasilla], cadenaActual[anchoCasilla];
	
	posActual <- posJugadores[numJugador];
	posFinal <- 8;
	
	Si(!estaPreso[numJugador]) Entonces
		numCadenaActual <- 1;
		numCadenaFinal <- 5;
		estaPreso[numJugador] <- Verdadero;
	SiNo
		numCadenaActual <- 5;
		numCadenaFinal <- 1;
		estaPreso[numJugador] <- Falso;
	FinSi
	
	copiarCadena(tablero, cadenaActual, posActual, numCadenaActual, anchoCasilla);
	copiarCadena(tablero, cadenaFinal, posFinal, numCadenaFinal, anchoCasilla);
	
	cadenaActual[posEnCadena] <- " ";
	cadenaActual[posEnCadena+1] <- " ";
	
	cadenaFinal[posEnCadena] <- simboloJugador;
	cadenaFinal[posEnCadena+1] <- ConvertirATexto(numJugador+1);
	
	modificarCadena(tablero, cadenaActual, posActual, numCadenaActual, anchoCasilla);
	modificarCadena(tablero, cadenaFinal, posFinal, numCadenaFinal, anchoCasilla);
	
	cambiarEstadoCasilla(tablero, altoCasilla, anchoCasilla, posJugadores[numJugador], 0);
	
	posJugadores[numJugador] <- 8;
FinFuncion

//####################################################################################################Parte Funcional######################################################################################

Funcion inicializacionCasillas(casillas)
	//asignacion del alquiler de cada propieda
	casillas[1,5]<-10
	casillas[3,5]<-20
	casillas[4,5]<-125
	casillas[5,5]<-30
	casillas[6,5]<-30
	casillas[7,5]<-40
	casillas[9,5]<-50
	casillas[11,5]<-60
	casillas[12,5]<-125
	casillas[13,5]<-70
	casillas[14,5]<-70
	casillas[15,5]<-80
	casillas[17,5]<-90
	casillas[19,5]<-100
	casillas[20,5]<-125
	casillas[21,5]<-110
	casillas[22,5]<-110
	casillas[23,5]<-120
	casillas[25,5]<-130
	casillas[27,5]<-140
	casillas[28,5]<-125
	casillas[29,5]<-175
	casillas[30,5]<-225
	casillas[31,5]<-250
	
	//asignacion de precio de cada propiedad
	casillas[1,2]<-60
	casillas[3,2]<-60
	casillas[4,2]<-200
	casillas[5,2]<-100
	casillas[6,2]<-100
	casillas[7,2]<-120
	casillas[9,2]<-140
	casillas[11,2]<-160
	casillas[12,2]<-200
	casillas[13,2]<-180
	casillas[14,2]<-180
	casillas[15,2]<-200
	casillas[17,2]<-220
	casillas[19,2]<-220
	casillas[20,2]<-200
	casillas[21,2]<-260
	casillas[22,2]<-260
	casillas[23,2]<-280
	casillas[25,2]<-300
	casillas[27,2]<-320
	casillas[28,2]<-200
	casillas[29,2]<-350
	casillas[30,2]<-350
	casillas[31,2]<-400
	
	//asignacion de barrios
	//barrios:1,2,3,4,5,6,7,8
	//transporte:9
	casillas[1,4]<-1
	casillas[3,4]<-1
	casillas[4,4]<-9
	casillas[5,4]<-2
	casillas[6,4]<-2
	casillas[7,4]<-2
	casillas[9,4]<-3
	casillas[11,4]<-3
	casillas[12,4]<-9
	casillas[13,4]<-4
	casillas[14,4]<-4
	casillas[15,4]<-4
	casillas[17,4]<-5
	casillas[19,4]<-5
	casillas[20,4]<-9
	casillas[21,4]<-6
	casillas[22,4]<-6
	casillas[23,4]<-6
	casillas[25,4]<-7
	casillas[27,4]<-7
	casillas[28,4]<-9
	casillas[29,4]<-8
	casillas[30,4]<-8
	casillas[31,4]<-8
	
	

	
	para i<-0 hasta 31 con paso 1 Hacer
		casillas[i,1]<-0
		//Aprovecho el ciclo para asignar la columna de dueños en 0
		
		casillas[i,3]<-0
		//Se asigna 0 a la columna de edificaciones
		
		casillas[i,6]<-0
		//Se asigna 0 a la columna de hipoteca
		
		//tipo 1, no tiene funcion interactiva.
		//tipo 2, azar.
		//tipo3, comprable/interaccion.
		Si i=0 o i=8 o i=16 o i=24 Entonces
			tipo<-1
			//la columna dueño se va usar para definir
			//salida:200
			//visita carcel:800
			//estacionamiento:160
			//carcel:240
			Segun i
				0:
					casillas[i,1]<-200
				8:
					casillas[i,1]<-800
				16:
					casillas[i,1]<-160
				24:
					casillas[i,1]<-240
			FinSegun
		SiNo Si i=2 o i=10 o i=18 o i=26 entonces
				tipo<-2
				//la columna dueño se va usar para definir
				//suerte=77
				//banca comunal=88
				Si i=2 o i=18 Entonces
					casillas[i,1]<-77
				SiNo
					casillas[i,1]<-88
				FinSi
			SiNo
				tipo<-3
			FinSi
		FinSi
		casillas[i,0]<-tipo
	FinPara
	
	//casillas[1,1]<-1
	//casillas[3,1]<-1
	//casillas[30,1]<-1
	//casillas[5,1]<-2
	//casillas[6,1]<-2
	
	//casillas[1,3]<-1
	//casillas[3,3]<-1
	
	//ESTA FUNCION SE USA PARA INICIALIZAR LA MAYORIA DE VECTORES Y MATRICES
	//ASIGNANDO TIPOS Y VALORES ESPECIFICOS
FinFuncion


Funcion num<-protVar(tipo)
	Definir ingreso, letra Como cadena
	Definir long, aux, i Como Entero
	Definir validacion Como Logico
	long<-0
	validacion<-Falso
	leer ingreso
	segun tipo Hacer
		1:
			Segun ingreso Hacer
				'0':
					num<-0
				'1':
					num<-1
				'2':
					num<-2
				'3':
					num<-3
				'4':
					num<-4
				'5':
					num<-5
				'6':
					num<-6
				'7':
					num<-7
				'8':
					num<-8
				'9':
					num<-9
				'10':
					num<-10
				'11':
					num<-11
				'12':
					num<-12
				'13':
					num<-13
				'14':
					num<-14
				'15':
					num<-15
				'16':
					num<-16
				'17':
					num<-17
				'18':
					num<-19
				'20':
					num<-20
				'21':
					num<-21
				'22':
					num<-22
				'23':
					num<-23
				'24':
					num<-24
				'25':
					num<-25
				'26':
					num<-26
				'27':
					num<-27
				'28':
					num<-28
				'29':
					num<-29
				'30':
					num<-30
				'31':
					num<-31
				De Otro Modo:
					num<--1
			FinSegun
			
		2:
			long<-Longitud(ingreso)
			i<-0
			aux<-0
			Repetir
				letra<-Subcadena(ingreso,i,i)
				Segun letra Hacer
					'0':
						validacion<-Verdadero
						aux<-0
					'1':
						validacion<-Verdadero
						aux<-1
					'2':
						validacion<-Verdadero
						aux<-2
					'3':
						validacion<-Verdadero
						aux<-3
					'4':
						validacion<-Verdadero
						aux<-4
					'5':
						validacion<-Verdadero
						aux<-5
					'6':
						validacion<-Verdadero
						aux<-6
					'7':
						validacion<-Verdadero
						aux<-7
					'8':
						validacion<-Verdadero
						aux<-8
					'9':
						validacion<-Verdadero
						aux<-9
					De Otro Modo:
						validacion<-Falso
				FinSegun
				si validacion=Verdadero  Entonces
					num<-num+aux*10^(long-i-1)
					i<-i+1
				SiNo
					num<--1
					i<-long
				FinSi
				
			hasta que i=long
	FinSegun
	
FinFuncion


Funcion nomb<-nombres(casilla,tipo)
	Dimension nombrePropiedades[32]
	Dimension nombreBarrio[9]
	nombrePropiedades[0]<-"SALIDA"
	nombrePropiedades[1]<-"Wilde"
	nombrePropiedades[2]<-"QUINI"
	nombrePropiedades[3]<-"Dock Sud"
	nombrePropiedades[4]<-"Ferrocarril San Martín"
	nombrePropiedades[5]<-"Gutiérrez"
	nombrePropiedades[6]<-"Hudson"
	nombrePropiedades[7]<-"Ranelagh"
	nombrePropiedades[8]<-"Visita carcel"
	nombrePropiedades[9]<-"Ezpeleta"
	nombrePropiedades[10]<-"AFIP"
	nombrePropiedades[11]<-"San Francisco Solano"
	nombrePropiedades[12]<-"Ferrocarril Roca"
	nombrePropiedades[13]<-"Adrogué"
	nombrePropiedades[14]<-"Burzaco"
	nombrePropiedades[15]<-"Glew"
	nombrePropiedades[16]<-"Estacionamiento 24h"
	nombrePropiedades[17]<-"Villa Fiorito"
	nombrePropiedades[18]<-"QUINI 6"
	nombrePropiedades[19]<-"Temperley"
	nombrePropiedades[20]<-"Ferrocarril Sarmiento"
	nombrePropiedades[21]<-"La Reja"
	nombrePropiedades[22]<-"Trujui"
	nombrePropiedades[23]<-"Francisco Álvarez"
	nombrePropiedades[24]<-"Penal de Devoto"
	nombrePropiedades[25]<-"Caseros"
	nombrePropiedades[26]<-"AFIP"
	nombrePropiedades[27]<-"Ciudadela"
	nombrePropiedades[28]<-"Ferrocarril Belgrano Norte"
	nombrePropiedades[29]<-"Palermo"
	nombrePropiedades[30]<-"Recoleta"
	nombrePropiedades[31]<-"Balvanera"
	
	nombreBarrio[0]<-"Avellaneda"
	nombreBarrio[1]<-"Berazategui"
	nombreBarrio[2]<-"Quilmes"
	nombreBarrio[3]<-"Almirante Brown"
	nombreBarrio[4]<-"Lomas de Zamora"
	nombreBarrio[5]<-"Moreno"
	nombreBarrio[6]<-"Tres de Febrero"
	nombreBarrio[7]<-"CABA"
	nombreBarrio[8]<-"Ferrocarriles Argentinos"
	
	Si tipo=1 Entonces
		nomb<-nombrePropiedades[casilla]
	SiNo Si tipo=2 Entonces
			casilla <- casilla-1;
			nomb<-nombreBarrio[casilla]
		FinSi
	FinSi
	
	
FinFuncion


Funcion cant<-cantidadJugadores
	Definir cant, i Como Entero
	cant<-0
	i<-0
	Repetir
		Borrar Pantalla
		Escribir "Ingrese la cantidad de jugadores (min. 2|max. 4)"
		cant<-protVar(1)
		Si cant<2 o cant>4 Entonces
			Escribir"Cantidad invalidad verifiquela..."
			Esperar 1 Segundos
		SiNo
			i<-1
			Escribir "Perfecto, que comience el juego"
			Esperar 1 Segundos
			Borrar Pantalla
		FinSi
	Hasta Que i=1
FinFuncion

Funcion Bienvenida
	Definir i Como Entero
	Escribir "--------------------------------"
	Escribir "Bienvenido a Uteniana City"
	Escribir ""
	Escribir ""
	Escribir ""
	Escribir ""
	Escribir "Presione cualquier tecla para continuar"
	Escribir "--------------------------------"
	Esperar Tecla
	Borrar Pantalla
FinFuncion

Funcion casillaNueva<-tiradaDados(jugadores, casillas, turno, repTurno Por Referencia, tablero, grafDados, filas, cantCasillas, altoCasilla, simboloJugador, posCadena, anchoCasilla, velocidad)
	Definir tirada, dados, dado1, dado2 Como Entero
	dados<-0
	dado1<-0
	dado2<-0
	casillaNueva<-0
	repTurno<-Falso
	Para i <- 0 Hasta Aleatorio(3,6) Hacer
		dado1 <- Azar(6)+1;
		dado2 <- Azar(6)+1;
		
		Borrar Pantalla
		
		Para fil <- 0 Hasta filas-1 Hacer
			Para lin <- 0 Hasta altoCasilla-1 Hacer
				cadenaLinea <- "";
				Para col <- 0 Hasta filas-1 Hacer
					cadenaLinea <- cadenaLinea + obtenerContenidoTabDados(tablero, grafDados, fil, col, lin, filas, dado1-1, dado2-1);
				FinPara
				
				Escribir cadenaLinea;
			FinPara
		FinPara
		
		Esperar 200 Milisegundos;
	FinPara
	dados<-dado1+dado2
	Escribir "Presione una tecla para continuar..."
	Esperar Tecla
	
	moverPieza(tablero, simboloJugador, posCadena, anchoCasilla, jugadores[turno,1], dados, velocidad, cantCasillas, altoCasilla, turno);
	
	Si dados+jugadores[turno,1]=24 y jugadores[Turno,2]=0 Entonces
		casillaNueva<-dados+jugadores[turno,1]
		Escribir "El jugador ",turno," saco un: ",dado1," y ",dado2
		Escribir "Y se movio a la casilla: ", nombres(casillaNueva,1),"(",casillaNueva,")"
		Escribir "Toque cualquier tecla para continuar"
		Esperar Tecla
		carcel(jugadores, casillas, turno)
	SiNo
		Si dados+jugadores[turno,1]>32 Entonces
			//CONDICIONAL:VERIFICA SI SE DIO UNA VUELTA ENTERA
			casillaNueva<-dados+jugadores[turno,1]-32
			Escribir "El jugador ",turno," saco un: ",dado1," y ",dado2
			Escribir "Paso por la SALIDA, gano 200$"
			Escribir "Y se movio a la casilla: ", nombres(casillaNueva,1),"(",casillaNueva,")"
			jugadores[turno,0]<-jugadores[turno,0]+200
		SiNo
			//CONDICIONAL: INFORMA MOVIMIENTO
			casillaNueva<-dados+jugadores[turno,1]
			Escribir "El jugador ",turno," saco un: ",dado1," y ",dado2
			Escribir "Y se movio a la casilla: ", nombres(casillaNueva,1),"(",casillaNueva,")"
			Escribir "Toque cualquier tecla para continuar"
			Esperar Tecla
		FinSi
		
		Si dado1=dado2 Entonces
			//CONDICIONAL:INDICA SI LOS DADOS SON IGUALES
			Escribir "Como saco los dos lados iguales, tiene otro turno!!"
			Escribir  "Al final de este turno, tiene otro turno!!"
			repTurno<-Verdadero
			Esperar Tecla
			dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
		FinSi
		
		cobrarAlquiler(casillaNueva,casillas,turno,jugadores)
		
	FinSi
	
	
	
	//FUNCION UTILIZADA PARA HACER LA TIRADA DE DADOS Y ASIGNAR LA MISMA AL JUGAODR,
	//TAMBIEN VERIFICA SI LOS DADOS SON IGUALES Y SE TIENE QUE REPETIR EL TURNO
FinFuncion

Funcion cobrarAlquiler(casillaNueva,casillas,turno, jugadores)
	Definir alquilerCas Como Entero
	Si casillas[casillaNueva,0]=3 Entonces
		alquilerCas<-casillas[casillaNueva,5]+(casillas[casillaNueva,5]*10*casillas[casillaNueva,3])
		Si casillas[casillaNueva,1]<>turno y casillas[casillaNueva,1]>0 y casillas[casillaNueva,6]=0 Entonces
			Escribir "Como esta propiedad le pertenece al jugador: ",casillas[casillaNueva,1]
			Escribir "Se te abonaran: ",alquilerCas
			Si casillas[casillaNueva,3]<5 Entonces
				Escribir "Debido a que en la propiedad hay edificados: ",casillas[casillaNueva,3]," edificios"
			SiNo
				Escribir "Debido a que la casilla tiene edificado 1 Hotel"
			FinSi
			jugadores[turno,0]<-jugadores[turno,0]-alquilerCas
			Escribir ""
			Escribir "Presiona una tecla para continuar"
			Esperar Tecla
		Sino Si casillas[casillaNueva,6]=1 y casillas[casillaNueva,1]<>turno Entonces
				Escribir "Esta casillas se encuentra hipotecada por el juegador: ",casillas[casillaNueva,1]
				Escribir "No pagas el alquiler"
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
			sino si casillas[casillaNueva,1]=0 entonces
					Escribir "Esta casilla no tiene dueño puedes comprarla"
					Escribir "Para empezar a cobrar su alquiler"
					Escribir ""
					Escribir "Presiona una tecla para continuar"
					Esperar Tecla
					
				SiNo
					Escribir "Esta casilla te pertenece"
					Escribir "No pagas alquiler"
					si casillas[casillaNueva,6]=1 Entonces
						Escribir "Ademas se encuentra Hipotecada"
						Escribir "Por lo tanto ningun jugador que pase por esta propiedad"
						Escribir "pagara alquiler."
					FinSi
					Escribir ""
					Escribir "Presiona una tecla para continuar"
					Esperar Tecla
				FinSi
			FinSi
		FinSi
	FinSi
FinFuncion	
	
Funcion opcionesJuego(jugadores, turno, casillas, tablero, filas, cantCasillas, altoCasilla, anchoCasilla, simbolosJugadores)
	Definir realizada, i Como Entero
	Definir op Como Caracter
	Repetir
		verificarBancaRota(jugadores, turno)
		negociador(casillas,jugadores,turno,0,jugadores[turno,7],tablero, filas, cantCasillas, altoCasilla)
		dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
		Escribir "Casilla Actual: ",nombres(jugadores[turno,1],1),"(",jugadores[turno,1],")"
		Escribir "Billetera: $", jugadores[turno,0]
		Escribir "Tus propiedades:"
		Para i<-0 hasta 31 con paso 1 Hacer
			Si casillas[i,1]=turno Entonces
				nombreP<-nombres(i,1)
				Escribir "-",nombres(i,1),"(",i,")"
				si casillas[i,6]=1 Entonces
					Escribir"   Hipotecada"
				FinSi
			FinSi
		FinPara
		Escribir "(P) para ver las opciones de juego"
		Escribir "(S) para pasar su turno"
		Leer op
		op<-Mayusculas(op)
		Segun op
			'P':
				acciones(jugadores,casillas, turno, tablero, filas, cantCasillas, altoCasilla, anchoCasilla, simbolosJugadores)
			'S':
				jugadores[turno,9]<-0
				i<-1
				verificarBancaRota(jugadores, turno)
			
		De Otro Modo:
			Escribir "Ingreso invalido, verifiquelo"
			Esperar 1 Segundos
		FinSegun
		
		
	Hasta Que i=1
	
	
	//MUESTRA EL MENU DONDE EL JUGADOR VE SUS ESTADISTICAS
	//DONDE TAMBIEN PUEDE ELEGIR SU JUGADA
FinFuncion

Funcion verificarBancaRota(jugadores, turno)
	si jugadores[turno,0]<0 Entonces
		Escribir "-----ALERTA-----"
		Escribir ""
		Escribir "Tus fondos estan en negativo"
		Escribir "Tu billetera:",jugadores[turno,0]
		Escribir "Tienes este unico turno para conseguir el dinero para saldar tu deuda"
		Escribir "----------------"
		Escribir "Si para el final del turno no obtuviste el dinero suficiente"
		Escribir "se te declarara en bancarota y seras eliminado"
		Escribir ""
		Escribir "Presione una tecla para continuar"
		Esperar Tecla
		jugadores[turno,3]<-1
	SiNo Si jugadores[turno,3]=1 y jugadores[turno,0]<=0
			Escribir "----- FELICITACIONES-----"
			Escribir ""
			Escribir "Tus deudas estan saldadas"
			Escribir "Aunque el Veraz estara muy atento a tus proximos movimientos"
			Escribir ""
			Escribir "-------------------------"
			jugadores[turno,3]<-0
			Escribir "Presione una tecla para continuar"
			Esperar Tecla
		FinSi
	FinSi
FinFuncion

Funcion acciones(jugadores,casillas, turno, tablero, filas, cantCasillas, altoCasilla, anchoCasilla, simbolosJugadores)
	Definir casillaActual, i, op2 Como Entero
	Definir res Como Caracter
	Definir op Como Caracter
	res<-""
	i<-0
	//realizada se usa para informar a la funcion opcionesJuego
	//que se realizo la compra/oferta/azar
	//0 para indicar que no se realizo ninguna compra o ofera
	//1 para indicar que se realizo compra o oferta
	casillaActual<-jugadores[turno,1]
	
	Si casillas[casillaActual,0]=3 Entonces
		//CONDICIONAL: VERIFICA SI SE PUEDE COMPRAR PROPIEDAD
		
		Si casillas[casillaActual,1]>0 y casillas[casillaActual,1]<>turno y jugadores[casillas[i,1],7]=0 entonces
			si casillas[casillaActual,3]>0 Entonces
				Escribir "Esta propiedad le pertenece al jugador ",casillas[casillaActual,1]
				Escribir "En este caso no puedes ofertar por este edificio ya que hay edificaciones en el"
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
			SiNo
				Repetir
					dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
					Escribir "Esta propiedad le pertenece al jugador ",casillas[casillaActual,1]
					Escribir "Te gustaria hacerle una oferta?(Y/N)"
					Leer res
					res<-Mayusculas(res)
					Segun res Hacer
						'Y':
							negociador(casillas,jugadores,turno,casillaActual,5,tablero, filas, cantCasillas, altoCasilla)
							i<-2
						'N':
							Escribir "De acuerdo volviendo al menu anterior"
							Esperar 1 Segundos
							i<-2
						De Otro Modo:
							Escribir "Ingreso invalido verifiquelo"
							Esperar 1 Segundos
					FinSegun
				Hasta Que i=2
			FinSi
			
			
			
		Sino Si casillas[casillaActual,1]=0 entonces
				dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
				Escribir "Esta propiedad esta a la venta por ",casillas[casillaActual,2]
				Repetir
					Escribir "Quieres comprarla?"
					Escribir "Y/N"
					Leer op
					op<-Mayusculas(op)
					Si op="Y" Entonces
						Si casillas[casillaActual,2]>jugadores[turno,0] Entonces
							Escribir "No tienes la cantidad suficiente de dinero"
							Escribir "para comprar esta propiedad."
							Escribir ""
							Escribir "Puedes vender o tomar una hipoteca"
							Escribir "para conseguir dinero de inmediato."
							Escribir ""
							Escribir "Presiona una tecla para finalizar la transaccion"
							Esperar Tecla
							i<-2
						SiNo
							jugadores[turno,0]<-jugadores[turno,0]-casillas[casillaActual,2]
							casillas[casillaActual,1]<-turno
							
							asignarCasilleroComprado(tablero, jugadores[turno, 1], anchoCasilla, turno-1, simbolosJugadores[turno-1])
							dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
							Escribir "Se descontaron ",casillas[casillaActual,2],"$ de tu billetera"
							Escribir "Felicitaciones la propiedad ahora es tuya!"
							Escribir ""
							Escribir "Presiona una tecla para finalizar la transaccion"
							Esperar Tecla
							i<-2
						FinSi
					SiNo Si op="N" Entonces
							Escribir "De acuerdo, volviendo al menu..."
							Esperar 1 Segundos
							i<-2
						SiNo
							Borrar Pantalla
							Escribir "Caracter invalido, verifiquelo..."
							Escribir ""
						FinSi
					FinSi
				Hasta Que i=2
			SiNo Si jugadores[casillas[casillaActual,1],7]<>0 y casillas[casillaActual,1]<>turno Entonces
					
					Escribir "Esta propiedad le pertenece al jugador ",casillas[casillaActual,1]
					Escribir "En este caso no puedes ofertar por que esta en otra negociacion"
					Escribir ""
					Escribir "Presiona una tecla para continuar"
					Esperar Tecla
				FinSi	
				
			FinSi
		FinSi
		
		
	SiNo Si casillas[casillaActual,0]=2 Entonces
			//CONDICIONAL: INFORMAR CASILLA DE AZAR
			Definir casAnterior Como Entero
			casAnterior<-casillaActual
			Segun casillas[casillaActual,1]
				77:
					Si jugadores[turno,9]=0 Entonces
						dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
						Escribir "Llegaste al QUINI 6"
						Escribir ""
						Escribir "Toca cualquier tecla para elegir una tarjeta al azar"
						Esperar Tecla
						azarQuiniAfip(77,jugadores,turno,casillas)
						casillaActual<-jugadores[turno,1]
						jugadores[turno,9]<-1
					sino
						Escribir "Ya has levantado tu tarjeta en el QUINI"
						Escribir "La ludopatia es algo tratable"
						Escribir ""
						Escribir "Presiona una tecla para continuar"
						Esperar Tecla
					FinSi	
					
				88:
					si jugadores[turno,9]=0 Entonces
						dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
						Escribir "Estas en la AFIP"
						Escribir ""
						Escribir "Toca cualquier tecla para elegir una tarjeta al azar"
						Esperar Tecla
						azarQuiniAfip(88,jugadores,turno,casillas)
						jugadores[turno,9]<-1
					sino
						Escribir "Ya has levantado tu tarjeta en la AFIP"
						Escribir "No es recomendable pasar mucho tiempo ahi adentro"
						Escribir ""
						Escribir "Presiona una tecla para continuar"
						Esperar Tecla
					FinSi
					
			FinSegun
			Si casAnterior<>casillaActual Entonces
				cobrarAlquiler(casillaActual,casillas,turno,jugadores)
			FinSi
		SiNo Si casillas[casillaActual,0]=1 Entonces
				//CONDICIONAL: CASILLAS SIN INTERACCION
				Segun casillas[casillaActual,1]
					200:
						dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
						Escribir "Llegaste a la casilla de salida!!"
						Escribir "Se te han depositado 200$!"
						Esperar 3 Segundos
					800:
						dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
						Escribir "Estas de visita en la carcel"
						Escribir "Ten cuidado con tus pertenencias, no nos hacemos cargo por faltantes!"
						Esperar 3 Segundos
					160:
						dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
						Escribir "Estas en el estacionamiento"
						Escribir "Relajate y olvidate del mundo de la finanzas"
						Esperar 3 Segundos
				FinSegun
			FinSi
		FinSi
	FinSi
	
	Repetir
		i<-0
		dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
		Si casillas[casillaActual,1]=turno Entonces
			Escribir "Ya adquiriste esta propiedad."
			Escribir ""
		FinSi
		Escribir "Selecciona una opcion"
		Escribir "1.Edificiar"
		Escribir "2.Vender"
		Escribir "3.Hipotecas"
		Escribir "4.Volver al menu principal"
		op2<-protVar(1)
		Segun op2 Hacer
			1:
				Escribir Sin Saltar "Ingresa el numero de casilla en el que quieres edificar:"
				op2 <- protVar(1)
				si casillas[op2,1]<5 Entonces
					verificarBarrios(jugadores, casillas, turno, op2, tablero, filas, cantCasillas, altoCasilla, anchoCasilla)
				SiNo
					Escribir "Ingreso invalido verifiquelo"
					Esperar 1 Segundos
				FinSi
				
				op2<-0
			2:
				Si casillas[casillaActual,3]=0 y casillas[casillaActual,1]=turno Entonces
					Repetir
						dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
						Escribir "Puedes vender esta propiedad por ",casillas[casillaActual,2],"$"
						Escribir ""
						Escribir "Deseas venderla?(Y/N)"
						Leer res
						res<-Mayusculas(res)
						Segun res Hacer
							'Y':
								Escribir "Venta realizada con exito"
								Escribir "Se depositaron ",casillas[casillaActual,2],"$ en tu billetera"
								Escribir ""
								Escribir "Presiona una tecla para continuar"
								jugadores[turno,0]<-jugadores[turno,0]+casillas[casillaActual,2]
								casillas[casillaActual,1]<-0
								Esperar Tecla
								i<-2
							'N':
								Escribir "De acuerdo volviendo al menu anterior"
								Esperar 1 Segundos
								i<-2
							De Otro Modo:
								Escribir "Ingreso invalido verifiquelo"
								Esperar 1 Segundos
						FinSegun
					Hasta Que i=2
				SiNo Si casillas[casillaActual,1]<>turno Entonces
						Escribir "No disponible, esta casilla no te pertenece"
						Esperar 1 segundos
					SiNo Si casillas[casillaActual,3]<>0
							Escribir "No disponible, esta casilla esta edificada"
							Escribir "Demuele los EDIFICIOS/HOTELES para poder vender"
							Esperar 1 segundos
						FinSi
					FinSi
				FinSi
			3:
				hipotecar(turno,jugadores,casillas)
				i<-1
			4:
				Escribir "De acuerdo volviendo al menu"
				Escribir ""
				Esperar 1 Segundos
				i<-1
			De Otro Modo:
				Escribir "Ingreso invalido verifiquelo"
				Esperar 1 Segundos
		FinSegun
	Hasta Que i=1
	
	//ESTA FUNCION SE ENCARGA DE VERIFICAR EL TIPO DE CASILLA
	//INDICAR QUE SE PUEDE HACER EN LA MISMA
	//EN EL CASO DE QUERER COMPRAR UNA PROPIEDAD LO REALIZA 
FinFuncion

Funcion hipotecar(turno,jugadores,casillas)
	Definir op, i, cont, val Como Entero
	Definir res Como Caracter
	Dimension casHipoteca[31]
	Repetir
		Borrar Pantalla
		cont<-0
		op<-0
		i<-0
		val<-0
		Escribir "-----BIENVENIDO A UTNBC-----"
		Escribir "--El Banco de los Utenianos---"
		Escribir ""
		Escribir "Selecciona una opcion:"
		Escribir "1.Hipotecar propiedades"
		Escribir "2.Pagar Hipoteca"
		Escribir "3.Salir"
		op<-protVar(1)
		Segun op
			1:
				Para i<-0 hasta 31 con paso 1 Hacer
					si casillas[i,1]=turno y casillas[i,6]=0 Entonces
						Escribir "-",nombres(casillas[i,1],1),"(",i,"), valor de hipoteca: $",casillas[i,2]/2
						casHipoteca[cont]<-i
						cont<-cont+1
					FinSi
				FinPara
				Escribir "Todas las hipotecas tiene un valor de si mismas mas un 10% de interes"
				Escribir ""
				Escribir "Ingresa el numero de casilla de la propiedad que quieres hipotecar"
				op<-protVar(1)
				Repetir
					
					Si op=casHipoteca[i] Entonces
						val<-casillas[op,2]/2
						Escribir "Se hipotecara la casilla ",nombres(op,1),"(",op,")"
						Escribir "Por un valor de: $",val
						Escribir ""
						Escribir "Todas las hipotecas tiene un valor de si mismas mas un 10% de interes"
						Escribir "Deseas continuar?(Y/N)"
						Leer res
						res<-Mayusculas(res)
						Segun res Hacer
							'Y':
								Escribir ""
								Escribir "Perfecto la Hipoteca fue realizada"
								Escribir "Y ya se te han debitado los $",val," en tu billetera"
								Escribir ""
								Escribir "Presiona una tecla para continuar"
								Esperar Tecla
								i<-31
								jugadores[turno,0]<-jugadores[turno,0]+val
								casillas[op,6]<-1
							'N':
								Escribir "De acuerdo volviendo al menu anterior"
								Esperar 1 segundos
								i<-31
							De Otro Modo:
								Escribir "Ingreso invalido verifiquelo"
								Esperar 1 Segundos
						FinSegun
					SiNo
						i<-i+1
					FinSi
				Hasta Que i=31
			2:
				Para i<-0 hasta 31 con paso 1 Hacer
					si casillas[i,1]=turno y casillas[i,6]=1 Entonces
						Escribir "-",nombres(casillas[i,1],1),"(",i,"), valor de hipoteca: $",casillas[i,2]/2," mas el 10%: $",casillas[i,2]/2*0.10
						casHipoteca[cont]<-i
						cont<-cont+1
					FinSi
				FinPara
				Escribir ""
				Escribir "Ingresa el numero de casilla de la propiedad por la que quieres pagar la hipoteca:"
				op<-protVar(1)
				Repetir
					
					Si op=casHipoteca[i] Entonces
						val<-casillas[op,2]/2
						Escribir "Pagaras la hipoteca de la casilla ",nombres(op,1),"(",op,")"
						Escribir "Por un valor de: $",val+val*0.10
						Escribir ""
						Escribir "Todas las hipotecas tiene un valor de si mismas mas un 10% de interes"
						Escribir "Deseas continuar?(Y/N)"
						Leer res
						res<-Mayusculas(res)
						Segun res Hacer
							'Y':
								Escribir ""
								Escribir "Perfecto la Hipoteca fue pagada correctamente"
								Escribir "Y ya se encuentra nuevamente a tu nombre generando ingresos"
								Escribir ""
								Escribir "Presiona una tecla para continuar"
								Esperar Tecla
								i<-31
								jugadores[turno,0]<-jugadores[turno,0]-(val+val*0.10)
								casillas[op,6]<-0
							'N':
								Escribir "De acuerdo volviendo al menu anterior"
								Esperar 1 segundos
								i<-31
							De Otro Modo:
								Escribir "Ingreso invalido verifiquelo"
								Esperar 1 Segundos
						FinSegun
					SiNo
						i<-i+1
					FinSi
				Hasta Que i=31
				
			3:
				Escribir "De acuerdo volviendo al menu anterior"
				Esperar 1 Segundos
				i<-1
		FinSegun
	Hasta Que i=1

	
FinFuncion

Funcion azarQuiniAfip(tipo,jugadores,turno,casillas)
	Definir tarjeta Como Entero
	si tipo=77 Entonces
		tarjeta<-azar(9)+1
		Segun tarjeta hacer
			1:
				Escribir "Te mueves hasta la propiedad Palermo(29)"
				Escribir "Si tiene dueño le deberas pagar el alquiler"
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,1]<-29
			2:
				Escribir "Te mueves hasta el Ferrocarril mas cercano(",casFerr,")"
				Escribir "Si tiene dueño le deberas pagar el alquiler"
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				Si jugadores[turno,1]=2 Entonces
					jugadores[turno,1]<-4
				SiNo
					jugadores[turno,1]<-20
				FinSi
			3:
				Escribir "Se deben realizar reparaciones en tus Edificios y Hoteles"
				Escribir "Por cada Edificio se te debitaran 25$"
				Escribir "Por cada Hotel se te debitaran 100$"
				para i<-0 hasta 31 con paso 1 Hacer
					Si casillas[i,1]=turno y casillas[i,3]>0 y casillas[i,3]<5 Entonces
						jugadores[turno,0]<-jugadores[turno,0]-25
					SiNo Si casillas[i,1]=turno y casillas[i,3]=5 Entonces
							jugadores[turno,0]<-jugadores[turno,0]-100
						FinSi
					FinSi
				FinPara
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
			4:
				Escribir "Te mueves hasta la propiedad Temperley(19)"
				Escribir "Si tiene dueño le deberas pagar el alquiler"
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,1]<-19
			5:
				Escribir "Ganaste el pozo chico de Fin de Año de 150$"
				Escribir "Felicitaciones!!"
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]+150
			6:
				Escribir "Mira el suelo!!"
				Escribir "Eso es un billete de 200$!!"
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]+200
			7:
				Escribir "Se te cobrara el impuesto a la Misera"
				Escribir "Se te descontaron 100$"
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla 
				jugadores[turno,0]<-jugadores[turno,0]-100
			8:
				Escribir "Ups! Esta casilla esta en obras"
				Escribir "Te tendras que desviar"
				Escribir "Retrocedes 3 casillas"
				Escribir ""
				si jugadores[turno,1]-3<0 Entonces
					jugadores[turno,1]<-31+(jugadores[turno,1]-3)
				SiNo
					jugadores[turno,1]<-jugadores[turno,1]-3
				FinSi
			9:
				Si jugadores[turno,8]=0 Entonces
					Escribir "Haz recibido un pase gratis para salir de la carcel"
					Escribir "Guardalo puede servir para mas adelante"
					Escribir ""
					Escribir "Presiona una tecla para continuar"
					Esperar Tecla 
					jugadores[turno,8]<-1
				Sino
					Escribir "Mira el suelo!!"
					Escribir "Eso es un billete de 50$!!"
					Escribir ""
					Escribir "Presiona una tecla para continuar"
					Esperar Tecla
					jugadores[turno,0]<-jugadores[turno,0]+50					
				FinSi
		FinSegun
	SiNo
		tarjeta<-azar(14)+1
		Segun tarjeta
			1:
				Escribir "Ganaste el segundo premio en un concurso de belleza. Cobrás $100."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]+100
			2:
				Escribir "El banco te devuelve impuestos mal cobrados. Cobrás $50."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]+50
			3:
				Escribir "Pagás la reparación de tu celular roto. Pagás $75."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]-75
			4:
				Escribir "Compraste comida para todos. Pagás $100."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]+100
			5:
				Escribir "Heredás una pequeña fortuna. Cobrás $200"
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]+200
			6:
				Escribir "Pagás la cuota del club social. Pagás $150."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]-150
			7:
				Escribir "Hiciste una venta de garaje exitosa. Cobrás $120."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]+120
			8:
				Escribir "Donás a una fundación benéfica. Pagás $50."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]-50
			9:
				Escribir "Te olvidaste de pagar la luz. Pagás $75."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]-75
			10:
				Escribir "Te encontrás dinero en la calle. Cobrás $25."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]+25
			11:
				Escribir "Te reembolsan tus vacaciones canceladas. Cobrás $100."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]+100
			12:
				Escribir "Recibís una multa por estacionar en doble fila. Pagás $50."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]-50
			13:
				Escribir "Cobrás intereses de una inversión. Cobrás $150."
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]+150
			14:
				Escribir "Vas al médico por un control. Pagás $50"
				Escribir ""
				Escribir "Presiona una tecla para continuar"
				Esperar Tecla
				jugadores[turno,0]<-jugadores[turno,0]-50
		FinSegun
	FinSi
FinFuncion

Funcion verificarBarrios(jugadores, casillas, turno, cas, tablero, filas, cantCasillas, altoCasilla, anchoCasilla)
	Definir cantPropiedades, i, barrioActual como entero
	i<-0
	cantPropiedades<-0
	definir verificacion Como Logico
	Definir op Como Caracter
	cantPropiedades<-0
	
	Dimension faltantes[3]
	
	Dimension barrios[9]
	//inicializacion del vectos
	//indicando la cantidad de casa
	barrios[0]<-2
	barrios[1]<-3
	barrios[2]<-2
	barrios[3]<-3
	barrios[4]<-2
	barrios[5]<-3
	barrios[6]<-2
	barrios[7]<-3
	barrios[8]<-4
	
	barrioActual<-casillas[cas,4]
	para i<-0 hasta 31 con paso 1 Hacer
		
		si casillas[i,1]=turno y barrioActual=casillas[i,4] Entonces
			cantPropiedades<-cantPropiedades+1
		FinSi
	FinPara
	
	//Escribir casillas[casillaActual,4]
	si cantPropiedades=barrios[barrioActual-1] Entonces
		comprarEdificio(jugadores, casillas, turno, cas, barrioActual, barrios, tablero, filas, cantCasillas, altoCasilla, anchoCasilla)
	SiNo
		Escribir "No puedes edificar en tus propiedades hasta que"
		Escribir "no compres o pagues la hipoteca de la/s siguiente/s propiedades del barrio ",nombres(barrioActual,2),"(",barrioActual,")",":"
		Escribir ""
		para i<-0 hasta 31 con paso 1 Hacer
			Si casillas[i,1]<>turno y barrioActual=casillas[i,4] y casillas[i,1]<=4 Entonces
				Escribir "BARRIO: " casillas[i,4]
				Escribir nombres(i,1),"(",i,")  del jugador ",casillas[i,1] 
			FinSi
			Si	casillas[i,6]=1 y casillas[i,1]=turno Entonces
				Escribir nombres(i,1),"(",i,")  ya te pertenece pero esta hipotecada" 
				
			FinSi
		FinPara
		Escribir ""
		Escribir "Presione cualquier tecla para continuar"
		Esperar Tecla
		Borrar Pantalla
	FinSi	
FinFuncion

Funcion comprarEdificio(jugadores, casillas, turno, casillaActual, barrioActual, barrios, tablero, filas, cantCasillas, altoCasilla, anchoCasilla)
	Definir validacionVenta Como Logico
	Definir precioEdificio, casillaSelec, op, cont, i, j, cantidadEdif, barrioCasillaEnemigo Como Entero
	Definir res Como Caracter
	Dimension casillasBarrio[4]
	casillaSelec<-casillaActual
	op<-0
	cantidadEdif<-32
	cantidadHoteles<-12
	validacionVenta<-Falso
	Repetir
		precioEdificio<-0
		cont<-0
		i<-0
		dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
		Escribir "-----Constructora MWK-----"
		Escribir "Esta por edificar en la casilla ",nombres(casillaSelec,1),"(",casillaSelec,")"
		Escribir "Actualmente tienes ",casillas[casillaSelec,3]," edificio/s en esta casilla"
		Escribir "-----Seleccione una opcion-----"
		Escribir "1.Seleccionar otra propiedad del barrio: ",nombres(barrioActual,2),"(",barrioActual,")"
		Escribir "2.Comprar edificio / hotel"
		Escribir "3.Vender edificio / hotel"
		Escribir "4.Negociar edifico de oponente"
		Escribir "5.Ver mis edificaciones en el barrio: ",nombres(barrioActual,2),"(",barrioActual,")"
		Escribir "6.Cambiar de barrio"
		Escribir "7.Salir"
		op<-protVar(1)
		Segun op Hacer
			1:
				para i<-0 hasta 3 con paso 1
					casillasBarrio[i]<-0
				FinPara
				Repetir
					dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
					Escribir "-----Seleccione una opcion-----"
					cont<-0
					para i<-0 hasta 31 con paso 1 Hacer
						si barrioActual=casillas[i,4] Entonces
							Escribir cont+1,".",nombres(i,1),"(",i,")"
							casillasBarrio[cont]<-i
							cont<-cont+1
						FinSi
					FinPara
					op<-protVar(1)
					i<-0
					Segun op Hacer
						1:
							casillaSelec<-casillasBarrio[0]
							i<-2
						2:
							casillaSelec<-casillasBarrio[1]
							i<-2
						3:
							Si casillasBarrio[2]<>0 Entonces
								casillaSelec<-casillasBarrio[2]
								i<-2
							SiNo
								Escribir "Ingreso invalido, verifiquelo..."
								Esperar 1 Segundos
							FinSi
						4:
							Si casillasBarrio[3]<>0 Entonces
								casillaSelec<-casillasBarrio[3]
								i<-2
							SiNo
								Escribir "Ingreso invalido, verifiquelo..."
								Esperar 1 Segundos
							FinSi
						De Otro Modo:
							Escribir "Ingreso invalido, verifiquelo..."
							Esperar 1 Segundos
							
					FinSegun
				Hasta Que i=2
				op<-0
			2:
				Si casillas[casillaSelec,3]+1<5 Entonces
					validacionVenta<-VerifventaOrdenada(barrioActual,casillaSelec,casillas,op)
					si	validacionVenta=Verdadero Entonces
						para i<-0 Hasta 31 con paso 1 Hacer
							si casillas[i,3]<5 Entonces
								cont<-cont+casillas[i,3]
							FinSi
						FinPara
						Si cont<cantidadEdif Entonces
							precioEdificios<-casillas[casillaSelec,2]/2
							Repetir
								dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
								Escribir "Actualmente hay disponible ", cantidadEdif-cont," edificios para construir"
								Escribir "Quieres edificar 1 edificio mas en la casilla ",nombres(casillaSelec,1),"(",casillaSelec,") por $",precioEdificios,"?(Y/N)"
								Escribir "Actualmente en esta casilla tienes: ",casillas[casillaSelec,3]," edificio/s"
								Leer res
								res<-Mayusculas(res)
								Segun res hacer
									'Y':
										i<-2
										agregarEstacion(tablero, casillaSelec, casillas[casillaSelec,3], anchoCasilla)
										dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
										Escribir "De acuerdo se facturaron $",precioEdificios
										jugadores[turno,0]<-jugadores[turno,0]-precioEdificios
										casillas[casillaSelec,3]<-casillas[casillaSelec,3]+1
										Escribir "Presione un tecla para volver al menu anterior"
										Esperar Tecla
									'N' :
										i<-2
										Escribir "De acuerdo, volviendo al menu..."
										Esperar 1 Segundos
									De Otro Modo:
										Escribir "Caracter invalido, verifiquelo..."
										Escribir ""
										Esperar 1 Segundos
								FinSegun
							Hasta Que i=2
						SiNo
							dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
							Escribir "-----SOLD OUT-----"
							Escribir ""
							Escribir "Actualmente no hay edificios disponibles para edificar"
							Escribir "Ya que estan todos edificados en otras propiedades"
							Escribir "Puedes comprarselo a tus oponentes"
							Escribir "O si tienes alguno en otra propiedad venderlo y edificarlo en esta"
							Escribir ""
							Escribir "-----M.W.K-----"
							Escribir "Presiona una tecla para volver al menu anterior"
							Esperar Tecla
						FinSi
						
					SiNo
						Escribir "No puede construir en esta propiedad todavia"
						Escribir "Recuerde que debe construir de manera ordenada"
						Esperar 2 Segundos
					FinSi
					op<-0
				SiNo Si casillas[casillaSelec,3]+1=5 Entonces
						validacionVenta<-VerifventaOrdenada(barrioActual,casillaSelec,casillas,op)
						Si	validacionVenta=Verdadero Entonces
							para i<-0 Hasta 31 con paso 1 Hacer
								si casillas[i,3]=5 Entonces
									cont<-cont+casillas[i,3]
								FinSi
							FinPara
							Si cont<cantidadHoteles Entonces
								precioEdificios<-casillas[casillaSelec,2]/2
								Repetir
									dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
									Escribir "Actualmente hay disponible ", cantidadEdif-cont," HOTELES para construir"
									Escribir "Quieres edificar 1 HOTEL en la casilla ",nombres(casillaSelec,1),"(",casillaSelec,") por $",precioEdificios," y los 4 edificios edificados?(Y/N)"
									Escribir "Actualmente en esta casilla tienes: ",casillas[casillaSelec,3]," edificio/s"
									Leer res
									res<-Mayusculas(res)
									Segun res hacer
									'Y':
										i<-2
										gestionarHotel(tablero, casillaSelec, anchoCasilla, Verdadero)
										dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
										Escribir "De acuerdo se facturaron $",precioEdificios
										jugadores(turno,0)<-jugadores(turno,0)-precioEdificios
										casillas[casillaSelec,3]<-casillas[casillaSelec,3]+1
										Escribir "Presione un tecla para volver al menu anterior"
										Esperar Tecla
									'N':
										i<-2
										Escribir "De acuerdo, volviendo al menu..."
										Esperar 1 Segundos
									De Otro Modo:
										Escribir "Caracter invalido, verifiquelo..."
										Escribir ""
										Esperar 1 Segundos
									FinSegun
								Hasta Que i=2
								
							SiNo
								Escribir "-----SOLD OUT-----"
								Escribir ""
								Escribir "Actualmente no hay HOTELES disponibles para edificar"
								Escribir "Ya que estan todos edificados en otras propiedades"
								Escribir "Puedes comprarselo a tus oponentes"
								Escribir "O si tienes alguno en otra propiedad venderlo y edificarlo en esta"
								Escribir ""
								Escribir "-----M.W.K-----"
								Escribir "Presiona una tecla para volver al menu anterior"
								Esperar Tecla
							FinSi
						SiNo
							Escribir "No puede edificar un hotel en esta propiedad todavia"
							Escribir "Recuerde que debe demoler de manera ordenada"
							Esperar 2 Segundos
						FinSi
						op<-0
					Sino Si casillas[casillaSelec,3]+1>5 Entonces
							Escribir "-----LO LAMENTAMOS-----"
							Escribir "No puedes seguir construyendo en esta propiedad"
							Escribir "Solo se puede tener 1 HOTEL por cada una"
							Escribir ""
							Escribir "Presiona una tecla para volver al menu anterior"
							Esperar Tecla
							
						FinSi
					FinSi
				FinSi
				
				
			3:
				Si casillas[casillaSelec,3]-1>=0 Entonces
					validacionVenta<-VerifventaOrdenada(barrioActual,casillaSelec,casillas,op)
					Si validacionVenta=Verdadero Entonces
						precioEdificios<-casillas[casillaSelec,2]/2
						Repetir
							dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
							Escribir "Quieres demoler 1 edificio de la casilla ",nombres(casillaSelec,1),"(",casillaSelec,"), se te reembolsaran $",precioEdificios,"?(Y/N)"
							Si casillas[casillaSelec,3]=5 Entonces
								Escribir "Actualmente en esta casilla tienes: 1 HOTEL"
							SiNo
								Escribir "Actualmente en esta casilla tienes: ",casillas[casillaSelec,3]," edificio/s"
							FinSi
							Leer res
							res<-Mayusculas(res)
							Segun res hacer 
							'Y':
								i<-2
								si(casillas[casillaSelec,3] = 5) Entonces
									gestionarHotel(tablero, casillaSelec, anchoCasilla, Falso)
								SiNo
									borrarEstacion(tablero, casillaSelec, casillas[casillaSelec,3], anchoCasilla)
								FinSi
								dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
								Escribir "De acuerdo se depositaron $",precioEdificios
								jugadores[turno,0]<-jugadores[turno,0]+precioEdificios
								casillas[casillaSelec,3]<-casillas[casillaSelec,3]-1
								Escribir "Presione un tecla para volver al menu anterior"
								Esperar Tecla
							'N':
								i<-2
								Escribir "De acuerdo, volviendo al menu..."
								Esperar 1 Segundos
							De otro modo:
								Escribir "Caracter invalido, verifiquelo..."
								Escribir ""
								Esperar 1 Segundos
								
							FinSegun
						Hasta Que i=2
						
					SiNo
						Escribir "No puede demoler en esta propiedad todavia"
						Escribir "Recuerde que debe demoler de manera ordenada"
						Esperar 2 Segundos
					FinSi
					
					
				SiNo Si casillas[casillaSelec,3]-1<0
						Escribir "Actualmente no tiene edificios para vender/demoler en esta propiedad"
						Escribir "Presione un tecla para volver al menu anterior"
						Esperar Tecla
					FinSi
				FinSi
			4:	
				negociador(casillas,jugadores,turno,0,1,tablero, filas, cantCasillas, altoCasilla)
				
			5:
				dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
				Escribir "-----LISTADO DE EDIFICACIONES-----"
				Escribir ""
				Escribir "Barrio: ",barrioActual
				Para j<-0 hasta 31 con paso 1 Hacer
					si casillas[j,4]=barrioActual y casillas[j,3]>0 Entonces
						si casillas[j,3]=5 Entonces
							Escribir "Casilla ",j," con 1 HOTEL"
						SiNo
							Escribir "Casilla ",j," con ",casillas[j,3]," EDIFICIOS"
						FinSi
					FinSi
					
				FinPara
				Escribir ""
				Escribir "Presione una tecla para volver al anterior menu"
				Esperar Tecla
				op<-0
			6:	
				Repetir
					dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
					Para j<-0 hasta 8 con paso 1 Hacer
						Escribir j+1,". ",nombres(j+1,2)
					FinPara
					Escribir Sin Saltar "Ingrese el numero de barrio: "
					op <- protVar(1)
					Si op>0 y op<10 Entonces
						i<-2
					SiNo
						Escribir "Ingreso invalido verifiquelo"
						Esperar 1 Segundos
					FinSi
				Hasta Que i=2
				para j<-0 hasta 31 con paso 1 Hacer
					
					si casillas[j,1]=turno y op=casillas[j,4] Entonces
						cont<-cont+1
					FinSi
				FinPara
				
				dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
				
				si cont=barrios[op-1] Entonces
					Escribir "Barrio seleccionado con exito"
					Escribir "Ahora podra ver la edificaciones en el barrio ",op
					Escribir ""
					Escribir "Presione una tecla para continuar"
					barrioActual<-op
					Esperar Tecla
				SiNo
					Escribir "Este barrio todavia no le pertenece"
					Escribir "Debe comprar todas las propiedades en el"
					Escribir ""
					Escribir "Presione una tecla para continuar"
					Esperar Tecla
				FinSi
				op<-1
			7:
				Escribir "De acuerdo, volviendo al menu..."
				Esperar 1 Segundos
				i<-1
			De Otro Modo:
				Escribir "Caracter invalido, verifiquelo..."
				Escribir ""
				Esperar 1 Segundos
		FinSegun
		
	Hasta Que i=1
	
	
FinFuncion


Funcion negociador(casillas Por Referencia,jugadores Por Referencia,turno,casillaActual,tipo,tablero, filas, cantCasillas, altoCasilla)
	Definir jugadorEnemigo, op, i, cont, casillaOf, oferta Como Entero
	Definir respuesta Como Caracter
	Dimension casillasNegociacion[4]
	dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
	segun tipo
		1: 	
			Repetir
				op<-0
				Escribir "Estos son las siguientes propiedades en las que puede negociar por un Edificio/Hotel: "
				Para i<-0 hasta 31 con paso 1 Hacer
					barrioCasillaEnemigo<-casillas[i,4]
					//y validacionVenta=Verdadero
					si casillas[i,1]<>turno y casillas[i,3]>0 y casillas[i,6]=0 y jugadores[casillas[i,1],7]=0 Entonces
						validacionVenta<-VerifventaOrdenada(barrioCasillaEnemigo,i,casillas,4)
						Si validacionVenta=Verdadero Entonces
							
							Escribir "- Casilla ",i,", del jugador: ",casillas[i,1]
							si casillas[i,3]<5 Entonces
								Escribir "    Con ",casillas[i,3]," EDIFICIOS"
							SiNo
								Escribir "    Con 1 HOTEL"
							FinSi
							casillasNegociacion[cont]<-i
							cont<-cont+1
						FinSi
					FinSi
				FinPara
				Si(cont = 0) Entonces
					Escribir "No hay propiedades para negociar"
					Escribir "Presione una tecla para continuar..."
					Esperar Tecla
					i <- 1
				SiNo
					Escribir Sin Saltar "Seleccione una de las casillas para hacer una oferta, ingresando el numero de la misma (0 para volver): "
					op<-protVar(1)
					Si op = 0 Entonces
						i <- 1
					SiNo
						para j<-0 hasta 3 con paso 1 Hacer
							si op=casillasNegociacion[j] Entonces
								jugadorEnemigo<-casillas[op,1]
								Repetir
									Escribir "Ingrese el monto que quiere ofertar al jugador ",jugadorEnemigo
									Escribir "Por las casilla ",op
									oferta<-protVar(2)
									si	oferta>=0 y oferta<=jugadores[turno,0] Entonces
										Escribir "De acuerdo se le enviara la oferta al jugador en su siguiente turno"
										Escribir "Se te descontara el monto de la oferta a modo de seña(",oferta,"$)"
										Escribir "En caso de no aceptar se te devolvera"
										Escribir ""
										Escribir "Presione una tecla para continuar"
										Esperar Tecla
										jugadores[turno,0]<-jugadores[turno,0]-oferta
										jugadores[turno,4]<-oferta
										jugadores[jugadorEnemigo,4]<-oferta
										jugadores[jugadorEnemigo,5]<-turno
										jugadores[jugadorEnemigo,6]<-op
										jugadores[jugadorEnemigo,7]<-2
										i<-1
									SiNo
										Escribir "No tienes ese dinero en tu billetera"
										Esperar 1 Segundos
									FinSi
								Hasta Que i=1					
							SiNo Si j=3 y i<>1 Entonces
									Escribir "Ingreso invalido verifiquelo"
									Esperar 1 Segundos
								FinSi
							FinSi
						FinPara
					FinSi
				FinSi
			Hasta Que i=1
		2:	
			Repetir
				dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
				jugadorEnemigo<-jugadores[turno,5]
				oferta<-jugadores[turno,4]
				casillaOf<-jugadores[turno,6]
				Escribir "-----NUEVA OFERTA-----"
				Escribir "Tienes un oferta del jugador: ",jugadorEnemigo
				si	jugadores[turno,3]<5 Entonces
					Escribir "Por 1 edificio de la casilla ",casillaOf
					Escribir "El mismo ha ofertado: ",oferta,"$"
					Escribir "Ingrese Y para aceptar la oferta"
					Escribir "Ingrese N para rechazarla"
					Leer respuesta
					respuesta<-Mayusculas(respuesta)
					dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
					Segun respuesta
						'Y':
							Escribir "Perfecto se han depositado ",jugadores[turno,4]," en tu billetera!!"
							Escribir "Y se demolio 1 edificio de la casilla: ",casillaOf
							Escribir ""
							Escribir "Presiona una tecla para continuar"
							jugadores[jugadorEnemigo,4]<-0
							jugadores[jugadorEnemigo,7]<-3
							jugadores[jugadorEnemigo,6]<-casillaOf
							jugadores[turno,5]<-0
							jugadores[turno,7]<-0
							jugadores[turno,0]<-jugadores[turno,0]+oferta
							casillas[casillaOf,3]<-casillas[casillaOf,3]-1
							
							i<-1
						'N':
							Escribir "Oferta rechazada"
							Escribir ""
							Escribir "Presione una tecla para continuar"
							Esperar tecla	
							jugadores[jugadorEnemigo,0]<-jugadores[jugadorEnemigo,0]+jugadores[jugadorEnemigo,4]
							jugadores[jugadorEnemigo,7]<-4
							jugadores[jugadorEnemigo,6]<-casillaOf
							jugadores[turno,5]<-0
							jugadores[turno,6]<-0
							jugadores[turno,7]<-0
							i<-1
						De Otro Modo:
							Escribir "Ingreso invalido verifiquelo"
							Esperar 1 Segundos
					FinSegun
					
				FinSi
				
			Hasta Que i=1
		3:
			Escribir "-----NEGOCIACION EXITOSA-----"
			Escribir "Haz coseguido llegar a un acuerdo con el dueño"
			Escribir "Ve a la constructora para elegir en que propiedad edificar este Edificio/Hotel"
			Escribir "Y se desconto definitivamente la seña de tu billetera"
			Escribir ""
			Escribir "Presione una tecla para continuar"
			Esperar Tecla
			
		4:
			Escribir "-----NEGOCIACION RECHAZADA-----"
			Escribir "Lamentablemente el dueño rechazo tu oferta"
			Escribir "Se devolvio a tu billetera el monto de la misma"
			Escribir ""
			Escribir "Presiona una tecla para continuar"
			Esperar Tecla
			
		5:
			jugadorEnemigo<-casillas[casillaActual,1]
			Repetir
				dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
				Escribir "-----ENVIAR OFERTA-----"
				Escribir ""
				Escribir "Ingresa el monto de la oferta al jugador: ",casillas[casillaActual,1]
				Escribir "Por la propiedad: ",casillaActual
				oferta<-protVar(2)
				si	oferta>=0 y oferta<=jugadores[turno,0] Entonces
					Escribir "De acuerdo se le enviara la oferta al jugador en su siguiente turno"
					Escribir "Se te descontara el monto de la oferta a modo de seña(",oferta,"$)"
					Escribir "En caso de no aceptar se te devolvera"
					Escribir ""
					Escribir "Presione una tecla para continuar"
					Esperar Tecla
					jugadores[turno,0]<-jugadores[turno,0]-oferta
					jugadores[turno,4]<-oferta
					jugadores[jugadorEnemigo,4]<-oferta
					jugadores[jugadorEnemigo,5]<-turno
					jugadores[jugadorEnemigo,6]<-casillaActual
					jugadores[jugadorEnemigo,7]<-6
					i<-1
				SiNo
					Escribir "No tienes ese dinero en tu billetera"
					Esperar 1 Segundos
				FinSi
			Hasta Que i=1
			
			
		6:
			Repetir
				dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
				jugadorEnemigo<-jugadores[turno,5]
				oferta<-jugadores[turno,4]
				casillaOf<-jugadores[turno,6]
				Escribir "-----NUEVA OFERTA-----"
				Escribir "Tienes un oferta del jugador: ",jugadorEnemigo
				Escribir "Por la propiedad: ",casillaOf
				Escribir "El mismo ha ofertado: ",oferta,"$"
				Escribir "Ingrese Y para aceptar la oferta"
				Escribir "Ingrese N para rechazarla"
				Leer respuesta
				respuesta<-Mayusculas(respuesta)
				dibujarTablero(tablero, filas, cantCasillas, altoCasilla)
				Segun respuesta
					'Y':
						Escribir "Perfecto se han depositado ",jugadores[turno,4]," en tu billetera!!"
						Escribir "Y se transfirio la casilla: ",casillaOf
						Escribir ""
						Escribir "Presiona una tecla para continuar"
						Esperar Tecla
						jugadores[jugadorEnemigo,4]<-0
						jugadores[jugadorEnemigo,7]<-7
						casillas[casillaOf,1]<-jugadorEnemigo
						jugadores[turno,5]<-0
						jugadores[turno,7]<-0
						jugadores[turno,0]<-jugadores[turno,0]+oferta
						
						i<-1
					'N':
						Escribir "Oferta rechazada"
						Escribir ""
						Escribir "Presione una tecla para continuar"
						Esperar tecla	
						jugadores[jugadorEnemigo,0]<-jugadores[jugadorEnemigo,0]+jugadores[jugadorEnemigo,4]
						jugadores[jugadorEnemigo,7]<-4
						jugadores[jugadorEnemigo,6]<-0
						jugadores[turno,5]<-0
						jugadores[turno,6]<-0
						jugadores[turno,7]<-0
						i<-1
					De Otro Modo:
						Escribir "Ingreso invalido verifiquelo"
						Esperar 1 Segundos
				FinSegun
			Hasta Que i=1	
		7:	
			Escribir "-----NEGOCIACION EXITOSA-----"
			Escribir "Haz coseguido llegar a un acuerdo con el dueño"
			Escribir "La propiedad ya se encuentra a tu nombre"
			Escribir "Y se desconto definitivamente la seña de tu billetera"
			Escribir ""
			Escribir "Presione una tecla para continuar"
			Esperar Tecla
		FinSegun
FinFuncion

Funcion verificacion<-VerifventaOrdenada(barrioActual,casillaSelec,casillas, op)
	definir i, casillaVenta, resta Como Entero
	si op=2 Entonces
		casillaVenta<-casillas[casillaSelec,3]+1
	SiNo
		casillaVenta<-casillas[casillaSelec,3]-1
	FinSi
	
	i<-0
	verificacion<-Verdadero
	
	
	si op=4 Entonces
		Repetir
			
			Si casillas[i,4]=barrioActual y i<>casillaSelec Entonces	
				si   -2<casillas[i,3]-casillaVenta y casillas[i,3]-casillaVenta<2 Entonces
					verificacion<-Verdadero
					i<-31
				SiNo
					verificacion<-Falso
					i<-31
				FinSi
			SiNo
				i<-i+1
			FinSi
		Hasta que i=31
	SiNo
		Repetir
			
			Si casillas[i,4]=barrioActual y i<>casillaSelec Entonces	
				si   -2<casillas[i,3]-casillaVenta y casillas[i,3]-casillaVenta<2 Entonces
					verificacion<-Verdadero
					i<-i+1
				SiNo
					verificacion<-Falso
					i<-31
				FinSi
			SiNo
				i<-i+1
			FinSi
		Hasta que i=31
	FinSi
FinFuncion



Funcion carcel(jugadores, casillas, turno)
	Definir op, i, dado1, dado2, dados Como Entero
	op<-0
	i<-0
	Si jugadores[turno,2]=0 Entonces
		Borrar Pantalla
		jugadores[turno,2]<-1
		Escribir "ESTAS EN LA CARCEL"
		Escribir ""
		Escribir "Te acaban de aprezar"
		Escribir "Pierde por completo este turno"
		Escribir ""
	SiNo Si jugadores[turno,2]>=1 y jugadores[turno,2]<=4 Entonces
			Repetir
				Borrar Pantalla
				Escribir "ESTAS EN LA CARCEL"
				Escribir ""
				Escribir "Que deseas hacer:"
				Escribir "1- Pagar fianza (50$)"
				Escribir "2- Tirar dados"
				Escribir "3- Usar tarjeta"
				op<-protVar(1)
				Segun op Hacer
					1:
						Escribir "Perfecto!"
						Escribir "Se te facturaron 50$ de tu cuenta"
						jugadores[turno,0]<-jugadores[turno,0]-50
						Escribir ""
						Escribir "Apreta cualquier tecla para continuar"
						Esperar Tecla
						Borrar Pantalla
						jugadores[turno,2]<-0
						i<-1
					2:
						Escribir "Estas en tu intento n° ",jugadores[turno,2]
						Escribir "Presiona cualquier tecla para tirar los dados"
						Esperar Tecla
						dado1<-(azar[6]+1)
						dado2<-(azar[6]+1)
						//dados<-dado1+dado2
						Escribir "Tu suerte es..."
						Escribir dado1," y ", dado2
						Si dado1=dado2 Entonces
							Escribir "FELICITACIONES!"
							Escribir "Sacaste dados iguales, ERES LIBRE"
							Escribir "Puedes continuar"
							Escribir "Toca cualquier tecla para continuar"
							jugadores[turno,2]<-0
							Esperar Tecla
							Borrar Pantalla
							i<-1
						SiNo
							Escribir "Mala suerte los dados no son iguales"
							Escribir "Te quedan ",3-jugadores[turno,2]," intentos"
							jugadores[turno,2]<-jugadores[turno,2]+1
							Escribir "Si llegas a los 3 tendras que pagar la fianza"
							i<-1
						FinSi
					3:
						Si jugadores(turno,8)=1 Entonces
							Escribir "Perfecto tu tarjeta de liberacion a sido correctamente usada"
							Escribir "Y tus antecedentes han sido eliminados"
							Escribir "Ten mas cuidado la proxima"
							Escribir ""
							Escribir "Presiona una tecla para continuar"
							Esperar Tecla
							jugadores(turno,8)<-0
							i<-1
						SiNo
							Escribir "No tienes ninguna tarjeta para salir de la carcel"
							Escribir "Puedes tener la suerte de que te toque una en el QUINI"
							Escribir "Si es que sales de la carcel"
							Escribir ""
							Escribir "Presiona una tecla para continuar"
							Esperar Tecla
						FinSi
					De Otro Modo:
						Escribir "Ingreso invalido verifiquelo"
						Esperar 1 Segundos
				FinSegun
			Hasta Que (i=1)
			
		SiNo 
			Escribir "Ya gastaste tus 3 intentos"
			Escribir "Es por eso que debes pagar obligatoriamente"
			Escribir "la fianza de 50$"
			Escribir "Presiona un tecla para continuar"
			Esperar Tecla
			jugadores[turno,0]<-jugadores[turno,0]-50
			Escribir "Se descontaron 50$ de tu billetera"
			Borrar Pantalla
			Escribir "Volviendo al menu..."
			Esperar 1 Segundos
		FinSi
	FinSi
FinFuncion

Funcion turno<-turnera(turno,jugEliminados,cantJug)
	Definir i Como Entero
	i<-0
	Repetir
		si turno=cantJug Entonces
			turno<-1
		SiNo
			turno<-turno+1
		FinSi
		si jugEliminados[turno]=Verdadero Entonces
			i<-0
		SiNo
			i<-1
		FinSi
	Hasta Que i=1
FinFuncion

Funcion finalizado<-definirGanador(jugEliminados,cantJug)
	Definir cont Como Entero
	cont<-0
	para i<-1 hasta cantJug con paso 1 Hacer
		si jugEliminados[i]=Verdadero Entonces
			cont<-cont+1
		FinSi
	FinPara
	
	si cantJug-cont=1 Entonces
		finalizado<-1
	SiNo
		finalizado<-0
	FinSi
FinFuncion


Algoritmo Monopoly
	Definir tablero, grafDados Como Cadena;
	Definir CASILLAS, ALTO_CASILLA, ANCHO_CASILLA, posEnCadena, VELOCIDAD_JUGADOR Como Entero;
	Definir simbolosJugadores Como Caracter;
	
	CANT_CASILLAS <- 36;
	ALTO_CASILLA <- 7;
	ANCHO_CASILLA <- 15;
	VELOCIDAD_JUGADOR <- 100;
	
	Dimension tablero[CANT_CASILLAS, ALTO_CASILLA], grafDados[6, 5], simbolosJugadores[4], posEnCadena[4];
	simbolosJugadores[0] <- "A";	simbolosJugadores[1] <- "B";	simbolosJugadores[2] <- "C";	simbolosJugadores[3] <- "D";
	posEnCadena[0] <- 2; posEnCadena[1] <- 5; posEnCadena[2] <- 8; posEnCadena[3] <- 11;
	
	Definir repTurno  Como Logico	
	repTurno<-Falso
	Definir cantJug, turno, final, f,contadorTurno como entero
	turno<-1
	final<-0
	contadorTurno<-0
	Dimension jugadores[5,10]
	//columnas:
	//plata, posicion, carcel, bancarota, señaNegociacion, oferente, casillaOfertada, tipoOferta, tarjetaCarcel, azarUsado
	
	Dimension casillas[32,7]
	//columnas:
	//tipo, dueño, precio, edificacion, barrio, alquiler, hipoteca
	
	Dimension jugEliminados[5]
	
	
	inicializacionCasillas(casillas)
	Bienvenida()
	cantJug<-cantidadJugadores()
	
	llenarTablero(tablero);
	inicializarGrafDados(grafDados);
	asignarPiezas(tablero, cantJug, posEnCadena, simbolosJugadores);
	
	Para i<-1 hasta cantJug con paso 1 hacer
		jugadores[1,9]<-0 //azarUsado
		jugadores[1,8]<-0 //tarjetaCarcel
		jugadores[1,7]<-0 //tipoOferta
		jugadores[1,6]<-0 //casillaOfertada
		jugadores[1,5]<-0 //oferente
		jugadores[1,4]<-0 //señaNegociacion
		jugadores[i,3]<-0 //bancarota off
		jugadores[i,2]<-0 //carcel off
		jugadores[i,1]<-0 //casilla
		jugadores[i,0]<-1500 //plata
		
		jugEliminados[i]<-Falso
	FinPara
	
	Repetir
		cambiarEstadoCasilla(tablero, ALTO_CASILLA, ANCHO_CASILLA, jugadores[turno,1], 1);
		dibujarTablero(tablero, CANT_CASILLAS/4, CANT_CASILLAS, ALTO_CASILLA);
		Escribir "--------------------------------"
		Escribir "Es el turno del jugador ",turno,":"
		Escribir ""
		Escribir ""
		Escribir "Presione cualquier tecla para tirar los dados:"
		Escribir "--------------------------------"
		Esperar Tecla
		//Borrar Pantalla
		
		si jugadores[turno,2]>=1 Entonces
			carcel(jugadores, casillas, turno)
			si jugadores[turno,2]=0 Entonces
				jugadores[turno,1]<-tiradaDados(jugadores, casillas, turno, repTurno, tablero, grafDados, CANT_CASILLAS/4, CANT_CASILLAS, ALTO_CASILLA, simbolosJugadores[turno-1], posEnCadena[turno-1], ANCHO_CASILLA, VELOCIDAD_JUGADOR)
				opcionesJuego(jugadores, turno, casillas, tablero, CANT_CASILLAS/4, CANT_CASILLAS, ALTO_CASILLA, ANCHO_CASILLA, simbolosJugadores)
				
			FinSi
		SiNo Si jugadores[turno,2]=0 Entonces
				jugadores[turno,1]<-tiradaDados(jugadores, casillas,turno, repTurno, tablero, grafDados, CANT_CASILLAS/4, CANT_CASILLAS, ALTO_CASILLA, simbolosJugadores[turno-1], posEnCadena[turno-1], ANCHO_CASILLA, VELOCIDAD_JUGADOR)
				si jugadores[turno,2]=0 Entonces
					opcionesJuego(jugadores, turno, casillas, tablero, CANT_CASILLAS/4, CANT_CASILLAS, ALTO_CASILLA, ANCHO_CASILLA, simbolosJugadores)
				FinSi
			FinSi
		FinSi
		
		Si jugadores[turno,3]=1 Entonces
			jugEliminados[turno]<-Verdadero
			Escribir "Ha terminado el turno del jugador ",turno
			Escribir "Y sus fondos siguen en negativo"
			Escribir "Por lo tanto se declara en banca rota y queda eliminado"
			Escribir "Quedan en juego todavia:"
			Para i<-1 hasta canJug con paso 1 Hacer
				si jugadores[i,3]=0 Entonces
					Escribir "Jugador ",i
				FinSi
			FinPara
			Escribir "Presione una tecla para continuar"
			Esperar Tecla
		FinSi
		
		si repTurno=Verdadero Entonces
			
			contadorTurno<-contadorTurno+1
			
			Si contadorTurno=3 Entonces
				Escribir "El jugador ",turno," saco 3 veces seguidas dados iguales!"
				Escribir "Es por eso que inmediatamente se va a la carcel"
				Escribir "Presione cualquier tecla"
				Esperar Tecla
				repTurno<-Falso
				carcel(jugadores, casillas, turno)
				
				contadorTurno<-0
				Escribir "Presione cualquier tecla para pasar al siguiente turno"
				Esperar tecla
				Borrar Pantalla
				turno<-turnera(turno,jugEliminados,cantJug)
				
			SiNo
				Escribir "Es el turno del jugador ",turno," nuevamente, ya que saco dados iguales."
				Escribir "Presione cualquier tecla para continuar"
				Esperar tecla
				Borrar Pantalla
			FinSi
			
		SiNo
			
			contadorTurno<-0
			Escribir "Presione cualquier tecla para pasar al siguiente turno"
			Esperar tecla
			Borrar Pantalla
			cambiarEstadoCasilla(tablero, ALTO_CASILLA, ANCHO_CASILLA, jugadores[turno,1], 0);
			turno<-turnera(turno,jugEliminados,cantJug)
		FinSi
		
		final<-definirGanador(jugEliminados,cantJug)
		
	Hasta Que final=1
	


FinAlgoritmo
