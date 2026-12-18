program ej4;

type
TipoProducto = record
    codigo: integer;
    nombre: string[30];
    stock : integer;
    precio: real;
    end;
ArchivoProductos = file of TipoProducto;
var
archivo: ArchivoProductos;
producto : TipoProducto;
codigo_producto: integer;
encontrado : Boolean;
codigo_buscado, stock_agregar, contador :integer;
begin

Assign(archivo, 'productos.dat');
Rewrite(archivo);

Write('ingresa el codigo: ');
ReadLn(codigo_producto);

while codigo_producto <> 0 do
    begin
        producto.codigo := codigo_producto;
        Write('Ingrese el nombre: ');
        readln(producto.nombre);
        Write('Ingrese el stock: ');
        ReadLn(producto.stock);
        Write('Ingrese el precio: ');
        ReadLn(producto.precio);

        Write(archivo, producto);
    Write('ingresa el codigo (0 para salir): ');
    ReadLn(codigo_producto);
    end;
Close(archivo);

reset(archivo);

encontrado:= false;
Writeln('Ingresa codigo a reponer: ');
readln(codigo_buscado);

while (not eof(archivo)) and (not encontrado) do
    begin
    Read(archivo, producto);
    if codigo_buscado = producto.codigo then
        encontrado:= true;
    end;

    
if encontrado = true then
    begin
        Write('Ingrese cantidad de stock a agregar: ');
        ReadLn(stock_agregar);
        producto.stock := producto.stock + stock_agregar;
        Seek(archivo, FilePos(archivo) - 1);
        Write(archivo, producto);
        end
        else WriteLn('Producto no encontrado');
close(archivo);

Reset(archivo);
contador := 0;

while not eof(archivo) do
    begin
    Read(archivo, producto);
    if producto.stock < 5 then
        begin
        WriteLn('Producto: ', producto.nombre, ' - Stock: ', producto.stock);
        contador := contador+1;
        end;
    end;
    WriteLn('Productos en alerta: ', contador);
close(archivo);
end.