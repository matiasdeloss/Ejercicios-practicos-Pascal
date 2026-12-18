program ej2;

type
DatoJuego = record
    codigo: integer;
    titulo : String[30];
    precio: real;
    end;
ListaJuegos = file of DatoJuego;
var
archivo: ListaJuegos;
juego: DatoJuego;
encontrado : Boolean;
codigo_buscado: integer;
begin
Assign(archivo, 'juegos.dat');
rewrite(archivo);

Write('Ingresa un codigo (0 para salir): ');
readln(juego.codigo);

while juego.codigo <> 0 do
    begin
        Write('Ingrese el titulo: ');
        readln(juego.titulo);
        Write('Ingrese el precio: ');
        readln(juego.precio);

        {Escribir el archivo con los datos}
        Write(archivo, juego);

        Write('Ingresa un codigo (0 para salir): ');
        readln(juego.codigo);
    end;
    {cerramos etapa de carga}
    Close(archivo);

encontrado:= false;
Reset(archivo);
Write('Ingrese un codigo a buscar: ');
readln(codigo_buscado);

while (not eof(archivo)) and (not encontrado) do
    begin
        read(archivo,juego);
        if juego.codigo = codigo_buscado then
            encontrado := true
    end;
if encontrado = true then
    Write('El titulo del juego encontrado es: ',juego.titulo, ' su precio: ',juego.precio:0:2)
    else
    Write('No encontrado');
    
Close(archivo);
end.