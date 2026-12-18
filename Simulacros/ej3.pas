program ej3;
const
MAX_LIBROS = 10;
type
Libros = record
    codigo: integer;
    titulo: String[30];
    paginas: integer;
    precio: real;
    end;
ListaLibros = array [1..MAX_LIBROS] of Libros;
var
biblioteca: ListaLibros;
i, contador : integer;
suma_total: real;
promedio : real;
precio_actualizado, descuento : real;
codigo_buscado : integer;
codigo_ingresado: integer;
encontrado: boolean;
begin
Write('Ingresa un codigo: ');
ReadLn(codigo_ingresado);

suma_total:= 0;
contador := 0;
while (codigo_ingresado <> 0) and (contador < MAX_LIBROS) do
    begin
        contador := contador + 1;
        biblioteca[contador].codigo := codigo_ingresado;

        Write('Ingrese el titulo:');
        readln(biblioteca[contador].titulo);
        Write('Ingrese las paginas:');
        readln(biblioteca[contador].paginas);
        Write('Ingrese el precio:');
        readln(biblioteca[contador].precio);

    if contador < MAX_LIBROS then
        begin
        Write('Ingrese un codigo (0 para salir): ');
        ReadLn(codigo_ingresado);
        end;
    end;

if contador = 0 then
    Writeln('No se encontro ningun libro');


if contador <> 0 then
    begin
    for i:= 1 to contador do
        begin
        suma_total := suma_total + biblioteca[i].precio;
        end;
    
    promedio := suma_total / contador;
    Writeln('El promedio es: ',promedio:0:2);

    Writeln('Ingrese un codigo a buscar: ');
    ReadLn(codigo_buscado);
    
    i := 1; 
    encontrado := false;
    while (i <= contador) and (not encontrado) do
        if codigo_buscado = biblioteca[i].codigo then
            encontrado:= true
        else
        i := i + 1;
    
    if encontrado = true then
        begin
            descuento:= biblioteca[i].precio * 15 /100;
            biblioteca[i].precio := biblioteca[i].precio - descuento;
            WriteLn('Producto  y precio actualizado: ',biblioteca[i].titulo, ' ',biblioteca[i].precio:0:2);
        end
        else 
            WriteLn('Codigo no encontrado');

    


    end;


end.