program ej1;

const
    CANTIDAD_NUMEROS = 5;

type
    TVectorNumeros = array[1..CANTIDAD_NUMEROS] of integer;

var
    numeros: TVectorNumeros;
    i, suma_total: integer;
    promedio: real;

begin
    suma_total := 0;

    for i := 1 to CANTIDAD_NUMEROS do
    begin
        write(i, ' - Introduce un numero: ');
        readln(numeros[i]);
        suma_total := suma_total + numeros[i];
    end;

    promedio := suma_total / CANTIDAD_NUMEROS;
    writeln('Suma: ', suma_total);
    writeln('Promedio: ', promedio:0:2);
end.