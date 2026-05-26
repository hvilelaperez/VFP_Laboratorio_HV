*************************************
***DEFINICION PARA AMBIENTE DE RED***
*************************************
*SET OPTIMIZE ON
*SET SYSMENU OFF

SET EXCLUSIVE OFF && PERMITE QUE UNA TABLA ABIERTA EN UNA RED SE PUEDA COMPARTIR
&& Y MODIFICAR POR CUALQUIER USUARIO DE LA RED.
SET MULTILOCKS ON && PARA QUE SE PUEDAN BLOQUEAR MAS DE UN REGISTRO.
SET DELETE ON     && PARA QUE LOS REGISTROS MARCADOS NO SE VISUALICEN.
SET REFRESH TO 5  && REFRESCAMIENTO CADA 5 SEGUNDOS EN UNA VENTANA EXAMINAR ABIERTA con BROWSE
&& CHANGE o EDIT.
SET SAFETY OFF

SET REPROCESS TO 5 SECONDS && SI DESPUES DE 5 SEGUNDOS NO PUEDE ACTUALIZARLO FOX MANDA UN ERROR.
*********************************
SET TALK OFF      && DESACTIVA LA VISUALIZACION DE RESULTADOS DE LOS COMANDOS
SET CENTURY ON    && 4 DIGITOS PARA EL AÑO
SET DATE DMY      && FORMATO DE FECHA DIA/MES/AÑO
SET ANSI ON       && LA CADENA MAS CORTA SE RELLENARA CON LOS ESPACIOS EN BLANCO NECESARIOS
&& PARA IGUALAR A LA LONGITUD DE LA CADENA MAS LARGA. ("TOMMY"<>"TOM  ")
SET ESCAPE OFF    && DESACTIVA LA TECLA ESC
SET NEAR OFF      && COLOCA EL PUNTERO DE REGISTRO AL FINAL DE LA TABLA, EN CASO DE
&& QUE UNA BUSQUEDA DE REGISTRO MEDIANTE FIND O SEEK NO TENGA EXITO.
SET NOTIFY ON     && CONECTA LA VISUALIZACION DE MENSAJES DEL SISTEMA
*****************************************************
_SCREEN.CAPTION="SISTEMA DE LABORATORIO SQMLAB V 2.0"
_SCREEN.WINDOWSTATE=2
_SCREEN.MINBUTTON=.T.
_SCREEN.MAXBUTTON=.T.
_SCREEN.CLOSABLE=.F.
*************************************************************************
CLOSE ALL
CLEAR ALL
*************************************************************************
PUBLIC m.PCFOLDERSTYLE, LGMAQUINA, GAMYARRAY, CPATHPC14
PUBLIC pcIP, LCRUTA

**DV.17.06.26************************************************************
*ON ERROR DO ERRHAND WITH ERROR( ), MESSAGE( ), MESSAGE(1), SYS(16), LINENO( )
**DV.17.03.20************************************************************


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

*!*	** DO ProcesoEncriptado WITH "sqm.key","tisqm","e"
*!*	**tisqm** - Encriptado
*!*	&&tisqm&& - Desemcridtado
*!*	*************************************************************************
*!*	pcIP = LeerFileIni("sqm.key", "[LOCATION]", "IP", "localhost")
*!*	pcIP = LeerFileIni("sqm.key", "[SANISIDRO]", "IP", "localhost")
*!*	pcIP = LeerFileIni("sqm.key", "[LINCE]", "IP", "localhost")
*!*	pcIP = LeerFileIni("sqm.key", "[SANPEDRITO]", "IP", "localhost")
*!*	pcIP = LeerFileIni("sqm.key", "[LOCALHOST]", "IP", "localhost")
*!*	*************************************************************************
*!*	*SET STEP ON

DO FORM FORMPRINCIPAL.SCX
READ EVENTS   && INICIA EL PROCESAMIENTO DE EVENTOS
*************************************************************************
CLOSE ALL
CLEAR ALL
*************************************************************************
RELEASE ALL EXTENDED  && LIBERA DE LA MEMORIA TODAS LAS VARIABLES Y MATRICES Y TODAS
&& LAS VARIABLES PUBLICAS
SET SYSMENU TO DEFAULT

*************************************************************************

