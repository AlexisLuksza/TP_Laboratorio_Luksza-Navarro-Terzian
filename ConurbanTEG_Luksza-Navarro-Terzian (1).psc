//################################################################################################## GRAFICOS DEL JUEGO ##############################################################################################

Funcion generarEspacios(cant)
	Definir espacios Como Cadena;
	espacios <- "";
	
	Para i <- 0 Hasta cant-1 Hacer
		espacios <- Concatenar(espacios, " ");
	FinPara
	
	Escribir Sin Saltar espacios;
FinFuncion

Funcion c <- buscarCaracter(grafPaises, posIniPaises, posFinPaises, xx, yy, cantPaises)
	Definir caracteresAleatorios Como Caracter;
	
	Dimensionar caracteresAleatorios[13];
	
	caracteresAleatorios[0] <- ".";
	caracteresAleatorios[1] <- ":";
	caracteresAleatorios[2] <- ";";
	caracteresAleatorios[3] <- " ";
	caracteresAleatorios[4] <- " ";
	caracteresAleatorios[5] <- " ";
	caracteresAleatorios[6] <- " ";
	caracteresAleatorios[7] <- " ";
	caracteresAleatorios[8] <- " ";
	caracteresAleatorios[9] <- " ";
	caracteresAleatorios[10]<- " ";
	caracteresAleatorios[11]<- " ";
	caracteresAleatorios[12]<- " ";
	
	c <- caracteresAleatorios[Azar(13)];
	i <- 0;
	existeCaracter <- Falso;
	
	Mientras i < cantPaises Y !existeCaracter Hacer
		existeCaracter <- (xx >= posIniPaises[i, 0] Y xx <= posFinPaises[i, 0]) Y (yy >= posIniPaises[i, 1] Y yy <= posFinPaises[i, 1])
		Si (existeCaracter) Entonces
			c <- Subcadena(grafPaises[i, yy-posIniPaises[i, 1]], xx - posIniPaises[i, 0], xx - posIniPaises[i, 0]);
			Si(c = " ") Entonces
				c <- caracteresAleatorios[Azar(13)];
			FinSi
		FinSi
		i <- i + 1;
	FinMientras
	
FinFuncion

Funcion crearMapa(grafMapa, altoMapa, anchoMapa, grafPaises, posIniPaises, posFinPaises, cantPaises)
	Para i <- 0 Hasta altoMapa-1 Hacer
		Para j <- 0 Hasta anchoMapa-1 Hacer
			grafMapa[i, j] <- buscarCaracter(grafPaises, posIniPaises, posFinPaises, j, i, cantPaises);
		FinPara
	FinPara
FinFuncion

Funcion dibujarMapa(grafMapa, altoMapa, anchoMapa)
	Borrar Pantalla;
	Para i <- 0 Hasta altoMapa-1 Hacer
		fila <- "";
		Para j <- 0 Hasta anchoMapa-1 Hacer
			fila <- fila + grafMapa[i, j];
		FinPara
		Escribir fila;
	FinPara
FinFuncion

Funcion inicializarMatrizEnteros(matriz, fil, col)
	Para i <- 0 Hasta fil-1 Hacer
		Para j <- 0 Hasta col-1 Hacer
			matriz[i,j] <- -1;
		FinPara
	FinPara
FinFuncion

Funcion asignarPosicionesPais(posIniPaises, posFinPaises, numPais, xx, yy, longitudCadena, alto)
	posIniPaises[numPais, 0] <- xx;
	posIniPaises[numPais, 1] <- yy;
	
	posFinPaises[numPais, 0] <- posIniPaises[numPais,0] + longitudCadena-1;
	posFinPaises[numPais, 1] <- posIniPaises[numPais,1] + alto;
FinFuncion

Funcion asignarFichaAPais(grafMapa, posIniPaises, posFinPaises, grafFichas, numPais, numJugador, cantFichas)
	Definir esquinaCentralx, esquinaCentralY Como Entero;
	
	esquinaCentralx <- TRUNC((posIniPaises[numPais, 0] + posFinPaises[numPais, 0]) / 2)-4
	esquinaCentralY <- TRUNC((posIniPaises[numPais, 1] + posFinPaises[numPais, 1]) / 2)-2
	
	Para i <- 0 Hasta 4 Hacer
		Para j <- 0 Hasta 8 Hacer
			Si (Subcadena(grafFichas[numJugador, i],j,j) <> ".") Entonces
				grafMapa[esquinaCentralY+i, esquinaCentralx+j] <- Subcadena(grafFichas[numJugador, i],j,j);
				Si(i = 2) Entonces
					Segun j Hacer
						4:
							Si cantFichas <= 9 Entonces
								grafMapa[esquinaCentralY+i, esquinaCentralx+j] <- ConvertirATexto(cantFichas);
							SiNo
								grafMapa[esquinaCentralY+i, esquinaCentralx+j] <- ConvertirATexto(TRUNC(cantFichas/10));
							FinSi
						5:
							Si cantFichas > 9 Entonces
								grafMapa[esquinaCentralY+i, esquinaCentralx+j] <- ConvertirATexto(TRUNC(cantFichas%10));
							FinSi
					FinSegun
				FinSi
			FinSi
		FinPara
	FinPara
FinFuncion

Funcion borrarFicha(grafMapa, posIniPaises, posFinPaises, numPais)
	Definir esquinaCentralx, esquinaCentraly Como Entero;
	
	esquinaCentralx <- TRUNC((posIniPaises[numPais, 0] + posFinPaises[numPais, 0]) / 2)-4
	esquinaCentralY <- TRUNC((posIniPaises[numPais, 1] + posFinPaises[numPais, 1]) / 2)-2
	
	Para i <- 0 Hasta 4 Hacer
		Para j <- 0 Hasta 8 Hacer
			grafMapa[esquinaCentralY+i, esquinaCentralx+j] <- "/"
		FinPara
	FinPara
FinFuncion

