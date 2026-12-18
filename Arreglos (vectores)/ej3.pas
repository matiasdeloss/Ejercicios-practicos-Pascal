program ej3;

const

NUMEROS = 6;

type

Vector = array [1.. NUMEROS] of integer;

var
numero: Vector;
numero_buscar, i: integer;
encontrado: Boolean;
posicion: integer;


begin
    for i:= 1 to NUMEROS do
    begin
        write(i, '-Ingrese un numero: ');
        readln(numero[i]);
    end;
    Write('Ingrese un numero a buscar: ');
    ReadLn(numero_buscar);

    i := 1;
    encontrado := false;

    while (i <= NUMEROS) and (encontrado= false) do
        begin
            if numero[i] = numero_buscar then
                begin
                    encontrado:= true;
                    posicion := i;
                end
            else 
                i:= i +1;
        end;
    if encontrado= true then
        Write('El numero encontrado estaba en la posicion: ',posicion)
        else
        Write('El numero: ',numero_buscar, ' no fue encontrado');
end.