PROCEDURE LeerFileIni
	PARAMETERS pArchivo, pTitulo, pVariable,pValor

	IF !FILE(pArchivo)
		lnTarget=FCREATE(pArchivo)
		FWRITE(lnTarget,"tisqm")
	ELSE
		lnTarget=FOPEN(pArchivo,150)
	ENDIF

	IF USED("curINI")
		USE IN curINI
	ENDIF
	CREATE CURSOR curINI (campo c(150))
	*APPEND FROM pArchivo SDF

	SELECT curINI

	DO WHILE NOT FEOF(lnTarget)
		lcLinea = LEFT(FGETS(lnTarget),10)
		APPEND BLANK
		REPLACE campo WITH lcLinea
	ENDDO

	GO TOP
	LOCATE FOR UPPER(campo) = UPPER(pTitulo)
	IF !FOUND()
		APPEND BLANK
		REPLACE campo WITH UPPER(pTitulo)
	ENDIF
	GO TOP
	LOCATE FOR UPPER(campo) = UPPER(ALLTRIM(pVariable)+"="+ALLTRIM(pValor))
	IF !FOUND()
		APPEND BLANK
		REPLACE campo WITH UPPER(ALLTRIM(pVariable)+"="+ALLTRIM(pValor))
	ENDIF

	=FCLOSE(lnTarget)

	COPY TO "&pArchivo" TYPE SDF

	*[LOCATION]
	*IP=localhost
	*[SANISIDRO]
	*IP=localhost

ENDPROC