Funcion crearPaises(grafPaises, posIniPaises, posFinPaises)
	Definir numPais Como Entero;
	
	numPais <- 0;
	grafPaises[numPais,0] <- "################";
	grafPaises[numPais,1] <- "//#/ID:0////////";
	grafPaises[numPais,2] <- "//#San/Fernando/";
	grafPaises[numPais,3] <- "/##////////////#";
	grafPaises[numPais,4] <- "/#/////////////#";
	grafPaises[numPais,5] <- "##////////////##";
	grafPaises[numPais,6] <- "#/////////////#/";
	grafPaises[numPais,7] <- "//////////////#/";
	grafPaises[numPais,8] <- "#////////////##/";
	grafPaises[numPais,9] <- "#////////////#//";
	grafPaises[numPais,10] <-"###/////////##//";
	grafPaises[numPais,11] <-"//#////////##///";
	grafPaises[numPais,12] <-"//##//////##////";
	grafPaises[numPais,13] <-"///##///########";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 35, 0, Longitud(grafPaises[numPais,0]), 13);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "                                 ##";
	grafPaises[numPais,1] <- "                           ########";
	grafPaises[numPais,2] <- "                ############/ID:1//";
	grafPaises[numPais,3] <- "   ##############///////////Tigre//";
	grafPaises[numPais,4] <- "  ##///////////////////////////////";
	grafPaises[numPais,5] <- " ##////////////////////////////////";
	grafPaises[numPais,6] <- "##////////////////////////////////#";
	grafPaises[numPais,7] <- "#/////////////////////////////////#";
	grafPaises[numPais,8] <- "#/////////////////////////////////#";
	grafPaises[numPais,9] <- "####///////////////////////////////";
	grafPaises[numPais,10] <-"   #///////////////////////////////";
	grafPaises[numPais,11] <-"   ##//////////////////////////////";
	grafPaises[numPais,12] <-"    #//////////////////////////////";
	grafPaises[numPais,13] <-"    #//////////////////////////////";
	grafPaises[numPais,14] <-"   ##//////////////////////////////";
	grafPaises[numPais,15] <-"   #///////////////////////////////";
	grafPaises[numPais,16] <-"   ##############//////////////////";
	grafPaises[numPais,17] <-"               ##########//////////";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 0, 0, Longitud(grafPaises[numPais,0]), 17);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "    ###////////####///////";
	grafPaises[numPais,1] <- "   ##/ID:2////////########";
	grafPaises[numPais,2] <- "   #Malvinas/Argentinas//#";
	grafPaises[numPais,3] <- "  ##//////////////////////";
	grafPaises[numPais,4] <- "  #///////////////////////";
	grafPaises[numPais,5] <- "  #///////////////////////";
	grafPaises[numPais,6] <- "  #///////////////////////";
	grafPaises[numPais,7] <- " ###//////////////////////";
	grafPaises[numPais,8] <- "##////////////////////////";
	grafPaises[numPais,9] <- "#/////////////////////////";
	grafPaises[numPais,10]<- "#/////////////////////////";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 9, 18, Longitud(grafPaises[numPais,0]), 10);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "      ##////////////////////////";
	grafPaises[numPais,1] <- "#########################////###";
	grafPaises[numPais,2] <- "#//ID:3/////////////////######//";
	grafPaises[numPais,3] <- "#//Jose/C/Paz////////////////##/";
	grafPaises[numPais,4] <- "##////////////////////////////#/";
	grafPaises[numPais,5] <- " ##///////////////////////////#/";
	grafPaises[numPais,6] <- "  #///////////////////////////#/";
	grafPaises[numPais,7] <- "  #///////////////////////////#/";
	grafPaises[numPais,8] <- "  ###//////////////////////####/";
	grafPaises[numPais,9] <- "    ##////////////////////##////";
	grafPaises[numPais,10]<- "     ####/////////////////#/////";
	grafPaises[numPais,11]<- "       #########################";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 3, 29, Longitud(grafPaises[numPais,0]), 11);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "////#####//#////";
	grafPaises[numPais,1] <- "///////////###//";
	grafPaises[numPais,2] <- "///////###///##/";
	grafPaises[numPais,3] <- "////####/#////##";
	grafPaises[numPais,4] <- "////#////###///#";
	grafPaises[numPais,5] <- "////#//////###/#";
	grafPaises[numPais,6] <- "#####//ID:4//###";
	grafPaises[numPais,7] <- "////#San/Miguel/";
	grafPaises[numPais,8] <- "////#///////////";
	grafPaises[numPais,9] <- "////#///////////";
	grafPaises[numPais,10]<- "///##///////////";
	grafPaises[numPais,11]<- "///#////////////";
	grafPaises[numPais,12]<- "//##////////////";
	grafPaises[numPais,13]<- "//#////////////#";
	grafPaises[numPais,14]<- "/##////////////#";
	grafPaises[numPais,15]<- "##/////////////#";
	grafPaises[numPais,16]<- "#//////////////#";
	grafPaises[numPais,17]<- "///////////////#";
	grafPaises[numPais,18]<- "///////////////#";
	grafPaises[numPais,19]<- "///////////////#";
	grafPaises[numPais,20]<- "///////////////#";
	grafPaises[numPais,21]<- "///////////////#";
	grafPaises[numPais,22]<- "///////////////#";
	grafPaises[numPais,23]<- "//////////////##";
	grafPaises[numPais,24]<- "//////////////#/";
	grafPaises[numPais,25]<- "//////////////#/";
	grafPaises[numPais,26]<- "################";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 35, 14, Longitud(grafPaises[numPais,0]), 26);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "########              ";
	grafPaises[numPais,1] <- "##/////########       ";
	grafPaises[numPais,2] <- "/#//ID:5//////#####   ";
	grafPaises[numPais,3] <- "/#/Vicente/Lopez//####";
	grafPaises[numPais,4] <- "/#///////////////////#";
	grafPaises[numPais,5] <- "##///////////////////#";
	grafPaises[numPais,6] <- "/////////////////////#";
	grafPaises[numPais,7] <- "////////////////////##";
	grafPaises[numPais,8] <- "///////////////////## ";
	grafPaises[numPais,9] <- "//////////////////##  ";
	grafPaises[numPais,10]<- "//####/////////////#  ";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 73, 2, Longitud(grafPaises[numPais,0]), 10);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "###########           ";
	grafPaises[numPais,1] <- "/#////////######      ";
	grafPaises[numPais,2] <- "##//ID:6///////#######";
	grafPaises[numPais,3] <- "#///San/Isidro////////";
	grafPaises[numPais,4] <- "//////////////////////";
	grafPaises[numPais,5] <- "//////////////////////";
	grafPaises[numPais,6] <- "//////////////////////";
	grafPaises[numPais,7] <- "/////////////////////#";
	grafPaises[numPais,8] <- "/////////////////////#";
	grafPaises[numPais,9] <- "////////////////////##";
	grafPaises[numPais,10]<- "///////////////////##/";
	grafPaises[numPais,11]<- "///////////////////#//";
	grafPaises[numPais,12]<- "//////////////////##//";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 51, 0, Longitud(grafPaises[numPais,0]), 12);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "###################////##//########//////#      ";
	grafPaises[numPais,1] <- "//ID:7////////////######//////////#####//#      ";
	grafPaises[numPais,2] <- "//General/San/Martin//////////////////########  ";
	grafPaises[numPais,3] <- "/////////////////////////////////////////////## ";
	grafPaises[numPais,4] <- "//////////////////////////////////////////////##";
	grafPaises[numPais,5] <- "///////////////////////////////////////////////#";
	grafPaises[numPais,6] <- "///////////////////////////////////////////////#";
	grafPaises[numPais,7] <- "###////////////////////////////////////////////#";
	grafPaises[numPais,8] <- "//#/////////////////////////////////////////####";
	grafPaises[numPais,9] <- "/##//////////////////////////////////////####   ";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 51, 13, Longitud(grafPaises[numPais,0]), 9);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "/#############///////################################         ";
	grafPaises[numPais,1] <- "/##//ID:8////#########//////////////////////////////###       ";
	grafPaises[numPais,2] <- "//#//Tres/de/Febrero//////////////////////////////////##      ";
	grafPaises[numPais,3] <- "###////////////////////////////////////////////////////###    ";
	grafPaises[numPais,4] <- "#////////////////////////////////////////////////////////###  ";
	grafPaises[numPais,5] <- "///////////////////////////////////////////////////////////## ";
	grafPaises[numPais,6] <- "/////////////////////////////////////////###//###///////////##";
	grafPaises[numPais,7] <- "/////////////////////////////////////////#/####/#////////////#";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 51, 23, Longitud(grafPaises[numPais,0]), 7);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- " #////////////////////////////////////////##//";
	grafPaises[numPais,1] <- " #///ID:9//////////////////////////////////#//";
	grafPaises[numPais,2] <- " ##//Moreno////////////////////////////////##/";
	grafPaises[numPais,3] <- "  #/////////////////////////////////////////#/";
	grafPaises[numPais,4] <- "  #/////////////////////////////////////////##";
	grafPaises[numPais,5] <- "  ##/////////////////////////////////////////#";
	grafPaises[numPais,6] <- "  ##/////////////////////////////////////////#";
	grafPaises[numPais,7] <- "  #///////////////////////////////////////////";
	grafPaises[numPais,8] <- " ##///////////////////////////////////////////";
	grafPaises[numPais,9] <- " #////////////////////////////////////////////";
	grafPaises[numPais,10]<- "##////////////////////////////////////////////";
	grafPaises[numPais,11]<- "#/////////////////////////////////////////////";
	grafPaises[numPais,12]<- "########//////////////////////////////////////";
	grafPaises[numPais,13]<- "       ###////////////////////////////////////";
	grafPaises[numPais,14]<- "         ##///////////////////////////////////";
	grafPaises[numPais,15]<- "          #//////////////////////////////////#";
	grafPaises[numPais,16]<- "          ###////////////////////////////////#";
	grafPaises[numPais,17]<- "            #///////////////////////////////##";
	grafPaises[numPais,18]<- "            #/////////////////////////////###/";
	grafPaises[numPais,19]<- "            #////////////////////////////##///";
	grafPaises[numPais,20]<- "            ###////////////////////////###////";
	grafPaises[numPais,21]<- "              ####///////////////////###//////";
	grafPaises[numPais,22]<- "                 ##/////////////######////////";
	grafPaises[numPais,23]<- "                  #####////////##/////////////";
	grafPaises[numPais,24]<- "                      ########################";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 9, 41, Longitud(grafPaises[numPais,0]), 24);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "###########################################";
	grafPaises[numPais,1] <- "/##//ID:10////////////////////////////////#";
	grafPaises[numPais,2] <- "//#//Merlo/////////////////////////////////";
	grafPaises[numPais,3] <- "//#////////////////////////////////////////";
	grafPaises[numPais,4] <- "//#////////////////////////////////////////";
	grafPaises[numPais,5] <- "/##////////////////////////////////////////";
	grafPaises[numPais,6] <- "##/////////////////////////////////////////";
	grafPaises[numPais,7] <- "#//////////////////////////////////////////";
	grafPaises[numPais,8] <- "#//////////////////////////////////////////";
	grafPaises[numPais,9] <- "///////////////////////////////////////////";
	grafPaises[numPais,10]<- "///////////////////////////////////////////";
	grafPaises[numPais,11]<- "///////////////////////////////////////////";
	grafPaises[numPais,12]<- "///////////////////////////////////////////";
	grafPaises[numPais,13]<- "////////////////////////////////////#######";
	grafPaises[numPais,14]<- "////////////////////////////////////#//////";
	grafPaises[numPais,15]<- "////////////////////////////////////#//////";
	grafPaises[numPais,16]<- "////////////////////////////////////#//////";
	grafPaises[numPais,17]<- "###########################################";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 55, 48, Longitud(grafPaises[numPais,0]), 17);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "#############################";
	grafPaises[numPais,1] <- "//ID:11////////////###///////";
	grafPaises[numPais,2] <- "//Hurlingham/////////#####///";
	grafPaises[numPais,3] <- "/////////////////////////###/";
	grafPaises[numPais,4] <- "///////////////////////////##";
	grafPaises[numPais,5] <- "////////////////////////////#";
	grafPaises[numPais,6] <- "/////////////////////////////";
	grafPaises[numPais,7] <- "////////////////////////////#";
	grafPaises[numPais,8] <- "//####////////////////////###";
	grafPaises[numPais,9] <- "###//################////##//";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 51, 31, Longitud(grafPaises[numPais,0]), 9);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "/Ituzaingo//////######///";
	grafPaises[numPais,1] <- "/ID:12///////////////####";
	grafPaises[numPais,2] <- "////////////////////////#";
	grafPaises[numPais,3] <- "/////////////////////////";
	grafPaises[numPais,4] <- "/////////////////////////";
	grafPaises[numPais,5] <- "/////////////////////////";
	grafPaises[numPais,6] <- "#////////////////////////";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 55, 41, Longitud(grafPaises[numPais,0]), 6);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "#############/////";
	grafPaises[numPais,1] <- "//ID:13///////////";
	grafPaises[numPais,2] <- "//Moron//////////#";
	grafPaises[numPais,3] <- "////////////////#/";
	grafPaises[numPais,4] <- "////////////////#/";
	grafPaises[numPais,5] <- "#////////////////#";
	grafPaises[numPais,6] <- "/#////////////////";
	grafPaises[numPais,7] <- "#/////////////////";
	grafPaises[numPais,8] <- "//////////////////";
	grafPaises[numPais,9] <- "//////////////////";
	grafPaises[numPais,10]<- "//////////////////";
	grafPaises[numPais,11]<- "//////////////////";
	grafPaises[numPais,12]<- "#/////////////////";
	grafPaises[numPais,13]<- "##///////////////#";
	grafPaises[numPais,14]<- "/##//////////////#";
	grafPaises[numPais,15]<- "//##/////////////#";
	grafPaises[numPais,16]<- "///#////////////#/";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 80, 31, Longitud(grafPaises[numPais,0]), 16);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "/###########################################";
	grafPaises[numPais,1] <- "##////ID:14/////////////////////////////////";
	grafPaises[numPais,2] <- "#/////La/Matanza////////////////////////////";
	grafPaises[numPais,3] <- "////////////////////////////////////////////";
	grafPaises[numPais,4] <- "////////////////////////////////////////////";
	grafPaises[numPais,5] <- "#//////////////////////////////////////////#";
	grafPaises[numPais,6] <- "#///////////////////////////////////////####";
	grafPaises[numPais,7] <- "#///////////////////////////////////////#///";
	grafPaises[numPais,8] <- "#///////////////////////////////////////##//";
	grafPaises[numPais,9] <- "#////////////////////////////////////////#//";
	grafPaises[numPais,10]<- "#////////////////////////////////////////#//";
	grafPaises[numPais,11]<- "#////////////////////////////////////////#//";
	grafPaises[numPais,12]<- "#////////////////////////////////////////#//";
	grafPaises[numPais,13]<- "#///////////////////////////////////////####";
	grafPaises[numPais,14]<- "////////////////////////////////////////#//#";
	grafPaises[numPais,15]<- "////////////////////////////////////////#///";
	grafPaises[numPais,16]<- "////////////////////////////////////////#///";
	grafPaises[numPais,17]<- "//////////////////////////////////////###///";
	grafPaises[numPais,18]<- "###//////////////////////////////////##/////";
	grafPaises[numPais,19]<- "//#//////////////////////////////////#//////";
	grafPaises[numPais,20]<- "//#/////////////////////////////////##//////";
	grafPaises[numPais,21]<- "###/////////////////////////////////##//////";
	grafPaises[numPais,22]<- "#////////////////////////////////////##/////";
	grafPaises[numPais,23]<- "#/////////////////////////////////////#/////";
	grafPaises[numPais,24]<- "#/////////////////////////////////////##////";
	grafPaises[numPais,25]<- "######/////////////////////////////////##///";
	grafPaises[numPais,26]<- "/////#//////////////////////////////////#///";
	grafPaises[numPais,27]<- "/////#//////////////////////////////////#///";
	grafPaises[numPais,28]<- "/////#//////////////////////////////////#///";
	grafPaises[numPais,29]<- "///###//////////////////////////////////##//";
	grafPaises[numPais,30]<- "####/////////////////////////////////////#//";
	grafPaises[numPais,31]<- "/////////////////////////////////////////#//";
	grafPaises[numPais,32]<- "/////////////////////////////////////////#//";
	grafPaises[numPais,33]<- "/////////////////////////////////////////##/";
	grafPaises[numPais,34]<- "#########/////////////////////////////////#/";
	grafPaises[numPais,35]<- "        ##////////////////////////////////##";
	grafPaises[numPais,36]<- "     ####//////////////////////////////////#";
	grafPaises[numPais,37]<- "   ###/////////////////////////////////////#";
	grafPaises[numPais,38]<- "  ##///////////////////////////////////////#";
	grafPaises[numPais,39]<- "  #/////////////////////////////////////////";
	grafPaises[numPais,40]<- "  ##////////////////////////////////////////";
	grafPaises[numPais,41]<- "   #####////////////////////////////////////";
	grafPaises[numPais,42]<- "       #////////////////////////////////////";
	grafPaises[numPais,43]<- "       #####################################";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 98, 31, Longitud(grafPaises[numPais,0]), 43);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "//////////////////////####/////////#";
	grafPaises[numPais,1] <- "///ID:15/////////////////###///////#";
	grafPaises[numPais,2] <- "///Ezeiza//////////////////###/////#";
	grafPaises[numPais,3] <- "/////////////////////////////##////#";
	grafPaises[numPais,4] <- "//////////////////////////////###//#";
	grafPaises[numPais,5] <- "////////////////////////////////####";
	grafPaises[numPais,6] <- "//////////////////////////////////##";
	grafPaises[numPais,7] <- "///////////////////////////////////#";
	grafPaises[numPais,8] <- "///////////////////////////////////#";
	grafPaises[numPais,9] <- "///////////////////////////////////#";
	grafPaises[numPais,10]<- "///////////////////////////////////#";
	grafPaises[numPais,11]<- "///////////////////////////////////#";
	grafPaises[numPais,12]<- "///////////////////////////////////#";
	grafPaises[numPais,13]<- "///////////////////////////////////#";
	grafPaises[numPais,14]<- "///////////////////////////////////#";
	grafPaises[numPais,15]<- "///////////////////////////////////#";
	grafPaises[numPais,16]<- "///////////////////////////////////#";
	grafPaises[numPais,17]<- "##/////////////////////////////////#";
	grafPaises[numPais,18]<- "/####//////////////####////////////#";
	grafPaises[numPais,19]<- "///#################  ####/////////#";
	grafPaises[numPais,20]<- "///#                     ###///////#";
	grafPaises[numPais,21]<- "/###                       ##//////#";
	grafPaises[numPais,22]<- "##                          ########";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 142, 52, Longitud(grafPaises[numPais,0]), 22);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "/##################//////////////##/";
	grafPaises[numPais,1] <- "///ID:16//////////#########///////#/";
	grafPaises[numPais,2] <- "///E./Echeverria//////////#########/";
	grafPaises[numPais,3] <- "//////////////////////////////////#/";
	grafPaises[numPais,4] <- "/////////////////////////////////##/";
	grafPaises[numPais,5] <- "/////////////////////////////////#//";
	grafPaises[numPais,6] <- "////////////////////////////////##//";
	grafPaises[numPais,7] <- "##//////////////////////////////####";
	grafPaises[numPais,8] <- "/##/////////////////////////////////";
	grafPaises[numPais,9] <- "//###///////////////////////////////";
	grafPaises[numPais,10]<- "////####////////////////////////////";
	grafPaises[numPais,11]<- "///////######//////////////////////#";
	grafPaises[numPais,12]<- "////////////########///////////////#";
	grafPaises[numPais,13]<- "///////////////////####////////////#";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 142, 38, Longitud(grafPaises[numPais,0]), 13);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "//#////////###############//////";
	grafPaises[numPais,1] <- "//#//ID:17/////##///////////////";
	grafPaises[numPais,2] <- "###/////////////##//////////////";
	grafPaises[numPais,3] <- "##Almirante/Brown############///";
	grafPaises[numPais,4] <- "/#//////////////////////////###/";
	grafPaises[numPais,5] <- "/#////////////////////////////##";
	grafPaises[numPais,6] <- "##/////////////////////////////#";
	grafPaises[numPais,7] <- "#///////////////////////////////";
	grafPaises[numPais,8] <- "#///////////////////////////////";
	grafPaises[numPais,9] <- "////////////////////////////////";
	grafPaises[numPais,10]<- "////////////////////////////////";
	grafPaises[numPais,11]<- "////////////////////////////////";
	grafPaises[numPais,12]<- "////////////////////////////////";
	grafPaises[numPais,13]<- "////////////////////////////////";
	grafPaises[numPais,14]<- "////////////////////////////////";
	grafPaises[numPais,15]<- "////////////////////////////////";
	grafPaises[numPais,16]<- "////////////////////////////////";
	grafPaises[numPais,17]<- "////////////////////////////////";
	grafPaises[numPais,18]<- "///////////////////////////////#";
	grafPaises[numPais,19]<- "##///////////////////////////###";
	grafPaises[numPais,20]<- "/######/////////////////////##  ";
	grafPaises[numPais,21]<- "//////##////////////////////#   ";
	grafPaises[numPais,22]<- "///////###########/////////##   ";
	grafPaises[numPais,23]<- "########         ###########    ";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 178, 26, Longitud(grafPaises[numPais,0]), 23);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "////////////////######//////////////////#";
	grafPaises[numPais,1] <- "##///////////####////#######////////////#";
	grafPaises[numPais,2] <- "/#############/////////////###//////////#";
	grafPaises[numPais,3] <- "/////////////////////////////#//////////#";
	grafPaises[numPais,4] <- "////ID:18////////////////////###////////#";
	grafPaises[numPais,5] <- "////Florencio/Varela///////////#////////#";
	grafPaises[numPais,6] <- "///////////////////////////////#////////#";
	grafPaises[numPais,7] <- "///////////////////////////////#////////#";
	grafPaises[numPais,8] <- "///////////////////////////////#////////#";
	grafPaises[numPais,9] <- "///////////////////////////////#////////#";
	grafPaises[numPais,10]<- "///////////////////////////////#////////#";
	grafPaises[numPais,11]<- "///////////////////////////////#////////#";
	grafPaises[numPais,12]<- "///////////////////////////////#////////#";
	grafPaises[numPais,13]<- "#//////////////////////////////#////////#";
	grafPaises[numPais,14]<- "##/////////////////////////////#////////#";
	grafPaises[numPais,15]<- "/#/////////////////////////////#////////#";
	grafPaises[numPais,16]<- "/#/////////////////////////////##///////#";
	grafPaises[numPais,17]<- "/#//////////////////////////////#///////#";
	grafPaises[numPais,18]<- "##//////////////////////////////###/////#";
	grafPaises[numPais,19]<- "#/////////////////////////////////##////#";
	grafPaises[numPais,20]<- "#//////////////////////////////////####/#";
	grafPaises[numPais,21]<- "######////////////////////////////////###";
	grafPaises[numPais,22]<- "/#   ##////////////////////////////////##";
	grafPaises[numPais,23]<- "/#    ###///////////###/////////////////#";
	grafPaises[numPais,24]<- "##      ############# #/////////////////#";
	grafPaises[numPais,25]<- "#                     #/////////////////#";
	grafPaises[numPais,26]<- "                    ###/////////////////#";
	grafPaises[numPais,27]<- "                    #///////////////////#";
	grafPaises[numPais,28]<- "                    ########////////////#";
	grafPaises[numPais,29]<- "                           ##///////////#";
	grafPaises[numPais,29]<- "                            #############";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 210, 19, Longitud(grafPaises[numPais,0]), 29);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "                 ############################";
	grafPaises[numPais,1] <- "               ###////////////ID:19/////////#";
	grafPaises[numPais,2] <- "            ####//////////////Berazategui///#";
	grafPaises[numPais,3] <- "#        ####//////////////////////////////##";
	grafPaises[numPais,4] <- "#      ###/////////////////////////////////# ";
	grafPaises[numPais,5] <- "#    ###///////////////////////////////////# ";
	grafPaises[numPais,6] <- "#   ##/////////////////////////////////////# ";
	grafPaises[numPais,7] <- "#####//////////////////////////////////////# ";
	grafPaises[numPais,8] <- "#/////////////////////////////////////////## ";
	grafPaises[numPais,9] <- "//////////////////////////////////////////#  ";
	grafPaises[numPais,10]<- "//////////////////////////////////////////#  ";
	grafPaises[numPais,11]<- "//////////////////////////////////////////#  ";
	grafPaises[numPais,12]<- "/////////////////////////////////////////##  ";
	grafPaises[numPais,13]<- "/////////////////////////////////////////#   ";
	grafPaises[numPais,14]<- "/////////////////////////////////////////#   ";
	grafPaises[numPais,15]<- "/////////////////////////////////////////#   ";
	grafPaises[numPais,16]<- "/////////////////////////////////////////#   ";
	grafPaises[numPais,17]<- "/////////////////////////////////////////#   ";
	grafPaises[numPais,18]<- "/////////////////////////////////////////#   ";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 209, 0, Longitud(grafPaises[numPais,0]), 18);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "        ########################";
	grafPaises[numPais,1] <- " ########//////////////////////#";
	grafPaises[numPais,2] <- "##///ID:20/////////////////////#";
	grafPaises[numPais,3] <- "/////Quilmes///////////////////#";
	grafPaises[numPais,4] <- "///////////////////////////////#";
	grafPaises[numPais,5] <- "//////////////////////////////##";
	grafPaises[numPais,6] <- "//////////////////////////////#/";
	grafPaises[numPais,7] <- "/////////////////////////////##/";
	grafPaises[numPais,8] <- "/////////////////////////////#//";
	grafPaises[numPais,9] <- "/////////////////////////////#//";
	grafPaises[numPais,10]<- "////////////////////////////##//";
	grafPaises[numPais,11]<- "////////////////////////////#///";
	grafPaises[numPais,12]<- "////////////////////////////#///";
	grafPaises[numPais,13]<- "///////////////////////////##///";
	grafPaises[numPais,14]<- "///////////////////////////#////";
	grafPaises[numPais,15]<- "///////////////////////////#////";
	grafPaises[numPais,16]<- "/////////////////////////####///";
	grafPaises[numPais,17]<- "////////////////////////##//####";
	grafPaises[numPais,18]<- "////////////////////////#///////";
	grafPaises[numPais,19]<- "///////////////////////##///////";
	grafPaises[numPais,20]<- "######//////////////////#///////";
	grafPaises[numPais,21]<- "//#//####///////////////##//////";
	grafPaises[numPais,22]<- "//#/////####/////////////#//////";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 178, 3, Longitud(grafPaises[numPais,0]), 22);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "   ######                       ";
	grafPaises[numPais,1] <- "   #////####                ####";
	grafPaises[numPais,2] <- "   #///////##################//#";
	grafPaises[numPais,3] <- "   #//ID:21//Avellaneda////////#";
	grafPaises[numPais,4] <- "   #///////////////////////////#";
	grafPaises[numPais,5] <- "   ##//////////////////////////#";
	grafPaises[numPais,6] <- "    ##/////////////////////////#";
	grafPaises[numPais,7] <- "     #/////////////////////////#";
	grafPaises[numPais,8] <- "     #/////////////////////////#";
	grafPaises[numPais,9] <- "   ###/////////////////////////#";
	grafPaises[numPais,10]<- "  ##///////////////////////////#";
	grafPaises[numPais,11]<- " ##////////////////////////////#";
	grafPaises[numPais,12]<- "##/////////////////////////////#";
	grafPaises[numPais,13]<- "#//////////////////////////////#";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 146, 3, Longitud(grafPaises[numPais,0]), 13);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "  ######################################";
	grafPaises[numPais,1] <- " ##////ID:22/////////////////////////##/";
	grafPaises[numPais,2] <- "##/////Lanus//////////////////////////#/";
	grafPaises[numPais,3] <- "#/////////////////////////////////////#/";
	grafPaises[numPais,4] <- "#/////////////////////////////////////#/";
	grafPaises[numPais,5] <- "#/////////////////////////////////////#/";
	grafPaises[numPais,6] <- "#/////////////////////////////////////##";
	grafPaises[numPais,7] <- "##//////////////////////////////////###/";
	grafPaises[numPais,8] <- " ##////////////////////////////////##///";
	grafPaises[numPais,9] <- "  ##########///////////////////////#////";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 138, 17, Longitud(grafPaises[numPais,0]), 9);
	
	numPais <- numPais+1;
	grafPaises[numPais,0] <- "#//////###########////////#######///";
	grafPaises[numPais,1] <- "#////ID:23////////#########/////////";
	grafPaises[numPais,2] <- "#////Lomas/de/Zamora////////////////";
	grafPaises[numPais,3] <- "#///////////////////////////////////";
	grafPaises[numPais,4] <- "#///////////////////////////////////";
	grafPaises[numPais,5] <- "#///////////////////////////////////";
	grafPaises[numPais,6] <- "#///////////////////////////////////";
	grafPaises[numPais,7] <- "#//////////////////////////////////#";
	grafPaises[numPais,8] <- "#/////////////////////////////////##";
	grafPaises[numPais,9] <- "#////////////////////////////////##/";
	grafPaises[numPais,10]<- "##///////////////////////////////#//";
	asignarPosicionesPais(posIniPaises, posFinPaises, numPais, 142, 27, Longitud(grafPaises[numPais,0]), 10);
