program ej1;
{$H-}

type
DatoAlumno = record
    dni: LongInt;
    nombre: String[30];
    nota: Real;
end;

TarchivoAlumnos = file of DatoAlumno;
var
archivo: TarchivoAlumnos;
alumno: DatoAlumno;

begin
Assign(archivo, 'alumnos.dat');
rewrite(archivo);

Write('Ingrese DNI (0 para salir): ');
ReadLn(alumno.dni);

contador:= 0;
while alumno.dni <> 0 do
begin
    write('Ingrese el nombre: ');
    readln(alumno.nombre);
    write('Ingrese nota: ');
    readln(alumno.nota);

    write(archivo,alumno);
    Write('Ingrese DNI (0 para salir): ');
    readln(alumno.dni);
    contador:= contador+1;
end;
close(archivo);

Reset(archivo);
while not Eof(archivo) do
  begin
    read(archivo,alumno);

    WriteLn('DNI: ',alumno.dni,' -Nombre: ',alumno.nombre,' -Nota: ',alumno.nota:0:2);
    end;
    Close(archivo);

    if contador > 0 then
        
end.