program ej4p2; 

type
DatoMascota = record
    codigo: integer;
    nombre: String[30];
    edad: integer;
    peso: real;
    end;
ArchivoMascota = file of DatoMascota;
var
archivo : ArchivoMascota;
mascota: DatoMascota;
contador: integer;
codigo_ingreso: integer;
codigo_baja: integer;
encontrado: boolean;
suma_peso, promedio: real;
begin
Assign(archivo, 'mascotas.dat');
Rewrite(archivo);

Write('Ingresa un codigo: ');
readln(codigo_ingreso);

contador:= 0;
while codigo_ingreso <> 0 do
    begin
        mascota.codigo := codigo_ingreso;
        contador := contador+1;
        Write('Ingrese nombre: ');
        readln(mascota.nombre);
        Write('Ingrese edad: ');
        ReadLn(mascota.edad);
        Write('Ingrese peso: ');
        readln(mascota.peso);

        Write(archivo, mascota);
    Write('Ingresa un codigo (0 para salir): ');
    readln(codigo_ingreso);
    end;
close(archivo);

{Agregar mascota}
Reset(archivo);
Write('Ingrese codigo  de mascota a agregar: ');
readln(mascota.codigo);
Write('Ingrese nombre:');
readln(mascota.nombre);
Write('Ingrese edad: ');
ReadLn(mascota.edad);
Write('Ingrese peso: ');
ReadLn(mascota.peso);

Seek(archivo, FileSize(archivo));
Write(archivo, mascota);
Close(archivo);

{ 3. Baja de mascota }
Reset(archivo);
Write('Ingrese el codigo de baja: ');
ReadLn(codigo_baja);
encontrado := false;

while (not eof(archivo)) and (not encontrado) do
begin
    Read(archivo, mascota);
    if codigo_baja = mascota.codigo then
        encontrado := true;
end;

if encontrado then
begin
    mascota.codigo := 0;
    Seek(archivo, FilePos(archivo) - 1);
    Write(archivo, mascota);
end
else
    WriteLn('Mascota no encontrada');

Close(archivo);

{ 4. Listado de mascotas activas y peso promedio }
Reset(archivo);
contador := 0;
suma_peso := 0;

while not eof(archivo) do
begin
    Read(archivo, mascota);
    if mascota.codigo <> 0 then
    begin
        WriteLn('Codigo: ', mascota.codigo, ' | Nombre: ', mascota.nombre,
                ' | Edad: ', mascota.edad, ' | Peso: ', mascota.peso:0:2);
        contador := contador + 1;
        suma_peso := suma_peso + mascota.peso;
    end;
end;
Close(archivo);

if contador > 0 then
begin
    promedio := suma_peso / contador;
    WriteLn('Peso promedio de mascotas activas: ', promedio:0:2);
end
else
    WriteLn('No quedaron mascotas activas');
end.