FinFuncion

Funcion crearFichas(grafFichas)
	
	grafFichas[0, 0] <- "...@@@...";
	grafFichas[0, 1] <- ".@@   @@.";
	grafFichas[0, 2] <- "@@     @@";
	grafFichas[0, 3] <- ".@@   @@.";
	grafFichas[0, 4] <- "...@@@...";
	
	grafFichas[1, 0] <- "...@@@@@@";
	grafFichas[1, 1] <- "..@     @";
	grafFichas[1, 2] <- ".@     @.";
	grafFichas[1, 3] <- "@     @..";
	grafFichas[1, 4] <- "@@@@@@...";
	
	grafFichas[2, 0] <- "...@@@...";
	grafFichas[2, 1] <- "..@   @..";
	grafFichas[2, 2] <- ".@     @.";
	grafFichas[2, 3] <- "@@     @@";
	grafFichas[2, 4] <- "@@@@@@@@@";
	
	grafFichas[3, 0] <- "@@@@@@@@@";
	grafFichas[3, 1] <- "@       @";
	grafFichas[3, 2] <- "@       @";
	grafFichas[3, 3] <- "@       @";
	grafFichas[3, 4] <- "@@@@@@@@@";
FinFuncion

//################################################################################################## FUNCIONAMIENTO DEL JUEGO ##############################################################################################

//  BLNDAJE A LOS VALORES LITERALES INGRESADOS POR EL USUARIO 'S' o 'N' NORMLIZADO EN MAYUSCULAS.
SubProceso LeerRespuestaSN(res Por Referencia) 
	Definir temp Como Cadena 
	
	Repetir
		Leer temp
		res <- Mayusculas(temp) 
		
		// Corregido: Comillas dobles en las condiciones y en el mensaje de error.
		Si res <> "S" Y res <> "N" Entonces
			Escribir "ERROR: Ingrese S (Si) o N (No)."
		FinSi
	Hasta Que res = "S" O res = "N"
	
FinSubproceso

