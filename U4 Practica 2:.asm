; Materia: Lenguajes de Interfaces
; Alumno: Felix Heredia Abel
; Horario: 10:00 - 11:00
; Docente: JOSE LUIS MEDINA JIMENEZ
; Descripcion: Modifica la posicion y el color del texto
; en la consola mediante instrucciones para establecer
; colores, limpiar la pantalla y ubicar mensajes en
; coordenadas especificas.
POSICION Y COLOR 
Include Irvine 32.inc

.data
Aviso BYTE "presione una tecla para continuar ",0
Msg_inicoo BYTE "ABCD",0
reemplazo BYTE "XY",0
.code
Main PROC

   ;Color a la consola y texto inicial
   Mov eax , green+(blue*16)
   Call SetTextColor
   Call Clrscr

   Mov edx , OFFSET Aviso
   Call WriteString 
   Call ReadChar
  
   Mov dl,67
   Mod de,76
   Call Gotoxy

   Mov edx , OFFSET Msg_inicoo
   Call WriteString 
   Call ReadChar

   Mov dl,68
   Mod de,76
   Call Gotoxy

   Mov edx , OFFSET reemplazo
   Call WriteString 
   Call ReadChar

  Mov eax , red+(black*16)
   Call SetTextColor
   Call Clrscr
   exit
Main ENDP

END main