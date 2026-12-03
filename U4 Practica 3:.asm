; Materia: Lenguajes de Interfaces
; Alumno: Felix Heredia Abel
; Horario: 10:00 - 11:00
; Docente: JOSE LUIS MEDINA JIMENEZ
; Descripcion: Detecta las unidades de almacenamiento
; disponibles en el sistema mediante la funcion
; GetLogicalDrives, mostrando sus letras en consola
; y permitiendo actualizar la lista al presionar una tecla.
DETECCION USB
INCLUDE Irvine32.inc
GetLogicalDrives PROTO STDCALL

.data
    Titulo   BYTE "Unidades disponibles", 0
    Aviso    BYTE "Conecte o retire una usb y presione una tecla", 0
    ErrorMsg BYTE "No hay nada we", 0
    Salir    BYTE "Presione ESC para terminar", 0
    Unidad   BYTE "A:\", 0
    mascara  DWORD ?

.code
Main PROC
Actualizar:
    call Clrscr

    mov edx, OFFSET Titulo
    call WriteString
    call Crlf

    INVOKE GetLogicalDrives
    cmp eax, 0
    je Errorlectura

    mov mascara, eax
    mov Unidad, 'A'

Revisar:
    test mascara, 1
    jz Siguiente

    mov edx, OFFSET Unidad
    call WriteString
    call Crlf

Siguiente:
    shr mascara, 1
    inc Unidad

    cmp Unidad, 'Z'
    jbe Revisar

    jmp Esperar

Errorlectura:
    mov edx, OFFSET ErrorMsg
    call WriteString
    call Crlf

Esperar:
    mov edx, OFFSET Aviso
    call WriteString
    call Crlf

    mov edx, OFFSET Salir
    call WriteString
    call Crlf

    call ReadChar

    cmp al, 27
    jne Actualizar

    exit
Main ENDP
END Main