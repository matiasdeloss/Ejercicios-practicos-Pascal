program ej2matriz;

const
SUCURSALES= 3;
TRIMESTRES =4;
type
Matriz = array [1..SUCURSALES, 1..TRIMESTRES] of integer;
var
lista : Matriz;
s,t : integer;
total_sucursal, total_trimestre: integer;
venta_masalta,sucursal_alta,trimestre_alto : integer;

begin
for s:= 1 to SUCURSALES do
    begin
        for t:= 1 to TRIMESTRES do
            begin
            Write('Ingrese la cantidad vendida en Sucursal ',s,' Trimestre ',t,': ');
            readln(lista[s,t]);
            end;
    end;
for s:= 1 to SUCURSALES do
    begin
        for t:= 1 to TRIMESTRES do
            begin
                Write(lista[s,t]:4);
            end;
        WriteLn;
    end;

{totales vendidos}
total_sucursal:= 0;
total_trimestre:= 0;
for s:= 1 to SUCURSALES do
    begin
        total_sucursal := 0;
        for t:= 1 to TRIMESTRES do
            total_sucursal := total_sucursal + lista[s,t];
        
        WriteLn('Cantidad vendida en sucursal ',s,': ',total_sucursal);
    end;

for t:= 1 to TRIMESTRES do
    begin
        total_trimestre:= 0;
        for s:= 1 to SUCURSALES do
            total_trimestre := total_trimestre + lista[s,t];

        WriteLn('Cantidad vendida en trimestre ',t,': ',total_trimestre);
    end;

venta_masalta:= lista[1,1];
sucursal_alta := 1;
trimestre_alto := 1;

for s:= 1 to SUCURSALES do
    begin
        for t:= 1 to TRIMESTRES do
            if lista[s,t] > venta_masalta then
                begin
                venta_masalta := lista[s,t];
                sucursal_alta := s;
                trimestre_alto := t;
                end;
    end;


WriteLn('Venta mas alta: ',venta_masalta, ' Sucursal: ',sucursal_alta, ' Trimestre: ',trimestre_alto);
    
end.