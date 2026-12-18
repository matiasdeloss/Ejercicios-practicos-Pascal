program ej6;

var
archivo : text;
tareas: string;
contador: integer;
begin
Assign(archivo, 'tareas.txt');
Rewrite(archivo);

Write('Ingresa una tarea: ');
ReadLn(tareas);

while tareas <> 'fin' do
    begin
    WriteLn(archivo, tareas);
    Write('Ingrese una tarea: ("fin" para salir): ');
    Readln(tareas);
    end;
close(archivo);

Append(archivo);
    Write('Ingrese una tarea extra: ');
    ReadLn(tareas);
    Writeln(archivo, tareas);
Close(archivo);

Reset(archivo);
contador:= 0;
while not eof(archivo) do
begin
    ReadLn(archivo, tareas);
    contador:= contador+1;
Write(' -'contador, ' -', tareas);
end;
Close(archivo);



end.