// BLINDAJE A LAS ENTRADAS DE VALORES NUMERICOS INGRESDOS POR LLES USUARIES (AHRRE)
SubProceso BlindajeEntradaNumerica(num Por Referencia) 
	Definir entrada Como Cadena
	num <- -1
	
	Repetir
		Leer entrada
		Si entrada = "0" Entonces
			num <- 0
		SiNo
			Si entrada = "1" Entonces
				num <- 1
			SiNo
				Si entrada = "2" Entonces
					num <- 2
				SiNo
					Si entrada = "3" Entonces
						num <- 3
					SiNo
						Si entrada = "4" Entonces
							num <- 4
						SiNo
							Si entrada = "5" Entonces
								num <- 5
							SiNo
								Si entrada = "6" Entonces
									num <- 6
								SiNo
									Si entrada = "7" Entonces
										num <- 7
									SiNo
										Si entrada = "8" Entonces
											num <- 8
										SiNo
											Si entrada = "9" Entonces
												num <- 9
											SiNo
												Si entrada = "10" Entonces
													num <- 10
												SiNo
													Si entrada = "11" Entonces
														num <- 11
													SiNo
														Si entrada = "12" Entonces
															num <- 12
														SiNo
															Si entrada = "13" Entonces
																num <- 13
															SiNo
																Si entrada = "14" Entonces
																	num <- 14
																SiNo
																	Si entrada = "15" Entonces
																		num <- 15
																	SiNo
																		Si entrada = "16" Entonces
																			num <- 16
																		SiNo
																			Si entrada = "17" Entonces
																				num <- 17
																			SiNo
																				Si entrada = "18" Entonces
																					num <- 18
																				SiNo
																					Si entrada = "19" Entonces
																						num <- 19
																					SiNo
																						Si entrada = "20" Entonces
																							num <- 20
																						SiNo
																							Si entrada = "21" Entonces
																								num <- 21
																							SiNo
																								Si entrada = "22" Entonces
																									num <- 22
																								SiNo
																									Si entrada = "23" Entonces
																										num <- 23
																									SiNo
																										Si entrada = "24" Entonces
																											num <- 24
																										SiNo
																											// ÚLTIMO SiNo: El valor no es válido. Mostramos el error.
																											Escribir "ERROR: Entrada inválida. Debe ser un número entre 0 y 24." 
																										FinSi
																									FinSi
																								FinSi
																							FinSi
																						FinSi
																					FinSi
																				FinSi
																			FinSi
																		FinSi
																	FinSi
																FinSi
															FinSi
														FinSi
													FinSi
												FinSi
											FinSi
										FinSi
									FinSi
								FinSi
							FinSi
						FinSi
					FinSi
				FinSi
			FinSi
		FinSi
	Hasta Que num > -1
	
FinSubProceso

// INGRESO DE LA CANTIDAD DE JUGADORES CON RUDIMENTO DE BLINDAJE INCORPORADO
// FUE EL PRIMER SUBPROCESO DEL CODIGO.
SubProceso LeerCantidadJugadores(cantidadJugadores Por Referencia)
	Definir entrada Como Cadena
	cantidadJugadores <- -1 
	Repetir
		Escribir "Ingrese cantidad de jugadores (2 a 4)."
		Leer entrada
		Si entrada = "2" Entonces
			cantidadJugadores <- 2
		SiNo
			Si entrada = "3" Entonces
				cantidadJugadores <- 3
			SiNo
				Si entrada = "4" Entonces
					cantidadJugadores <- 4
				SiNo
					Escribir "Entrada invalida, intente nuevamente."
				FinSi
			FinSi
		FinSi
	Hasta Que cantidadJugadores > -1
FinSubProceso

// MEZCLA LOS PARTIDOS USANDO EL ALGORITMO FISHER-YATES 
SubProceso MezclarPartidos(ordenPartidos Por Referencia, TAM Por Valor)
	Definir i, j, aux Como Entero
	// INICIALIZA EL ORDEN ORDENADO (VALGA LA REDUNDANCIA)
	Para i <- 0 Hasta TAM - 1
		ordenPartidos[i] <- i
	FinPara
	
	// ALGORITMO DE MEZCLA (PROPIAMENTE FISHER-YATES)
	Para i <- TAM - 1 Hasta 1 Con Paso -1
		j <- Azar(i + 1) // devuelve de 0 a i
		aux <- ordenPartidos[j]
		ordenPartidos[j] <- ordenPartidos[i]
		ordenPartidos[i] <- aux
	FinPara
FinSubProceso
// REPARTO DE LOS PARTIDOE ENTRE LOS JUGADORES (INGRESADOS POR USUARIO VALORES ENTRE DOS Y CUATRO)
SubProceso RepartirPartidos(cantidadJugadores, TAM, Duenio, ordenPartidos, grafMapa, posIniPaises, posFinPaises, grafFichas)
	Definir i, indiceJugador Como Entero
	indiceJugador <- 1
	Para i <- 0 Hasta TAM - 1
		Duenio[ordenPartidos[i]] <- indiceJugador
		
		asignarFichaAPais(grafMapa, posIniPaises, posFinPaises, grafFichas, ordenPartidos[i], indiceJugador-1, 1)
		
		indiceJugador <- indiceJugador + 1
		Si indiceJugador > cantidadJugadores Entonces
			indiceJugador <- 1
		FinSi
	FinPara
FinSubProceso
// ESTE NI ME AVUERDO SI SE USA EN EL LOOP PRINCIPAL PERO SE ENTIENDE LO QUE HACE Y SE QUE FUNCIONA
SubProceso MostrarReparto(CantidadJugadores,TAM, Partidos, Duenio)
	Definir i Como Entero
	
	Para i <- 0 Hasta TAM - 1
		Escribir "Partido: ", Partidos[i], " - Jugador: ", Duenio[i]
	FinPara
FinSubProceso

SubProceso MostrarPartidosJugador(jugadorActual Por Valor, Duenio Por Referencia, Partidos Por Referencia, cantidadDeTropas Por Referencia, TAM Por Valor)
	
	Definir i Como Entero
	
	Escribir "--- Partidos que puedes usar, Jugador ", jugadorActual, " ---"
	// Usamos un formato simple y espaciado manualmente para compatibilidad
	Escribir "ID | Partido                          | Tropas"
	Escribir "---|------------------------------------|-------"
	
	Para i <- 0 Hasta TAM - 1 Hacer
		// Si el jugador actual es el dueño
		Si Duenio[i] = jugadorActual Entonces
			// QUISE IMPRIMIR MAS COPADO PERO ASI FUNCIONO Y SI FUNCIONA NO SE TOCA
			Escribir i, " | ", Partidos[i], " | ", cantidadDeTropas[i]
			
		FinSi
	FinPara
	Escribir "---|------------------------------------|-------"
	
FinSubproceso

SubProceso InicializarTropasJugador(cantidadJugadores, tropasJugador Por Referencia)
	Definir i, totalTropas Como Entero
	// CALCULAR LA CANTIDAD DE TROPAS POR JUGADOR DEPENDIENDO DE LA CANTIDAD DE JUGADORES
	Segun cantidadJugadores Hacer
		2:
			totalTropas <- 50
		3:
			totalTropas <- 35
		4:
			totalTropas <- 30
		De Otro Modo:
			totalTropas <- 0 
	FinSegun
	// INICIALIZO EN CEROS EL ARREGLO DE CANTIDAD DE TROPAS PARA SALVAR EL BUG QUE OCASIONABA EL BLOQUE QUE HAY QUE BORRAR
	Para i <- 0 Hasta 3 
		tropasJugador[i] <- 0
	FinPara
	// ASIGNAR A CADA JUGADOR LA CANTIADD CORRESPONDIENTE DE TROPAS INICIAL
	Para i <- 0 Hasta cantidadJugadores -1 Hacer		
		// EN LA MARCHA VERIFICAR ACA EL TEMITA DE LOS INDICES CERO
		tropasJugador[i] <- totalTropas 
	FinPara
	
FinSubProceso

SubProceso asignarTropaBase(TAM, cantidadDeTropas Por Referencia)
	Definir i Como Entero
	Para i <- 0 Hasta TAM - 1 Hacer
		cantidadDeTropas[i] <- 1
	FinPara
FinSubProceso

SubProceso SincronizarTropasDisponibles(TAM, Duenio, cantidadDeTropas, tropasJugador Por Referencia)
    Definir i, idJugador, tropasEnMunicipio Como Entero
    Escribir "INFO: Sincronizando tropas disponibles con el mapa actual."
	
    Para i <- 0 Hasta TAM - 1
        // Verificamos que el partido tenga dueño válido (jugador 1 a 4)
        Si Duenio[i] >= 1 Y Duenio[i] <= 4 Entonces
            idJugador <- Duenio[i] - 1
            tropasEnMunicipio <- cantidadDeTropas[i]
            tropasJugador[idJugador] <- tropasJugador[idJugador] - tropasEnMunicipio
        SiNo
            Escribir "Advertencia: El partido ", i, " no tiene dueño asignado. No se descuenta tropas."
        FinSi
    FinPara
	
    Escribir "INFO: Sincronización completa. El pool disponible ahora refleja las tropas restantes."
FinSubproceso

SubProceso TirarDados(cantidadDados Por Valor, resultados Por Referencia)
	
	Definir i, j, aux, limiteOrdenamiento Como Entero
	limiteOrdenamiento <- cantidadDados - 1
	
	// INICIALIZACIÓN Y TIRA DE DADOS
    i <- 0
	Mientras i < cantidadDados Hacer
		// Azar(6) da 0 a 5. Se suma 1 para obtener de 1 a 6.
		resultados[i] <- Azar(6) + 1
        i <- i + 1
	FinMientras
	
	// PONER CEROS EN LOS DADOS QUE NO VAN A SER LEIDOS 
    i <- cantidadDados
	Mientras i <= 2 Hacer
		resultados[i] <- 0
        i <- i + 1
	FinMientras
	
	// ORDENAR LOS DADOS PARA LA COMPARACION (PROTEGIDO CONTRA SUBÍNDICE -1)
    Si cantidadDados >= 2 Entonces
		
        Para i <- 0 Hasta limiteOrdenamiento - 1
            Para j <- i + 1 Hasta limiteOrdenamiento
                Si resultados[i] < resultados[j] Entonces
                    // SWAPEO
                    aux <- resultados[i]
                    resultados[i] <- resultados[j]
                    resultados[j] <- aux
                FinSi
            FinPara
        FinPara
		
    FinSi 
	
FinSubproceso

SubProceso InicializarObjetivosMaestros(objetivosDescripcion Por Referencia, objetivosCodigo Por Referencia)
	Definir i Como Entero
	
	// INICIALIZACION EL VECTOR CON OBJETIVOS CUYO CODIGO ES EL INDICE
	Para i <- 0 Hasta 10
		objetivosCodigo[i] <- i
	FinPara
	
	// INICIALIZACION DE LAS DESCRIPCIONES PORQUE ASI TODO ES MAS CLARO
	objetivosDescripcion[0] <- "Conquistar 10 partidos del conurbano."
	objetivosDescripcion[1] <- "Controlar al menos 12 partidos."
	objetivosDescripcion[2] <- "Tener al menos 3 partidos con más de 5 tropas cada uno."
	objetivosDescripcion[3] <- "Eliminar a un jugador (quedarse con todos sus partidos)."
	objetivosDescripcion[4] <- "Conquistar 5 partidos consecutivos (adyacentes)."
	objetivosDescripcion[5] <- "Conquistar y mantener al menos 3 pares de partidos adyacentes."
	objetivosDescripcion[6] <- "Ganar 3 ataques exitosos en un mismo turno."
	objetivosDescripcion[7] <- "Tener al menos 20 tropas distribuidas en tus partidos."
	objetivosDescripcion[8] <- "Controlar exactamente 8 partidos al finalizar el turno."
	objetivosDescripcion[9] <- "Mantener una racha de no perder tropas durante 3 turnos consecutivos."
	objetivosDescripcion[10] <- "Tener al menos 2 partidos con 7 o más tropas cada uno."
	
FinSubproceso

