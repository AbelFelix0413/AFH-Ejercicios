; Materia: Lenguajes de Interfaces
; Alumno: Felix Heredia Abel
; Horario: 10:00 - 11:00
; Docente: JOSE LUIS MEDINA JIMENEZ
; Descripcion: Implementa programacion hibrida mediante la
; combinacion de lenguaje C y ensamblador para realizar
; una operacion de suma y mostrar el resultado en consola.
PROGRAMACION HIBRIDA
INCLUDE Irvine32.inc
option casemap:none
.data


.code
Sumar PROC PUBLIC primero:SDWORD , segundo:SDWORD

mov eax, primero
add eax, segundo

ret

Sumar ENDP
END

parte de c

#include <stdio.h>

//Establecer el procedimeinto de la operacion suma de ensamblador

int _stdcall Sumar(int primero, int segundo);

int main(void)
{
	int primero = 30;
	int segundo = -25;

	int resultado = Sumar(primero, segundo);

	printf("Resultado : %d", resultado);

	return 0;

}

