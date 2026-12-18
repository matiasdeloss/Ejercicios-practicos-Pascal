program ej2;
const
MAX_ALUMNOS= 10;
type
TipoAlumno = record
    nombre: String[30];
    dni: LongInt;
    nota: Real;
end;
TipoListaAlumnos = Array [1..MAX_ALUMNOS] of TipoAlumno;
var
alumnos: TipoListaAlumnos;
contador: integer;
dni: LongInt;
i: integer;
dni_buscado : integer;
encontrado : Boolean;
nueva_nota: integer;
begin
contador:= 0;

Write('Ingrese su dni: ');
ReadLn(dni);

while (dni <> 0) and (contador < MAX_ALUMNOS) do
    begin
    contador:= contador+1;
    alumnos[contador].dni:= dni;
    Write('Ingrese su nombre: ');
    ReadLn(alumnos[contador].nombre);
    Write('Ingrese su nota: ');
    ReadLn(alumnos[contador].nota);

    if contador < MAX_ALUMNOS then
    begin
      Write('Ingrese su dni (0 para salir): ');
      ReadLn(dni);
    end;

    end;

    if contador = 0 then
      Write('No se ingresaron alumnos')
      else
      begin
        WriteLn('Ingresa el dni a buscar: ');
        readln(dni_buscado);

        i:= 1;
        encontrado := false;
        while (i <= contador) and (not encontrado) do
        begin
          if alumnos[i].dni = dni_buscado then
            encontrado := True
            else
            i:=i+1;
        end;
    if encontrado= true then
        begin
      Write(alumnos[i].nombre);
      write(alumnos[i].nota:0:2);

      WriteLn('Ingresale la nueva nota: ');
      readln(nueva_nota);
      alumnos[i].nota := nueva_nota;
              end
      else
        Write('No esta registrado ese dni');

    end;

for i:= 1 to contador do
    begin
    WriteLn('Alumno: ',alumnos[i].nombre);
    WriteLn('Nota: ',alumnos[i].nota:0:2);
    end;
   

end.