SubProceso AsignarObjetivos(cantidadJugadores Por Referencia, objetivoSecreto Por Referencia, objetivosCodigo)
	Definir i, indiceAleatorio, codigoObjetivo Como Entero
	Definir objetivoEncontrado Como Logico
	Dimension objetivosAsignados[11]
	Para i <- 0 Hasta 10
		objetivosAsignados[i] <- -1
	FinPara
	Escribir "INFO: Adjudicando Objetivos Secretos..."
	Para i <- 0 Hasta cantidadJugadores - 1
		objetivoEncontrado <- Falso
		Mientras objetivoEncontrado = Falso Hacer
			indiceAleatorio <- Azar(11)
			Si objetivosAsignados[indiceAleatorio] = -1 Entonces
				codigoObjetivo <- objetivosCodigo[indiceAleatorio]
				objetivosAsignados[indiceAleatorio] <- codigoObjetivo
				objetivoEncontrado <- Verdadero
			FinSi
		FinMientras
		objetivoSecreto[i] <- codigoObjetivo
		Escribir "INFO: Jugador ", i + 1, " Objetivo asignado: Código ", codigoObjetivo
	FinPara
FinSubproceso

Funcion sonAdyacentes <- EsAdyacente(municipioA, municipioB, Adyacencias Por Referencia)
	
	Definir sonAdyacentes Como Logico
	
	sonAdyacentes <- Adyacencias[municipioA, municipioB]
	
FinFuncion

SubProceso ResolverCombate(atacanteIdx Por Valor, defensorIdx Por Valor, tropasAtacantes Por Valor, Duenio Por Referencia, cantidadDeTropas Por Referencia, atacanteID Por Valor, atacantesExitosos Por Referencia, jugadorEliminadoID Por Referencia, TAM Por Valor, Partidos Por referencia, perdioTropasTurno Por Referencia, RachaNoPerderTropas Por Referencia, grafMapa, posIniPaises, posFinPaises, grafFichas, altoMapa, anchoMapa)
    Definir tropasDefensoras, perdidasAtacante, perdidasDefensor, i, tropasAMover Como Entero
    Definir defensorID, maximoAMover Como Entero
    Definir movimientoValido Como Logico // AGREGADA COMO BANDRA PARA EL REPETIR
    Dimension dadosAtacante[3], dadosDefensor[3]
    perdidasAtacante <- 0
    perdidasDefensor <- 0
    
    // DETERMINAR TROPAS DEFENSORAS Y TIRAR DADOS
    Si cantidadDeTropas[defensorIdx] = 1 Entonces
        tropasDefensoras <- 1
    SiNo
        tropasDefensoras <- 2
    FinSi
    TirarDados(tropasAtacantes, dadosAtacante)
    TirarDados(tropasDefensoras, dadosDefensor)
    
    // CORRECCIÓN PARA EVITAR ERROR Subindice (3)
    Escribir "Dados Atacante (", tropasAtacantes, "): ", dadosAtacante[0]
    Si tropasAtacantes >= 2 Entonces
        Escribir Sin Saltar " - ", dadosAtacante[1]
    FinSi
    Si tropasAtacantes = 3 Entonces
        Escribir Sin Saltar " - ", dadosAtacante[2]
    FinSi
    Escribir ""
    Escribir "Dados Defensor (", tropasDefensoras, "): ", dadosDefensor[0]
    Si tropasDefensoras = 2 Entonces
        Escribir Sin Saltar " - ", dadosDefensor[1] // Solo imprime el segundo dado si existe
    FinSi
    Escribir ""
    
    // COMPARACIÓN DE DADOS Y CÁLCULO DE PÉRDIDAS
    // COMPARACION DEL DADO MAS ALTO
    Si dadosAtacante[0] > dadosDefensor[0] Entonces
        perdidasDefensor <- perdidasDefensor + 1
    SiNo
        perdidasAtacante <- perdidasAtacante + 1
    FinSi
    
    // COMPARACION DEL SEGUNDO DADO
    Si tropasAtacantes >= 2 Y tropasDefensoras = 2 Entonces
        Si dadosAtacante[1] > dadosDefensor[1] Entonces
            perdidasDefensor <- perdidasDefensor + 1
        SiNo
            perdidasAtacante <- perdidasAtacante + 1
        FinSi
    FinSi
    
    // APLICAR PÉRDIDAS
    cantidadDeTropas[atacanteIdx] <- cantidadDeTropas[atacanteIdx] - perdidasAtacante
    cantidadDeTropas[defensorIdx] <- cantidadDeTropas[defensorIdx] - perdidasDefensor
	
	asignarFichaAPais(grafMapa, posIniPaises, posFinPaises, grafFichas, atacanteIdx, Duenio[atacanteIdx]-1, cantidadDeTropas[atacanteIdx])
	asignarFichaAPais(grafMapa, posIniPaises, posFinPaises, grafFichas, defensorIdx, Duenio[defensorIdx]-1, cantidadDeTropas[defensorIdx])
	
	Borrar Pantalla
	dibujarMapa(grafMapa, altoMapa, anchoMapa);
	
    Escribir "Resultados: Atacante pierde ", perdidasAtacante, " tropas. Defensor pierde ", perdidasDefensor, " tropas."
    Escribir "Tropas restantes: Atacante (", cantidadDeTropas[atacanteIdx], "), Defensor (", cantidadDeTropas[defensorIdx], ")."
    
    // >>> LÓGICA DE RACHA AGREGADA <<< NECESARIA PARA OBJRTIVO DE RACHAS
    Si perdidasAtacante > 0 Entonces
        perdioTropasTurno <- Verdadero
    FinSi
    
    // 4. LÓGICA DE OCUPACIÓN (CONQUISTA)
    Si cantidadDeTropas[defensorIdx] <= 0 Entonces
		borrarFicha(grafMapa, posIniPaises, posFinPaises, defensorIdx);
		
		Borrar Pantalla
		dibujarMapa(grafMapa, altoMapa, anchoMapa);
        Escribir "¡CONQUISTA EXITOSA! El municipio ", Partidos[defensorIdx], " ha sido tomado."
        
        // REGISTRO DE OBJETIVOS
        atacantesExitosos <- atacantesExitosos + 1
        defensorIDComoEntero <- Duenio[defensorIdx]
        
        // CAMBIAR DUEÑO
        Duenio[defensorIdx] <- Duenio[atacanteIdx]
        
        // Verificar Eliminación (Objetivo 3)
        Si ContarPartidos(defensorIDComoEntero, Duenio, TAM) = 0 Entonces
            jugadorEliminadoID <- defensorIDComoEntero
            Escribir "¡¡JUGADOR ELIMINADO!! El Jugador ", defensorIDComoEntero, " ha sido removido del mapa."
        FinSi
        
        // MOVER TROPAS OBLIGATORIAS (Lógica Corregida)
        Escribir "Debes mover tropas para ocupar el municipio."
        Escribir "Tienes ", cantidadDeTropas[atacanteIdx], " tropas restantes en ", Partidos[atacanteIdx], "."
        
        // Calcular Máximo (debe dejar 1 tropa atrás)
        maximoAMover <- cantidadDeTropas[atacanteIdx] - 1
        Escribir "¿Cuántas tropas deseas mover? (Mínimo ", tropasAtacantes, ", Máximo ", maximoAMover, "):"
        
        Repetir
            Leer tropasAMover
            movimientoValido <- Verdadero // Asumimos válido al inicio
            
            // 1. Validar MÍNIMO OBLIGATORIO (dados usados)
            Si tropasAMover < tropasAtacantes Entonces
                Escribir "ERROR: Debes mover al menos ", tropasAtacantes, " tropas (la cantidad de dados usados)."
                movimientoValido <- Falso
            FinSi
            
            // 2. Validar MÁXIMO (debe dejar 1 atrás)
            Si movimientoValido Y tropasAMover > maximoAMover Entonces
                Escribir "ERROR: Solo puedes mover un máximo de ", maximoAMover, " tropas (debes dejar 1 en el origen)."
                movimientoValido <- Falso
            FinSi
            
            // 3. Validar Positivo (ya cubierto, pero por si acaso)
            Si movimientoValido Y tropasAMover <= 0 Entonces
                Escribir "ERROR: Debe mover al menos una tropa."
                movimientoValido <- Falso
            FinSi
            
            Si movimientoValido Entonces
                Escribir "Movimiento validado."
            FinSi
        Hasta Que movimientoValido = Verdadero
        
        // Aplicar el movimiento
        cantidadDeTropas[atacanteIdx] <- cantidadDeTropas[atacanteIdx] - tropasAMover
        cantidadDeTropas[defensorIdx] <- tropasAMover
		
		asignarFichaAPais(grafMapa, posIniPaises, posFinPaises, grafFichas, atacanteIdx, Duenio[atacanteIdx]-1, cantidadDeTropas[atacanteIdx])
		asignarFichaAPais(grafMapa, posIniPaises, posFinPaises, grafFichas, defensorIdx, Duenio[atacanteIdx]-1, cantidadDeTropas[defensorIdx])
		
		Borrar Pantalla
		dibujarMapa(grafMapa, altoMapa, anchoMapa);
		
        Escribir "Tropas movidas: ", tropasAMover, ". Restantes en ", Partidos[atacanteIdx], ": ", cantidadDeTropas[atacanteIdx], "."
    FinSi
	// --- ACTUALIZACIÓN DE RACHA DE NO PERDER TROPAS ---
	Si perdidasAtacante = 0 Entonces
		// CORRECCIÓN: Usar atacanteID, que es la variable local del ID del jugador.
		RachaNoPerderTropas[atacanteID - 1] <- RachaNoPerderTropas[atacanteID - 1] + 1
		Escribir "INFO: No perdiste tropas en este combate. Racha actual: ", RachaNoPerderTropas[atacanteID - 1]
	SiNo
		// CORRECCION: Usar atacanteID.
		RachaNoPerderTropas[atacanteID - 1] <- 0
		Escribir "INFO: Perdiste tropas. Racha reiniciada."
	FinSi
FinSubproceso

SubProceso RealizarAtaques(jugadorActual Por Valor, Duenio Por Referencia, cantidadDeTropas Por Referencia, Adyacencias Por Referencia, Partidos Por Referencia, TAM Por Valor, ataquesExitososTurno Por Referencia, jugadorEliminadoID Por Referencia, perdioTropasTurno Por Referencia, RachaNoPerderTropas Por Referencia, grafMapa, posIniPaises, posFinPaises, grafFichas, altoMapa, anchoMapa)
    Definir atacanteIdx, defensorIdx, tropasAtacantes, maxAtacar Como Entero
    Definir continuarAtacando Como Cadena
    Definir validoAtacante, validoDefensor Como Logico
	
    Escribir "--- COMIENZA FASE DE ATAQUE del Jugador ", jugadorActual, " ---"
    continuarAtacando <- "S"
	
    Mientras continuarAtacando = "S" Hacer
        // 1. LECTURA Y VALIDACIÓN DEL MUNICIPIO ATACANTE (ORIGEN)
        Repetir
			Escribir ""
			Repetir
				Escribir "Ingrese ID del municipio ATACANTE (debe ser tuyo y tener más de 1 tropa) [0 a 23]:"
				// LLAMADA AL BLINDAJE 
				BlindajeEntradaNumerica(atacanteIdx)
				
				Si(!hayEnemigosAdyacentes(jugadorActual, atacanteIdx, Duenio, Adyacencias, TAM)) Entonces
					Escribir "ERROR: Este partido no tiene enemigos adyacentes"
				FinSi
				
			Hasta Que(hayEnemigosAdyacentes(jugadorActual, atacanteIdx, Duenio, Adyacencias, TAM))
			//  MENSAJE DE INSTRUCCIÓN (Usando 23 en lugar de TAM-1)
			
			validoAtacante <- Verdadero // Asumimos que el número es válido en tipo (0-24)
			
			Si atacanteIdx < 0 O atacanteIdx >= TAM Entonces
				
				Escribir "ERROR: ID de municipio fuera de rango (0 a 23)."
				validoAtacante <- Falso
			FinSi
			
			Si validoAtacante Y Duenio[atacanteIdx] <> jugadorActual Entonces
				Escribir "ERROR: Ese municipio no te pertenece."
				validoAtacante <- Falso
			FinSi
			
			Si validoAtacante Y cantidadDeTropas[atacanteIdx] < 2 Entonces
				Escribir "ERROR: El municipio debe tener al menos 2 tropas para atacar."
				validoAtacante <- Falso
			FinSi
			
		Hasta Que validoAtacante = Verdadero
		
		// 2. LECTURA Y VALIDACIÓN DEL MUNICIPIO DEFENSOR (DESTINO) (Blindado)
		Repetir
			Escribir ""
			// 1. Mensaje de Instrucción (usando 23 para el usuario)
			Escribir "Ingrese ID del municipio DEFENSOR (adyacente y del enemigo) [0 a 23]:"
			
			// 2. LLAMADA AL BLINDAJE (Reemplaza el 'Leer defensorIdx' vulnerable)
			BlindajeEntradaNumerica(defensorIdx)
			
			validoDefensor <- Verdadero // Reiniciamos la bandera
			
			// VALIDACIÓN LÓGICA 
			// Chequeo de rango (Para rechazar el '24')
			Si defensorIdx < 0 O defensorIdx >= TAM Entonces
				Escribir "ERROR: ID de municipio defensor fuera de rango (0 a 23)."
				validoDefensor <- Falso
			FinSi
			
			// CHEQUEO DE PERTENENCIA, IMPOSIBILIDAD DE AUTOATAQUE PARA NO HACER OTRO ONCE DE SEPTIEMBRE
			Si validoDefensor Y Duenio[defensorIdx] = jugadorActual Entonces
				Escribir "ERROR: No puedes atacar tus propios municipios."
				validoDefensor <- Falso
			FinSi
			
			// CHEQUEO DE ADYACENCIA
			Si validoDefensor Y NO Adyacencias[atacanteIdx, defensorIdx] Entonces
				Escribir "ERROR: El municipio defensor no es adyacente al atacante."
				validoDefensor <- Falso
			FinSi
			
		Hasta Que validoDefensor = Verdadero
		
		// 3. ENTRADA Y VALIDACIÓN DE TROPAS ATACANTES (Blindado)
		maxAtacar <- 3
		// CALCULO DEL MAXIMO REAL DE TROPAS QUE PUEDE USAR (min(3, tropas_del_atacante - 1))
		Si cantidadDeTropas[atacanteIdx] - 1 < maxAtacar Entonces
			maxAtacar <- cantidadDeTropas[atacanteIdx] - 1
		FinSi
		
		Repetir
			Escribir ""
			Escribir "Ingrese la cantidad de tropas para atacar (1 a ", maxAtacar, "):"
			
			// LLAMADA AL BLINDAJE (
			BlindajeEntradaNumerica(tropasAtacantes)
			
			// VALIDANCIA DE RANGO
			Si tropasAtacantes < 1 O tropasAtacantes > maxAtacar Entonces
				Escribir "ERROR: Cantidad de tropas inválida o excede tus disponibles (Máx: ", maxAtacar, ")."
			FinSi
			
		Hasta Que tropasAtacantes >= 1 Y tropasAtacantes <= maxAtacar
		
        // 4. RESOLUCIÓN DE COMBATE
        ResolverCombate(atacanteIdx, defensorIdx, tropasAtacantes, Duenio, cantidadDeTropas, jugadorActual, ataquesExitososTurno, jugadorEliminadoID, TAM, Partidos, perdioTropasTurno, RachaNoPerderTropas, grafMapa, posIniPaises, posFinPaises, grafFichas, altoMapa, anchoMapa)
		
        // 5. PREGUNTAR POR MÁS ATAQUES
        Escribir "¿Deseas realizar otro ataque? (S/N):"
        LeerRespuestaSN(continuarAtacando) //ENTRADA BLINDADA ANTIMIKESILVA
		
		
    FinMientras
	
    Escribir "--- FIN DE FASE DE ATAQUE ---"
