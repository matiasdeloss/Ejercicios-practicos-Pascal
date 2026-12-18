program ej3;

type
RegistroAuto = record
    codigo: integer;
    modelo : String[30];
    precio: real;
    end;
listaAutos = file of RegistroAuto;
var
archivo: listaAutos;
auto: RegistroAuto;
contador: integer;
i: integer;
codigo_buscado: integer;
encontrado: Boolean;

begin
Assign(archivo, 'autos.dat');
Rewrite(archivo);

Write('Ingrese el codigo del auto: ');
readln(auto.codigo);

contador := 0;

while auto.codigo <> 0 do
    begin
        Write('Ingrese modelo: ');
        readln(auto.modelo);
        Write('Ingrese precio: ');
        readln(auto.precio);
        contador:= contador+1;

        Write(archivo,auto);
    Write('Ingrese el codigo del auto, (0 para salir): ');
    ReadLn(auto.codigo);
    end;
close(archivo);

{Agregar auto}
Reset(archivo);
Write('Ingresa el codigo del nuevo auto: ');
Readln(auto.codigo);
Write('Modelo: ');
readln(auto.modelo);
Write('Precio: ');
ReadLn(auto.precio);

seek(archivo, FileSize(archivo));
Write(archivo,auto);
Close(archivo);


{Modificar auto}
Reset(archivo);
encontrado := false;

Write('Ingresa el codigo del auto a modificar: ');
readln(codigo_buscado);

while not (not eof(archivo)) and ( encontrado = false) do
    begin
    read(archivo, auto);
        if auto.codigo = codigo_buscado then
            encontrado := True;
    end;
if encontrado = true then
    begin
    Write('Ingrese el nuevo precio: ');
    ReadLn(auto.precio);

    seek(archivo, FilePos(archivo)-1);
    Write(archivo, auto);
    end
    else 
        WriteLn('No encontrado');

close(archivo);


{Listado final}
Reset(archivo);
if eof(archivo) then
    WriteLn('La lista esta vacia')
    else
    while not eof(archivo) do
        begin
        read(archivo,auto);
        Writeln('Codigo: ',auto.codigo, ' Modelo: ',auto.modelo, ' Precio: ',auto.precio:0:2);
        end;
Close(archivo);


end.