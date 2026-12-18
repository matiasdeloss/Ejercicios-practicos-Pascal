program ej8;

const
MAXIMO = 15;
type
Vector = array [1..MAXIMO] of real;

var
precios: Vector;
i :Integer;
valor: real;
total_vendido, precio_caro: real;
contador: integer;

begin

total_vendido := 0;
precio_caro:= 0;
contador := 0;

WriteLn('Ingrese la primer venta: ');
readln(valor);

while (valor > 0) and (contador < MAXIMO) do
    begin
        contador := contador+1;
        precios[contador] := valor;

    if contador < MAXIMO then
            begin
                Write('Ingrese una venta (o 0 para terminar): ');
                readln(valor);
                
            end;
    end;
    if contador > 0 then
        for i:= 1 to contador do
            begin
            WriteLn(precios[i]:0:2);
            total_vendido := total_vendido + precios[i];
                if precios[i] > precio_caro then
                    precio_caro := precios[i];
        end
    else
        Write('No hubo ventas');

    if contador > 0 then
        WriteLn('Total vendido: ',total_vendido:0:2);
        WriteLn('Precio mas caro: ',precio_caro:0:2);


end.