FinSubproceso

// FUNCION: SumarTropasJugador (Objetivo 7)
// Suma el total de tropas que tiene un jugador en todos sus partidos.

Funcion totalTropas <- SumarTropasJugador(jugadorActual Por Valor, Duenio Por Referencia, cantidadDeTropas Por Referencia, TAM Por Valor)
	
	Definir i, totalTropas Como Entero
	
	totalTropas <- 0
	
	Para i <- 0 Hasta TAM - 1 Hacer
		Si Duenio[i] = jugadorActual Entonces
			totalTropas <- totalTropas + cantidadDeTropas[i]
		FinSi
	FinPara
	
FinFuncion

// FUNCION: ContarPartidos (Objetivos 1 y 8)
// Cuenta el total de partidos que tiene un jugador.

Funcion cantPartidos <- ContarPartidos(jugadorActual Por Valor, Duenio Por Referencia, TAM Por Valor)
	
	Definir i, cantPartidos Como Entero
	
	cantPartidos <- 0
	
	Para i <- 0 Hasta TAM - 1 Hacer
		Si Duenio[i] = jugadorActual Entonces
			cantPartidos <- cantPartidos + 1
		FinSi
	FinPara
	
FinFuncion


// FUNCION: ContarPartidosConurbano (Objetivo 0)
// Cuenta los partidos que son del jugador Y que son parte del Conurbano.
Funcion cantConurbano <- ContarPartidosConurbano(jugadorActual Por Valor, Duenio Por Referencia, EsConurbano Por Referencia, TAM Por Valor)
	
	Definir i, cantConurbano Como Entero
	
	cantConurbano <- 0
	
	Para i <- 0 Hasta TAM - 1 Con Paso 1 Hacer
		Si Duenio[i] = jugadorActual Y EsConurbano[i] = Verdadero Entonces
			cantConurbano <- cantConurbano + 1
		FinSi
	FinPara
	
FinFuncion

// FUNCION: ContarPartidosConXTropas (Objetivos 2 y 10)
// Cuenta los partidos que son del jugador Y tienen un mínimo de tropas.

Funcion cantPartidosX <- ContarPartidosConXTropas(jugadorActual Por Valor, cantidadDeTropas Por Referencia, Duenio Por Referencia, minimoTropas Por Valor, TAM Por Valor)
	
	Definir i, cantPartidosX Como Entero
	
	cantPartidosX <- 0
	
	Para i <- 0 Hasta TAM - 1 Hacer
		Si Duenio[i] = jugadorActual Y cantidadDeTropas[i] >= minimoTropas Entonces
			cantPartidosX <- cantPartidosX + 1
		FinSi
	FinPara
	
FinFuncion

// Encuentra la cadena adyacente para ExisteCadenaAdyacente.

Funcion CadenaEncontrada <- BuscarCadenaRecursiva(jugadorActual Por Valor, Duenio Por Referencia, Adyacencias Por Referencia, partidoActual Por Valor, longitudRequerida Por Valor, longitudActual Por Valor, Visitados Por Referencia, TAM Por Valor)
	
	Definir j Como Entero
	Definir CadenaEncontrada Como Logico
	
	// Caso Base: La cadena se encontro
	Si longitudActual = longitudRequerida Entonces
		CadenaEncontrada <- Verdadero
	SiNo
        // Marcar el partido actual como visitado en esta rama
		Visitados[partidoActual] <- Verdadero 
		CadenaEncontrada <- Falso
		
		// Explorar Vecinos
		Para j <- 0 Hasta TAM - 1 Hacer 
			// Si son adyacentes Y le pertenece al jugador Y no fue visitado
			Si Adyacencias[partidoActual, j] = 1 Y Duenio[j] = jugadorActual Y Visitados[j] = Falso Entonces
				
				// Llamada recursiva
				Si BuscarCadenaRecursiva(jugadorActual, Duenio, Adyacencias, j, longitudRequerida, longitudActual + 1, Visitados, TAM) Entonces
					CadenaEncontrada <- Verdadero
					j <- TAM // Optimizacion: Rompe el ciclo
				FinSi
			FinSi
		FinPara
	FinSi
	
FinFuncion

// FUNCION: ExisteCadenaAdyacente (Objetivo 4)
// Inicia una busqueda DFS desde cada partido del jugador para encontrar la cadena.

Funcion HayCadena <- ExisteCadenaAdyacente(jugadorActual Por Valor, Duenio Por Referencia, Adyacencias Por Referencia, longitudRequerida Por Valor, TAM Por Valor)
	
	Definir i, j Como Entero
	Definir HayCadena Como Logico
    Definir Visitados Como Logico
    
    // Declaramos el arreglo local de visitados
    Dimension Visitados[TAM] 
	
	HayCadena <- Falso
	
	// Iteramos sobre todos los partidos
	Para i <- 0 Hasta TAM - 1 Hacer
        // Antes de cada busqueda DFS, reinicia el arreglo Visitados
        Para j <- 0 Hasta TAM - 1 Hacer
            Visitados[j] <- Falso
        FinPara
		
		// Si es nuestro partido, iniciamos la busqueda
		Si Duenio[i] = jugadorActual Entonces
			Si BuscarCadenaRecursiva(jugadorActual, Duenio, Adyacencias, i, longitudRequerida, 1, Visitados, TAM) Entonces
				HayCadena <- Verdadero
				i <- TAM // Optimizacion: Rompe el ciclo (encontro la cadena)
			FinSi
		FinSi
	FinPara
	
FinFuncion


// FUNCION: ContarParesAdyacentes (Objetivo 5)
// Cuenta pares de partidos adyacentes que son propiedad del jugador.
Funcion cantPares <- ContarParesAdyacentes(jugadorActual Por Valor, Duenio Por Referencia, Adyacencias Por Referencia, TAM Por Valor)
	
	Definir i, j, cantPares Como Entero
	
	cantPares <- 0
	
	// Iteramos sobre la mitad superior de la matriz para evitar contar A-B y B-A
	Para i <- 0 Hasta TAM - 1 Hacer
		Para j <- i + 1 Hasta TAM - 1 Hacer // Comienza en i+1 para evitar duplicados
			
			// Condicion: Ambos pertenecen al jugador Y son adyacentes
			Si Duenio[i] = jugadorActual Y Duenio[j] = jugadorActual Y Adyacencias[i, j] = 1 Entonces
				cantPares <- cantPares + 1
			FinSi
			
		FinPara
	FinPara
	
FinFuncion

Funcion ObjetivoCumplido <- VerificarObjetivoMaestro(jugadorActual Por Valor, codigoObjetivo Por Valor, Duenio Por Referencia, cantidadDeTropas Por Referencia, Adyacencias Por Referencia, EsConurbano Por Referencia, RachaNoPerderTropas Por Referencia, ataquesExitososTurno Por Valor, jugadorEliminadoID Por Valor, TAM Por Valor)
    Definir ObjetivoCumplido Como Logico
    ObjetivoCumplido <- Falso // INICIALMENTE NO ESTA CUMPLIDO
	
    Segun codigoObjetivo Hacer
        0: // Conquistar 10 partidos del conurbano.
            Si ContarPartidosConurbano(jugadorActual, Duenio, EsConurbano, TAM) >= 10 Entonces
                ObjetivoCumplido <- Verdadero
            FinSi
        1: // Controlar al menos 12 partidos (de cualquier tipo).
            Si ContarPartidos(jugadorActual, Duenio, TAM) >= 12 Entonces
                ObjetivoCumplido <- Verdadero
            FinSi
        2: // Tener al menos 3 partidos con más de 5 tropas cada uno.
            Si ContarPartidosConXTropas(jugadorActual, cantidadDeTropas, Duenio, 6, TAM) >= 3 Entonces
                ObjetivoCumplido <- Verdadero
            FinSi
        3: // Eliminar a un jugador (Se verifica externamente al eliminarlo)
            Escribir "AVISO: La verificación del Objetivo 3 (Eliminación) se realiza en el subproceso de combate."
        4: // Conquistar 5 partidos consecutivos (adyacentes).
            Si ExisteCadenaAdyacente(jugadorActual, Duenio, Adyacencias, 5, TAM) Entonces
                ObjetivoCumplido <- Verdadero
            FinSi
        5: // Conquistar y mantener al menos 3 pares de partidos adyacentes.
            Si ContarParesAdyacentes(jugadorActual, Duenio, Adyacencias, TAM) >= 3 Entonces
                ObjetivoCumplido <- Verdadero
            FinSi
		6: // Ganar 3 ataques exitosos en un mismo turno. (LÓGICA AÑADIDA)
			Si ataquesExitososTurno >= 3 Entonces
				ObjetivoCumplido <- Verdadero
			FinSi // Ganar 3 ataques exitosos en un mismo turno. (Se verifica externamente en el turno)
		
        7: // Tener al menos 20 tropas distribuidas en tus partidos.
            Si SumarTropasJugador(jugadorActual, Duenio, cantidadDeTropas, TAM) >= 20 Entonces
                ObjetivoCumplido <- Verdadero
            FinSi
        8: // Controlar EXACTAMENTE 8 partidos.
            Si ContarPartidos(jugadorActual, Duenio, TAM) = 8 Entonces
                ObjetivoCumplido <- Verdadero
            FinSi
        9: // Mantener una racha de no perder tropas durante 3 turnos consecutivos.
            Si RachaNoPerderTropas[jugadorActual - 1] >= 3 Entonces
                ObjetivoCumplido <- Verdadero
            FinSi
        10: // Tener al menos 2 partidos con 7 o más tropas cada uno.
            Si ContarPartidosConXTropas(jugadorActual, cantidadDeTropas, Duenio, 7, TAM) >= 2 Entonces
                ObjetivoCumplido <- Verdadero
            FinSi
        De Otro Modo:
            Escribir "ERROR: Código de objetivo no válido: ", codigoObjetivo
    FinSegun
