SET EXCLUSIVE OFF && PERMITE QUE UNA TABLA ABIERTA EN UNA RED SE PUEDA COMPARTIR
SET MULTILOCKS ON && PARA QUE SE PUEDAN BLOQUEAR MAS DE UN REGISTRO.
SET DELETE ON     && PARA QUE LOS REGISTROS MARCADOS NO SE VISUALICEN.
SET REFRESH TO 5  && REFRESCAMIENTO CADA 5 SEGUNDOS EN UNA VENTANA EXAMINAR ABIERTA con BROWSE
SET SAFETY OFF

SET REPROCESS TO 5 SECONDS && SI DESPUES DE 5 SEGUNDOS NO PUEDE ACTUALIZARLO FOX MANDA UN ERROR.
*********************************
SET TALK OFF      && DESACTIVA LA VISUALIZACION DE RESULTADOS DE LOS COMANDOS
SET CENTURY ON    && 4 DIGITOS PARA EL AÑO
SET DATE DMY      && FORMATO DE FECHA DIA/MES/AÑO
SET ANSI ON       && LA CADENA MAS CORTA SE RELLENARA CON LOS ESPACIOS EN BLANCO NECESARIOS
SET ESCAPE OFF    && DESACTIVA LA TECLA ESC
SET NEAR OFF      && COLOCA EL PUNTERO DE REGISTRO AL FINAL DE LA TABLA, EN CASO DE
SET NOTIFY ON     && CONECTA LA VISUALIZACION DE MENSAJES DEL SISTEMA
*************************************************************************
*CLOSE ALL
*CLEAR ALL
*************************************************************************
PUBLIC CPATHPC14, LCRUTA

LOCAL LCSYS16, LCPROGRAM
LCSYS16 = SYS(16)
LCPROGRAM = SUBSTR(LCSYS16,AT(":", LCSYS16) - 1)
LCRUTA = STRTRAN(LEFT(LCPROGRAM, RAT("\", LCPROGRAM)),"\PROGS","")

PUBLIC LCPATH
*************************************************************************
**SISTEMAS # Administrator
**DV.17.03.20************************************************************
SET DEFAULT TO [&lcRuta]
LCPATH = LCRUTA
CPATHPC00 = LCRUTA

CPATHPC10 = m.LCPATH + "Dibujos\"
CPATHPC11 = m.LCPATH + "Formularios\"
CPATHPC12 = m.LCPATH + "Informes\"
CPATHPC13 = m.LCPATH + "INFORMESSANPEDRITO\"
CPATHPC14 = m.LCPATH + "wkhtmltopdf\"

**DV.17.03.20************************************************************
LCPATHGENERAL = CPATHPC00 +";"+ CPATHPC10 +";"+ CPATHPC11 +";"+ CPATHPC12 +";"+ CPATHPC13 +";" + CPATHPC14 + ";"
m.LCPATH  = LCPATHGENERAL
SET PATH TO (m.LCPATH)

PUBLIC LOGO1,I,VOPCIONES,VUSUARIO,VFECHAC,VANULADO,VFECHAC2,lcStringCnxRemoto,conexionsanisidro,LCADENA2,LOCALR, lcStringLBTRemoto 
**********************

**
LOCALR=2
**

IF LOCALR=2 && LINCE
	conexionsanisidro = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=192.168.1.179;" + ;
		"PORT=3306;" + ;
		"UID=sqmsistemas;" + ;
		"PWD=t1s9m.2712;" + ;
		"DATABASE=sqmdata;" + ;
		"OPTIONS=0;"

	lcStringCnxRemoto = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=192.168.10.100;" + ;
		"PORT=3306;" + ;
		"UID=sqmsistemas;" + ;
		"PWD=t1s9m.2712;" + ;
		"DATABASE=laboratorio;" + ;
		"OPTIONS=0;"
	
	lcStringLBTRemoto = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=192.168.10.100;" + ;
		"PORT=3306;" + ;
		"UID=sqmsistemas;" + ;
		"PWD=t1s9m.2712;" + ;
		"DATABASE=laboratorio;" + ;
		"OPTIONS=0;"

ENDIF
*************************
IF LOCALR=1 && SAN ISIDRO
	conexionsanisidro = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=192.168.1.179;" + ;
		"PORT=3306;" + ;
		"UID=sqmsistemas;" + ;
		"PWD=t1s9m.2712;" + ;
		"DATABASE=sqmdata;" + ;
		"OPTIONS=0;"
	
	lcStringCnxRemoto = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=192.168.10.100;" + ;
		"PORT=3306;" + ;
		"UID=sqmsistemas;" + ;
		"PWD=t1s9m.2712;" + ;
		"DATABASE=laboratorio;" + ;
		"OPTIONS=0;"
	
	lcStringLBTRemoto = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=192.168.10.100;" + ;
		"PORT=3306;" + ;
		"UID=sqmsistemas;" + ;
		"PWD=t1s9m.2712;" + ;
		"DATABASE=laboratorio;" + ;
		"OPTIONS=0;"

ENDIF
************************
IF LOCALR=3 && SAN PEDRITO
	conexionsanisidro = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=192.168.1.179;" + ;
		"PORT=3306;" + ;
		"UID=sqmsistemas;" + ;
		"PWD=t1s9m.2712;" + ;
		"DATABASE=sqmdata;" + ;
		"OPTIONS=0;"
	lcStringCnxRemoto = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=192.168.10.100;" + ;
		"PORT=3306;" + ;
		"UID=sqmsistemas;" + ;
		"PWD=t1s9m.2712;" + ;
		"DATABASE=laboratorio;" + ;
		"OPTIONS=0;"
	lcStringLBTRemoto = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=192.168.10.100;" + ;
		"PORT=3306;" + ;
		"UID=sqmsistemas;" + ;
		"PWD=t1s9m.2712;" + ;
		"DATABASE=laboratorio;" + ;
		"OPTIONS=0;"
ENDIF
*************

IF LOCALR=4 && LOCALHOST
	conexionsanisidro = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=localhost;" + ;
		"PORT=3306;" + ;
		"UID=root;" + ;
		"PWD=987654321;" + ;
		"DATABASE=sqmdata;" + ;
		"OPTIONS=0;"

	lcStringCnxRemoto = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=localhost;" + ;
		"PORT=3306;" + ;
		"UID=root;" + ;
		"PWD=987654321;" + ;
		"DATABASE=laboratorio;" + ;
		"OPTIONS=0;"

	lcStringLBTRemoto = "DRIVER={MySQL ODBC 3.51 Driver};" + ;
		"SERVER=localhost;" + ;
		"PORT=3306;" + ;
		"UID=root;" + ;
		"PWD=987654321;" + ;
		"DATABASE=laboratorio;" + ;
		"OPTIONS=0;"
ENDIF
VOPCIONES= ' '
VUSUARIO = ''
