program ej2;

const
    CANTIDAD_NUMEROS = 6;

type
    Vector = array [1..CANTIDAD_NUMEROS] of integer;

var
    numeros : Vector;
    i, valor_maximo, valor_minimo : integer;
    posicion_minima : integer;
    posicion_maxima : integer;

begin
    for i := 1 to CANTIDAD_NUMEROS do
        begin
            Write(i, '-Introduce un numero: ');
            readln(numeros[i]);
        end;

        valor_maximo := numeros[1];
        posicion_maxima := 1;
        valor_minimo := numeros[1];
        posicion_minima := 1;

            for i:= 2 to CANTIDAD_NUMEROS do
            begin
                if numeros[i] > valor_maximo then
                begin
                    valor_maximo := numeros[i];
                    posicion_maxima := i;
                end;
            
            if numeros[i] < valor_minimo then
                begin
                    valor_minimo := numeros[i];
                    posicion_minima := i;
                end;
            end;

writeln ('Valor maximo: ', valor_maximo, ' Posicion: ',posicion_maxima);
writeln ('Valor minimo: ', valor_minimo, ' Posicion: ',posicion_minima);
end.