FinFuncion


Funcion tropasExtra <- ObtenerTropas(jugadorActual Por Valor, Duenio Por Referencia, TAM Por Valor, cantidadDeTropas Por Referencia)
	//                                                                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ ¡ESTA MIERDA FALTABA!
	
	Definir cantPartidos, tropasExtra Como Entero
	
	// A. Contar Partidos
	cantPartidos <- ContarPartidos(jugadorActual, Duenio, TAM) 
	
	// B. Calcular Refuerzos (Territorios / 2)
	tropasExtra <- trunc(cantPartidos / 2)
	
	// C. Aplicar Mínimo (3 tropas)
	Si tropasExtra < 3 Entonces
		tropasExtra <- 3
	FinSi
	
FinFuncion

SubProceso FaseRefuerzos(jugadorActual Por Valor, Duenio Por Referencia, cantidadDeTropas Por Referencia, Partidos Por Referencia, TAM Por Valor, grafMapa, posIniPaises, posFinPaises, grafFichas, altoMapa, anchoMapa)
	
	Definir tropasARepartir, municipioAColocar, cantidadAColocar Como Entero
	Definir validoMunicipio Como Logico // <<-- ESTA DEFINICIÓN VA AQUÍ, AL INICIO
	
	// 1. Obtener tropas de refuerzo
	tropasARepartir <- ObtenerTropas(jugadorActual, Duenio, TAM, cantidadDeTropas) // Asumiendo que ObtenerTropas funciona
	Escribir "Ha obtenido ", tropasARepartir, " tropas de refuerzo."
	
	// 2. BUCLE PRINCIPAL DE COLOCACIÓN
	Mientras tropasARepartir > 0 Hacer
		
		// 2.1. LECTURA Y VALIDACIÓN DEL MUNICIPIO (Blindado)
		Repetir
			
			MostrarPartidosJugador(jugadorActual, Duenio, Partidos, cantidadDeTropas, TAM)
			Escribir "Tropas pendientes de colocar: ", tropasARepartir
			
			Escribir "" // Separador visual
			// Mensaje de Instrucción corregido para el usuario
			Escribir "Ingrese ID del municipio donde colocar tropas (0 a 23):"
			
			// LLAMADA AL BLINDAJE (Reemplaza el 'Leer municipioAColocar' vulnerable)
			BlindajeEntradaNumerica(municipioAColocar)
			
			validoMunicipio <- Verdadero // Reinicia la bandera
			
			// Validancia de rango (Rechaza el 24 que el Blindaje acepta)
			Si municipioAColocar < 0 O municipioAColocar >= TAM Entonces
				Escribir "ERROR: ID de municipio fuera de rango (0 a 23). Intente de nuevo."
				validoMunicipio <- Falso
			FinSi
			
			// Validancia que sea PROPIO
			Si validoMunicipio Y Duenio[municipioAColocar] <> jugadorActual Entonces
				Borrar Pantalla
				dibujarMapa(grafMapa, altoMapa, anchoMapa);
				
				Escribir "ERROR: Ese municipio no te pertenece. Intente de nuevo."
				validoMunicipio <- Falso
			FinSi
			
		Hasta Que validoMunicipio = Verdadero // Condición simple de salida
		
		// 2.2 LECTURA Y VALIDANCIA DE LA CANTIDAD (Blindado)
		Escribir "Ingrese la cantidad de tropas a colocar (Máx. ", tropasARepartir, "):"
		
		Repetir
			// 1. LLAMADA AL BLINDAJE (Reemplaza el 'Leer cantidadAColocar' vulnerable)
			BlindajeEntradaNumerica(cantidadAColocar)
			
			// 2. Validamos que sea POSITIVA Y que no EXCEDAN las que quedan
			Si cantidadAColocar <= 0 O cantidadAColocar > tropasARepartir Entonces
				Escribir "ERROR: Cantidad inválida. Debe ser entre 1 y ", tropasARepartir, " tropas. Intente de nuevo."
			FinSi
            
		Hasta Que cantidadAColocar >= 1 Y cantidadAColocar <= tropasARepartir
		
		
		// 2.3. APLICAR COLOCACIÓN
		cantidadDeTropas[municipioAColocar] <- cantidadDeTropas[municipioAColocar] + cantidadAColocar
		asignarFichaAPais(grafMapa, posIniPaises, posFinPaises, grafFichas, municipioAColocar, jugadorActual-1, cantidadDeTropas[municipioAColocar])
		tropasARepartir <- tropasARepartir - cantidadAColocar // <--- ESTA RESTA DEBE SER CERO PARA SALIR
		
		Borrar Pantalla
		dibujarMapa(grafMapa, altoMapa, anchoMapa)
		
		Escribir "Se colocaron ", cantidadAColocar, " tropas en ", Partidos[municipioAColocar], "."
		
	FinMientras // Cierra el bucle principal cuando tropasARepartir = 0
	
	Borrar Pantalla
	dibujarMapa(grafMapa, altoMapa, anchoMapa)
	
	Escribir "Todas las tropas de refuerzo han sido colocadas."
FinSubproceso

SubProceso FaseReagrupamiento(jugadorActual Por Valor, Duenio Por Referencia, cantidadDeTropas Por Referencia, Adyacencias Por Referencia, Partidos Por Referencia, TAM Por Valor, grafMapa, posIniPaises, posFinPaises, grafFichas)
	
	Definir origenIdx, destinoIdx, tropasAMover Como Entero
	Definir hacerReagrupamiento Como Cadena
	Definir reagrupamientoRealizado Como Logico
	Definir validoOrigen, validoDestino Como Logico // Banderas para las validaciones
	
	reagrupamientoRealizado <- Falso
	
	Escribir "--- FASE DE REAGRUPAMIENTO ---"
	Escribir "¿Desea mover tropas entre municipios adyacentes? (S/N):"
	LeerRespuestaSN(hacerReagrupamiento)
	
	Si hacerReagrupamiento = "S" Entonces
		
		MostrarPartidosJugador(jugadorActual, Duenio, Partidos, cantidadDeTropas, TAM)
		
		Repetir // Bucle principal de reintento de reagrupamiento completo
			
			Escribir "--------------------------------------------"
			
			// 1. BLINDAJE Y VALIDACIÓN DEL MUNICIPIO DE ORIGEN
			Repetir
				Escribir "Ingrese el ID del municipio de ORIGEN (tuyo, con más de 1 tropa) [0 a 23]:"
				BlindajeEntradaNumerica(origenIdx)
				
				validoOrigen <- Verdadero
				
				// 1.1 Validancia de rango (para rechazar el '24')
				Si origenIdx < 0 O origenIdx >= TAM Entonces
					Escribir "ERROR: ID de municipio fuera de rango (0 a 23)."
					validoOrigen <- Falso
				FinSi
				
				// 1.2 Debe ser territorio propio
				Si validoOrigen Y Duenio[origenIdx] <> jugadorActual Entonces
					Escribir "ERROR: Ese municipio no te pertenece."
					validoOrigen <- Falso
				FinSi
				
				// 1.3 Debe tener mas de 1 tropa para dejar 1
				Si validoOrigen Y cantidadDeTropas[origenIdx] < 2 Entonces
					Escribir "ERROR: Debes tener al menos 2 tropas para poder mover una."
					validoOrigen <- Falso
				FinSi
				
			Hasta Que validoOrigen = Verdadero
			
			// 2. BLINDAJE Y VALIDACION DEL MUNICIPIO DE DESTINO
			Repetir
				Escribir "Ingrese el ID del municipio de DESTINO (debe ser adyacente y tuyo) [0 a 23]:"
				BlindajeEntradaNumerica(destinoIdx)
				
				validoDestino <- Verdadero
				
				// 2.1 Validancia de rango (para rechazar el '24')
				Si destinoIdx < 0 O destinoIdx >= TAM Entonces
					Escribir "ERROR: ID de municipio fuera de rango (0 a 23)."
					validoDestino <- Falso
				FinSi
				
				// 2.2. Debe ser territorio propio
				Si validoDestino Y Duenio[destinoIdx] <> jugadorActual Entonces
					Escribir "ERROR: El destino debe ser un municipio propio."
					validoDestino <- Falso
				FinSi
				
				// 2.3. Deben ser adyacentes
				Si validoDestino Y EsAdyacente(origenIdx, destinoIdx, Adyacencias) = Falso Entonces
					Escribir "ERROR: Los municipios no son adyacentes."
					validoDestino <- Falso
				FinSi
				
			Hasta Que validoDestino = Verdadero
			
			// 3. BLINDAJE Y VALIDACIÓN DE LA CANTIDAD A MOVER
			Escribir "¿Cuántas tropas desea mover? (Máximo ", cantidadDeTropas[origenIdx] - 1, "):"			
			// Hacemos el bucle de validancia aquí
			Repetir
				BlindajeEntradaNumerica(tropasAMover) // BLINDAMOS la entrada
				
				// Validancia que sea un número positivo y no exceda el límite
				Si tropasAMover <= 0 Entonces
					Escribir "ERROR: Debe mover al menos una tropa."
				SiNo 
					// Validancia que no viole la regla de dejar una tropa atrás
					Si cantidadDeTropas[origenIdx] - tropasAMover < 1 Entonces
						Escribir "ERROR: Debes dejar al menos una tropa en el municipio de origen. Máx: ", cantidadDeTropas[origenIdx] - 1, "."
					SiNo
						// Si pasa la última validacion, el movimiento es exitoso
						reagrupamientoRealizado <- Verdadero
					FinSi 
				FinSi 
				
			Hasta Que reagrupamientoRealizado = Verdadero
			
			// Si el reagrupamiento fue exitoso, se ejecuta el movimiento.
			Si reagrupamientoRealizado Entonces
				cantidadDeTropas[origenIdx] <- cantidadDeTropas[origenIdx] - tropasAMover
				cantidadDeTropas[destinoIdx] <- cantidadDeTropas[destinoIdx] + tropasAMover
				
				asignarFichaAPais(grafMapa, posIniPaises, posFinPaises, grafFichas, origenIdx, Duenio[origenIdx]-1, cantidadDeTropas[origenIdx])
				asignarFichaAPais(grafMapa, posIniPaises, posFinPaises, grafFichas, destinoIdx, Duenio[destinoIdx]-1, cantidadDeTropas[destinoIdx])
				Escribir "Movimiento exitoso: ", tropasAMover, " tropas movidas de ", Partidos[origenIdx], " a ", Partidos[destinoIdx], "."
			FinSi
			
		Hasta Que reagrupamientoRealizado = Verdadero
		
	FinSi // FinSi de la verificación "hacerReagrupamiento = 'S'"
	
FinSubproceso

Funcion existe <- hayEnemigosAdyacentes(jugador, partidoActual, Duenio, Adyacencias, TAM)
	Definir existe Como Logico
	Definir i Como Entero
	
	i <- 0
	existe <- Falso
	
	Mientras i < TAM Y !existe Hacer
		Si(Adyacencias[partidoActual, i] Y Duenio[i] <> jugador) Entonces
			existe <- Verdadero
		FinSi
		i <- i+1
	FinMientras
	
FinFuncion

//################################################################################################## FUNCION PRINCIPAL ##############################################################################################

