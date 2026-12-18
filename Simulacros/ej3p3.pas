program ej3p3;
const
MAXIMO = 4;
type
DatoEmpleado = record
    legajo: integer;
    nombre: string[30];
    sueldo: real;
    end;
ListaEmpleado = array [1..MAXIMO] of DatoEmpleado;
var 
empleado : ListaEmpleado;
encontrado : Boolean;
i, contador : integer;
legajo_buscado : integer;
begin
for i:= 1 to MAXIMO do
    begin
    Write('Ingrese el legajo de un empleado: ');
    readln(empleado[i].legajo);
    Write('Ingrese su nombre: ');
    readln(empleado[i].nombre);
    Write('Ingrese su sueldo: ');
    ReadLn(empleado[i].sueldo);
    end;

{legajo a buscar}
encontrado := false;
Write('legajo a buscar: ');
readln(legajo_buscado);
i := 1;
while (i <= MAXIMO) and ( encontrado = false) do
    begin
    if legajo_buscado = empleado[i].legajo then
        encontrado := true
        else
        i := i+1;
    end;
if encontrado = true then
    begin
    Writeln('Nombre: ',empleado[i].nombre);
    empleado[i].sueldo := empleado[i].sueldo + (empleado[i].sueldo * 10 / 100);
    WriteLn('Sueldo: ', empleado[i].sueldo:0:2);
    end;

end.