*/* Procedimiento: detectar Errores y Almacenar en Errores.txt
PROCEDURE ERRHAND
	PARAMETER MERROR, MESS, MESS1, MPROG, MLINENO
	MSGEXIT =	"Sistema Laboratorio " + CHR(13) +;
		"Número de error  : " + LTRIM(STR(MERROR))+ CHR(13)+ ;
		"Mensaje de error : " + MESS+CHR(13)+;
		"Línea de error   : " + MESS1+CHR(13)+;
		"Núm Línea error  : " + LTRIM(STR(MLINENO))+CHR(13)+;
		"Prog. con error  : " + MPROG

	#DEFINE LF_CR CHR(10)+CHR(13)
	#DEFINE TABU CHR(9)
	LOCAL STRBODY
	STRBODY=MSGEXIT
	*************************************************************************
	*DO outlooco WITH 'dvilela@sociedadquimica.com.pe',msgEXIT,'Revisar en Sistema'
	*STRBODY="Este mail ha sido enviado automáticamente, por favor no responder a este remitente"
	********************
	TRY
		LOCAL LCSCHEMA, LOCONFIG, LOMSG, LOERROR, LCERR
		LCERR = ""
		LCSCHEMA = "http://schemas.microsoft.com/cdo/configuration/"
		LOCONFIG = CREATEOBJECT("CDO.Configuration")
		WITH LOCONFIG.FIELDS
			.ITEM(LCSCHEMA + "smtpserver") = "smtp.gmail.com"
			.ITEM(LCSCHEMA + "smtpserverport") = 465 && ó 587
			.ITEM(LCSCHEMA + "sendusing") = 2
			.ITEM(LCSCHEMA + "smtpauthenticate") = .T.
			.ITEM(LCSCHEMA + "smtpusessl") = .T.
			.ITEM(LCSCHEMA + "sendusername") = "automailer@sociedadquimica.com.pe"
			.ITEM(LCSCHEMA + "sendpassword") = "robot123"
			.UPDATE
		ENDWITH

		*LOMSG = CREATEOBJECT ("CDO.Message")

		*WITH LOMSG
		*	.CONFIGURATION = LOCONFIG
		*	.FROM = "automailer@sociedadquimica.com.pe (SQM.Sistemas)"
		*	.TO = "dvilela@sociedadquimica.com.pe"
		*	.SUBJECT = "MAIL ERROR : Aviso de error en Sistema de Laboratorio"
		*	.TEXTBODY = STRBODY
		*	.SEND()
		*ENDWITH
	CATCH TO LOERROR
		LCERR = [Error: ] + STR(LOERROR.ERRORNO) + CHR(13) + ;
			[Linea: ] + STR(LOERROR.LINENO) + CHR(13) + ;
			[Mensaje: ] + LOERROR.MESSAGE
	FINALLY
		RELEASE LOCONFIG, LOMSG
		STORE .NULL. TO LOCONFIG, LOMSG
		IF EMPTY(LCERR)
			*MESSAGEBOX("El mensaje se envió con éxito", 64, "Aviso")
		ELSE
			MESSAGEBOX(LCERR, 16 , "Error")
		ENDIF
	ENDTRY

	LNANSWER = MESSAGEBOX(MSGEXIT,0+48,"El Error ya esta Registrado, en breve el area de sistemas atendera el problema.")

	READ EVENTS   && INICIA EL PROCESAMIENTO DE EVENTOS
	**************************
	*CLOSE ALL
	*CLEAR ALL
	CANCEL
	********************
	RELEASE ALL EXTENDED  && LIBERA DE LA MEMORIA TODAS LAS VARIABLES Y MATRICES Y TODAS
	CLEAR ALL

	&& LAS VARIABLES PUBLICAS
	SET SYSMENU TO DEFAULT


ENDPROC



*---------------------------------------------
* Función que encripta una cadena
* Parámetros:
*    tcCadena - Cadena a encriptar
*    tcLlave - Llave para encriptar (Debe ser la misma para Desencriptar)
*    tlSinDesencripta - .F. para proceso que se puede usar Desencripta
*       Los textos encriptados con este tlSinDesencripta en .T. no se pueden
*       desencriptar, ya que el mecanismo de encriptamiento utilizado
*       produce perdida de informacion que impide la inversion del proceso
* Retorno: Caracter (el doble de largo que el texto pasado)
*---------------------------------------------
FUNCTION Encripta(tcCadena, tcLlave, tlSinDesencripta)
	LOCAL lc, ln, lcRet
	LOCAL lnClaveMul, lnClaveXor
	IF EMPTY(tcLlave)
		tcLlave = ""
	ENDIF
	=GetClaves(tcLlave,@lnClaveMul,@lnClaveXor)
	lcRet = ""
	lc = tcCadena
	DO WHILE LEN(lc) > 0
		ln = BITXOR(ASC(lc)*(lnClaveMul+1),lnClaveXor)
		IF tlSinDesencripta
			*-- Encripta de modo que no se puede desencriptar
			ln = BITAND(ln+(ln%256)*17+INT(ln/256)*135+ ;
				INT(ln/256)*(ln%256),65535)
		ENDIF
		lcRet = lcRet+BINTOC(ln-32768,2)
		lnClaveMul = BITAND(lnClaveMul+59,0xFF)
		lnClaveXor = BITAND(BITNOT(lnClaveXor),0xFFFF)
		lc = IIF(LEN(lc) > 1,SUBS(lc,2),"")
	ENDDO
	RETURN lcRet
ENDFUNC

*---------------------------------------------
* Función que desencripta una cadena encriptada
* Parámetros:
*    tcCadena - Cadena a desencriptar
*    tcLlave - Llave para desencriptar (Debe ser la misma de Encriptar)
* Retorno: Caracter (la mitad de largo que el texto pasado)
*---------------------------------------------
FUNCTION Desencripta(tcCadena, tcLlave)
	LOCAL lc, ln, lcRet, lnByte
	LOCAL lnClaveMul, lnClaveXor
	IF EMPTY(tcLlave)
		tcLlave = ""
	ENDIF
	=GetClaves(tcLlave, @lnClaveMul, @lnClaveXor)
	lcRet = ""
	FOR ln = 1 TO LEN(tcCadena)-1 STEP 2
		lnByte = BITXOR(CTOBIN(SUBS(tcCadena, ln,2))+ ;
			32768,lnClaveXor)/(lnClaveMul+1)
		lnClaveMul = BITAND(lnClaveMul+59, 0xFF)
		lnClaveXor = BITAND(BITNOT(lnClaveXor), 0xFFFF)
		lcRet = lcRet+CHR(IIF(BETWEEN(lnByte,0,255),lnByte,0))
	ENDFOR
	RETURN lcRet
ENDFUNC

*---------------------------------------------
* Función usada por Encripta y Desencripta
*---------------------------------------------
FUNCTION GetClaves(tcLlave, tnClaveMul, tnClaveXor)
	LOCAL lc, ln
	lc = ALLTRIM(LOWER(tcLlave))
	tnClaveMul = 31
	tnClaveXor = 3131
	DO WHILE NOT EMPTY(lc)
		tnClaveMul = BITXOR(tnClaveMul,ASC(lc))
		tnClaveXor = BITAND((tnClaveXor+1)*(ASC(lc)+1),0xFFFF)
		lc = IIF(LEN(lc) > 1,SUBS(lc,2),"")
	ENDDO
ENDFUNC

*---------------------------------------------
* Función para obtener el nombre del mes en español
*---------------------------------------------
FUNCTION cmonth_es(tdFecha)
	LOCAL arMES(12)
	arMES(1)  = "Enero"
	arMES(2)  = "Febrero"
	arMES(3)  = "Marzo"
	arMES(4)  = "Abril"
	arMES(5)  = "Mayo"
	arMES(6)  = "Junio"
	arMES(7)  = "Julio"
	arMES(8)  = "Agosto"
	arMES(9)  = "Setiembre"
	arMES(10) = "Octubre"
	arMES(11) = "Noviembre"
	arMES(12) = "Diciembre"
	RETURN arMES(MONTH(tdFecha))
ENDFUNC