Algoritmo Conurban_TEG
	
	// ==============================================
	// DEFINICIÓN DE VARIABLES Y ESTRUCTURAS DE DATOS 
	// ==============================================
	TAM <- 24
	
	Definir i, j, k, cantidadJugadores, ANCHO_MAPA, ALTO_MAPA, posIniPaises, posFinPaises, numPais Como Entero;
	Definir grafMapa Como Caracter;
	Definir grafPaises, grafFichas Como Cadena;
	Dimension Partidos[TAM]
	Dimension Duenio[TAM]
	Dimension cantidadDeTropas[TAM]
	Dimension Adyacencias[TAM, TAM]
	Dimension objetivosDescripcion[11]
	Dimension ordenPartidos[TAM]
	Dimension tropasJugador[4]
	Dimension RachaNoPerderTropas[4]
	Dimension objetivosCodigo[11] 
	Dimension objetivoSecreto[4]
	Dimension EsConurbano[TAM] // Necesaria para la verificación de Objetivos

	ANCHO_MAPA <- 253;
	ALTO_MAPA <- 75;
	Dimension grafMapa[ALTO_MAPA, ANCHO_MAPA], grafPaises[TAM, ALTO_MAPA], posIniPaises[TAM, 2], posFinPaises[TAM, 2], grafFichas[4, 5];
	
	// Variables de Estado del Bucle
	Definir juegoTerminado, perdioTropasTurno Como Logico
	Definir turnoActual, jugadorActual, jugadorIdx Como Entero
	Definir ataquesExitososTurno, jugadorEliminadoID Como Entero
	
	// CARGA DE DATOS MAESTROS
	// --- NOMBRES DE PARTIDOS ---
	// Partidos[0] <- "Almirante Brown"
	Partidos[0] <- "San Fernando"
	Partidos[1] <- "Tigre"
	Partidos[2] <- "Malvinas Argentinas"
	Partidos[3] <- "Jose C Paz"
	Partidos[4] <- "San Miguel"
	Partidos[5] <- "Vicente Lopez"
	Partidos[6] <- "San Isidro"
	Partidos[7] <- "General San Martin"
	Partidos[8] <- "Tres de Febrero"
	Partidos[9] <- "Moreno"
	Partidos[10] <- "Merlo"
	Partidos[11] <- "Hurlingham"
	Partidos[12] <- "Ituzaingo"
	Partidos[13] <- "Moron"
	Partidos[14] <- "La Matanza"
	Partidos[15] <- "Ezeiza"
	Partidos[16] <- "E. Echeverria"
	Partidos[17] <- "Almirante Brown"
	Partidos[18] <- "Florencio Varela"
	Partidos[19] <- "Berazategui"
	Partidos[20] <- "Quilmes"
	Partidos[21] <- "Avellaneda"
	Partidos[22] <- "Lanus"
	Partidos[23] <- "Lomas de Zamora"
	
	// --- ADYACENCIAS ---
	// 1 Inicializar toda la matriz en Falso
	Para i <- 0 Hasta TAM - 1
		Para j <- 0 Hasta TAM - 1
			Adyacencias[i, j] <- Falso
		FinPara
	FinPara
	
	inicializarMatrizEnteros(posIniPaises, TAM, 2);
	inicializarMatrizEnteros(posFinPaises, TAM, 2);
	
	// REASIGNACION A VERDADERO POR CASO ESPECIFICO
	// Alte. Brown
	Adyacencias[17,16] <- Verdadero
	Adyacencias[17,18] <- Verdadero
	Adyacencias[17,20] <- Verdadero
	Adyacencias[17,23] <- Verdadero
	// Avellaneda
	Adyacencias[21,20] <- Verdadero
	Adyacencias[21,22] <- Verdadero
	// Berazategui
	Adyacencias[19,18] <- Verdadero
	Adyacencias[19,20] <- Verdadero
	// Esteban Echeverria
	Adyacencias[16,14] <- Verdadero
	Adyacencias[16,15] <- Verdadero
	Adyacencias[16,17] <- Verdadero
	Adyacencias[16,23] <- Verdadero
	// Ezeiza
	Adyacencias[15,14] <- Verdadero
	Adyacencias[15,16] <- Verdadero
	// Florencio Varela (No Randazzo eh!!!)
	Adyacencias[18,17] <- Verdadero
	Adyacencias[18,19] <- Verdadero
	Adyacencias[18,20] <- Verdadero
	// General San Martin
	Adyacencias[7,1] <- Verdadero
	Adyacencias[7,4] <- Verdadero
	Adyacencias[7,5] <- Verdadero
	Adyacencias[7,6] <- Verdadero
	Adyacencias[7,8] <- Verdadero
	// Hurlingham
	Adyacencias[11,4] <- Verdadero
	Adyacencias[11,8] <- Verdadero
	Adyacencias[11,12] <- Verdadero
	Adyacencias[11,13] <- Verdadero
	// Ituzaingo
	Adyacencias[12,4] <- Verdadero
	Adyacencias[12,9] <- Verdadero
	Adyacencias[12,10] <- Verdadero
	Adyacencias[12,11] <- Verdadero
	Adyacencias[12,13] <- Verdadero
	// Jose C Paz
	Adyacencias[3,2] <- Verdadero
	Adyacencias[3,4] <- Verdadero
	Adyacencias[3,9] <- Verdadero
	// La Matanza
	Adyacencias[14, 8] <- Verdadero
	Adyacencias[14, 10] <- Verdadero
	Adyacencias[14, 13] <- Verdadero
	Adyacencias[14, 15] <- Verdadero
	Adyacencias[14, 16] <- Verdadero
	Adyacencias[14, 23] <- Verdadero
	// Lanus
	Adyacencias[22, 20] <- Verdadero
	Adyacencias[22, 21] <- Verdadero
	Adyacencias[22, 23] <- Verdadero
	// Lomas de Zamora
	Adyacencias[23,14] <- Verdadero
	Adyacencias[23,16] <- Verdadero
	Adyacencias[23,17] <- Verdadero
	Adyacencias[23,20] <- Verdadero
	Adyacencias[23,22] <- Verdadero
	// Malvinas Argentinas
	Adyacencias[2,1] <- Verdadero
	Adyacencias[2,3] <- Verdadero
	Adyacencias[2,4] <- Verdadero
	// Merlo
	Adyacencias[10,9] <- Verdadero
	Adyacencias[10,12] <- Verdadero
	Adyacencias[10,13] <- Verdadero
	Adyacencias[10,14] <- Verdadero
	// Moreno
	Adyacencias[9,3] <- Verdadero
	Adyacencias[9,4] <- Verdadero
	Adyacencias[9,12] <- Verdadero
	Adyacencias[9,10] <- Verdadero
	// Moron
	Adyacencias[13,8] <- Verdadero
	Adyacencias[13,10] <- Verdadero
	Adyacencias[13,11] <- Verdadero
	Adyacencias[13,12] <- Verdadero
	Adyacencias[13,14] <- Verdadero
	// Quilmes
	Adyacencias[20,17] <- Verdadero
	Adyacencias[20,18] <- Verdadero
	Adyacencias[20,19] <- Verdadero
	Adyacencias[20,21] <- Verdadero
	Adyacencias[20,22] <- Verdadero
	Adyacencias[20,23] <- Verdadero
	// San Fernando
	Adyacencias[0,1] <- Verdadero
	Adyacencias[0,6] <- Verdadero
	// San Isidro
	Adyacencias[6,0] <- Verdadero
	Adyacencias[6,1] <- Verdadero
	Adyacencias[6,5] <- Verdadero
	Adyacencias[6,7] <- Verdadero
	// San Miguel
	Adyacencias[4,1] <- Verdadero
	Adyacencias[4,2] <- Verdadero
	Adyacencias[4,3] <- Verdadero
	Adyacencias[4,7] <- Verdadero
	Adyacencias[4,8] <- Verdadero
	Adyacencias[4,9] <- Verdadero
	Adyacencias[4,11] <- Verdadero
	Adyacencias[4,12] <- Verdadero
	// Tigre
	Adyacencias[1,0] <- Verdadero
	Adyacencias[1,2] <- Verdadero
	Adyacencias[1,4] <- Verdadero
	Adyacencias[1,7] <- Verdadero
	Adyacencias[1,6] <- Verdadero
	// Tres de Febrero
	Adyacencias[8,4] <- Verdadero
	Adyacencias[8,7] <- Verdadero
	Adyacencias[8,11] <- Verdadero
	Adyacencias[8,13] <- Verdadero
	Adyacencias[8,14] <- Verdadero
	// Vicente Lopez
	Adyacencias[5,6] <- Verdadero
	Adyacencias[5,7] <- Verdadero
	
	// --- CARGA DE ES CONURBANO ---
	Para i <- 0 Hasta TAM - 1
		EsConurbano[i] <- Verdadero // Asume que todos tus 24 partidos son del conurbano
	FinPara
	
	// FASE 1: INICIALIZACIÓN DEL JUEGO

	Escribir "--- INICIALIZACIÓN DEL JUEGO ---"
	
	// 0 CREACION DEL MAPA GRAFICO
	crearPaises(grafPaises, posIniPaises, posFinPaises);
	crearFichas(grafFichas);
	crearMapa(grafMapa, ALTO_MAPA, ANCHO_MAPA, grafPaises, posIniPaises, posFinPaises, TAM);
	
	// 1 LECTURA DE JUGADORES Y SETEO DE TROPAS
	LeerCantidadJugadores(cantidadJugadores)
	InicializarTropasJugador(cantidadJugadores, tropasJugador) // Inicializa el pool de tropas disponibles
	
	// 2 REPARTO DE TROPAS
	MezclarPartidos(ordenPartidos, TAM)
	RepartirPartidos(cantidadJugadores, TAM, Duenio, ordenPartidos, grafMapa, posIniPaises, posFinPaises, grafFichas)
	
	// 3 INICIALIZACION DE TROPAS BASE
	asignarTropaBase(TAM, cantidadDeTropas) // Pone 1 tropa en cada partido
	
	// 4 OBJETIVOS Y RACHA
	InicializarObjetivosMaestros(objetivosDescripcion, objetivosCodigo)
	AsignarObjetivos(cantidadJugadores, objetivoSecreto, objetivosCodigo)
	
	Para i <- 0 Hasta 3 // Inicializar Racha (si pierden tropas en combate, se rompe, se usa para Obj. 9)
		RachaNoPerderTropas[i] <- 0
	FinPara
	
	// 5. Inicio del Bucle
	juegoTerminado <- Falso
	turnoActual <- 1
	
	// FASE 2: BUCLE PRINCIPAL DEL JUEGO
	Mientras juegoTerminado = Falso Hacer
		
		Escribir "=========================================================="
		Escribir "           COMIENZA TURNO ", turnoActual
		Escribir "=========================================================="
		
		Para jugadorIdx <- 0 Hasta cantidadJugadores - 1 Hacer // jugadorIdx: 0, 1, 2, 3
			
			jugadorActual <- jugadorIdx + 1 // ID del jugador: 1, 2, 3, 4 (Usado en Duenio)
			
			// Si un jugador aún tiene territorios, juega
			Si ContarPartidos(jugadorActual, Duenio, TAM) > 0 Entonces
				dibujarMapa(grafMapa, ALTO_MAPA, ANCHO_MAPA);
				
				Escribir "--- INICIA TURNO del Jugador ", jugadorActual, " (Objetivo ", objetivoSecreto[jugadorIdx], ") ---"
				
				// --- CONFIGURACIÓN DE ESTADO PARA EL TURNO ---
				ataquesExitososTurno <- 0
				jugadorEliminadoID <- 0
				
				// FASE DE REFUERZOS Y COLOCACIÓN
				FaseRefuerzos(jugadorActual, Duenio, cantidadDeTropas, Partidos, TAM, grafMapa, posIniPaises, posFinPaises, grafFichas, ALTO_MAPA, ANCHO_MAPA)
				
				// FASE DE ATAQUE
				Escribir "FASE DE ATAQUE..."
				
				perdioTropasTurno <- Falso
				
				RealizarAtaques(jugadorActual, Duenio, cantidadDeTropas, Adyacencias, Partidos, TAM, ataquesExitososTurno, jugadorEliminadoID, perdioTropasTurno, RachaNoPerderTropas, grafMapa, posIniPaises, posFinPaises, grafFichas, ALTO_MAPA, ANCHO_MAPA)
				// FASE DE REAGRUPAMIENTO (Movimiento final)
				Escribir "FASE DE REAGRUPAMIENTO..."
				FaseReagrupamiento(jugadorActual, Duenio, cantidadDeTropas, Adyacencias, Partidos, TAM, grafMapa, posIniPaises, posFinPaises, grafFichas)
				
				//  VERIFICACIÓN DE FIN DE JUEGO
				Si VerificarObjetivoMaestro(jugadorActual, objetivoSecreto[jugadorIdx], Duenio, cantidadDeTropas, Adyacencias, EsConurbano, RachaNoPerderTropas, ataquesExitososTurno, jugadorEliminadoID, TAM) Entonces
					Escribir "¡¡VICTORIA!! El Jugador ", jugadorActual, " ha cumplido su objetivo secreto."
					juegoTerminado <- Verdadero
					jugadorIdx <- cantidadJugadores // Romper el bucle de jugadores
				FinSi
				
			FinSi // FinSi de verificación de jugador activo
			
		FinPara // Fin del bucle de jugadores
		
		turnoActual <- turnoActual + 1
		
	FinMientras // Fin del bucle principal
	
	Escribir "=========================================================="
	Escribir "FIN DEL JUEGO"
	Escribir "El ganador es el Jugador ", jugadorActual, "."
	
FinAlgoritmo