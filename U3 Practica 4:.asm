; Materia: Lenguajes de Interfaces
; Alumno: Felix Heredia Abel
; Horario: 10:00 - 11:00
; Docente: JOSE LUIS MEDINA JIMENEZ
; Descripcion: Utiliza procedimientos y el registro ESP
; para acceder a los valores almacenados en la pila,
; mostrando su contenido en formato hexadecimal.
INCLUDE Irvine32.inc

.data


.code
main PROC 
	mov eax,[esp]
	call WriteHEx
	call Crlf
	call procUno
	exit
main ENDP
	
procUno PROC
	mov eax, [esp]
	call WriteHex
	call Crlf
	call procDos
	
	ret
procUno ENDP

procDos PROC
	mov eax, [esp]
	call WriteHex
	call Crlf
	ret
procDos ENDP

END main
