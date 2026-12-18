program ej4;
type
DatoSocio = record
    numero: integer;
    nombre : String[30];
    cuota : real;
    end;
ListaSocios = file of DatoSocio;
var
archivo: ListaSocios;
socio: DatoSocio;
contador : integer;
i: Integer;
encontrado: boolean;
num_baja: integer;
begin
Assign(archivo, 'socios.dat');
Rewrite(archivo);

Write('Ingrese un nuevo socio con su num: ');
readln(socio.numero);

contador:= 0;

while socio.numero <> 0 do
    begin
        Write('Ingrese nombre: ');
        readln(socio.nombre);
        write('Ingrese cuota: ');
        readln(socio.cuota);
        contador:= contador+1;

        Write(archivo,socio);

    Write('Ingrese un nuevo socio con su num (0 para salir): ');
    readln(socio.numero);
    end;
Close(archivo);

Reset(archivo);
encontrado := false;

Write('Ingrese un numero a dar de baja: ');
ReadLn(num_baja);

while (not eof(archivo)) and (not encontrado) do
    begin
    Read(archivo, socio);
    if num_baja = socio.numero then
        encontrado := true;
        end;
    if encontrado = true then
        begin
        socio.numero := 0;
        Seek(archivo, FilePos(archivo) - 1);
        Write(archivo, socio);
        end
            else 
            WriteLn('No esta ese numero en el sistema');
        

Close(archivo);

contador:= 0;
Reset(archivo);
while not eof(archivo) do
    begin
        Read(archivo, socio);
        if socio.numero <> 0 then
            begin
            Writeln('Num: ',socio.numero,' Nombre: ',socio.nombre, ' Cuota: ',socio.cuota:0:2);
            contador:= contador+1
            end;
        
    end;
    Write('Socios activos: ',contador);
close(archivo);
end.