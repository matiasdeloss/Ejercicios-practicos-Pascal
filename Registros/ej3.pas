program ej3;

const
MAX_PRODUCTOS = 4;
PRECIO_MAYOR = 1000;
type
DatoProducto = record
    codigo: Integer;
    nombre: String[30];
    precio: Real;
    end;
MoldeProductos = array [1..MAX_PRODUCTOS] of DatoProducto;
var
precio_caro: real;
i: integer;
ListaProductos: MoldeProductos;
nombre_caro: String;
contador: integer;

begin
for i:= 1 to MAX_PRODUCTOS do
    begin
        Write('Codigo: ');
        ReadLn(ListaProductos[i].codigo);
        Write('Nombre: ');
        ReadLn(ListaProductos[i].nombre);
        Write('Precio: ');
        ReadLn(ListaProductos[i].precio);
    end;

precio_caro:= ListaProductos[1].precio;
nombre_caro:= ListaProductos[1].nombre;

for i:= 1 to MAX_PRODUCTOS do
    begin
      if ListaProductos[i].precio > precio_caro then
        begin
            precio_caro := ListaProductos[i].precio;
            nombre_caro := ListaProductos[i].nombre;
        end;

    end;
Writeln('Precio mas caro: ',precio_caro:0:2, ' Nombre: ',nombre_caro);

contador := 0;

for i:= 1 to MAX_PRODUCTOS do
    begin
      if ListaProductos[i].precio > PRECIO_MAYOR then
        contador := contador+1;
    end;
    Writeln('Productos que superan los $1000: ',contador);
end.