program ej4;

const
CANTIDAD_NUMEROS = 8;
type
Vector = array  [1.. CANTIDAD_NUMEROS] of integer;
var
numeros, CantidadPares, CantidadInpares: Vector;
pares : Integer;
impares : Integer;
i: integer;

begin
pares := 0;
impares := 0;

for i := 1 to CANTIDAD_NUMEROS do
    begin
        Write(i, '- Ingrese un numero: ');
        ReadLn(numeros[i]);
    if (numeros[i] mod 2 )= 0 then
        begin
        pares := pares +1;
        CantidadPares[pares] := numeros[i];
        end
    else
        begin
            impares := impares +1;
            CantidadInpares[impares] := numeros[i];
        end;

    end;

WriteLn('Cantidad de pares: ', pares);
for i := 1 to pares do
    Write(CantidadPares[i], ' ');
WriteLn;

WriteLn('Cantidad de impares: ', impares);
for i := 1 to impares do
    Write(CantidadInpares[i], ' ');
WriteLn;

end.