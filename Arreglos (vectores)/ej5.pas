program ej5;

const
CANT_ALUMNOS = 5;

type
VectorNombre = array [1.. CANT_ALUMNOS] of String;
VectorNota = array [1.. CANT_ALUMNOS] of Real;

var

i: Integer;
nombre: VectorNombre;
nota : VectorNota;
aprobados: Integer;
promedio : real;
AlumnosAprobados: VectorNombre;
NotaMasAlta: Real;
NombreMejor: String;

begin
aprobados:= 0;
promedio:= 0.00;
NotaMasAlta:= 0;

    for i := 1 to CANT_ALUMNOS do
        begin
            Write(i, ' -Ingrese el nombre del alumno: ');
            ReadLn(nombre[i]);
            Write(i, ' -Ingrese su nota: ');
            ReadLn(nota[i]);

            if nota[i] >= 6 then
                begin
                    aprobados := aprobados +1;
                    AlumnosAprobados[aprobados] := nombre[i];
                end;

            promedio := promedio + nota[i];

            if nota[i] > NotaMasAlta then
                begin
                NotaMasAlta:= nota[i];
                NombreMejor:= nombre[i];
                end;

        end;
    promedio := promedio / CANT_ALUMNOS;


WriteLn('La cantidad de aprobados es: ',aprobados);
for i:= 1 to aprobados do
    Writeln(AlumnosAprobados[i]);

WriteLn('El promedio del curso es: ',promedio:0:2);
WriteLn('La nota mas alta fue: ',NotaMasAlta:0:2);
WriteLn('Fue la nota de: ',NombreMejor);
end.