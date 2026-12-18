program ej1;

const
CANTIDAD_ALUMNOS = 3;
type
TipoAlumno = record
    dni: LongInt;
    nombre: String[30];
    nota: real;
end;
TipoListaAlumnos= array[1..CANTIDAD_ALUMNOS] of TipoAlumno;
var
alumnos: TipoListaAlumnos;
i: integer;
nota_general : real;
promedio: real;

begin
nota_general:= 0;

for i:= 1 to CANTIDAD_ALUMNOS do
    begin
    Write('Ingrese el nombre: ');
    readln(alumnos[i].nombre);
    Write('Ingrese DNI: ');
    ReadLn(alumnos[i].dni);
    Write('Ingrese su nota: ');
    ReadLn(alumnos[i].nota);
    end;

for i:= 1 to CANTIDAD_ALUMNOS do
    begin
        Writeln('Alumno: ',alumnos[i].nombre);
        Write('DNI: ',alumnos[i].dni);
        Write('Nota: ',alumnos[i].nota:0:2);
        WriteLn;

        nota_general := nota_general + alumnos[i].nota;
        promedio := nota_general / CANTIDAD_ALUMNOS;
    end;
          WriteLn('Promedio de notas: ',promedio:0:2);

end.