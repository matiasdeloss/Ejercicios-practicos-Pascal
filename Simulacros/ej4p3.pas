begin
  Assign(archivoCli, 'clientes.dat');
  Assign(archivoCiu, 'ciudades.dat');

  Write('Ingrese dni a buscar: ');
  ReadLn(dni_buscado);

  Reset(archivoCli);
  enc_cli := false;
  while (not eof(archivoCli)) and (not enc_cli) do
  begin
    Read(archivoCli, cliente);
    if cliente.dni = dni_buscado then
      enc_cli := true;
  end;
  Close(archivoCli);

  if enc_cli then
  begin
    Reset(archivoCiu);
    enc_ciu := false;
    while (not eof(archivoCiu)) and (not enc_ciu) do
    begin
      Read(archivoCiu, ciudad);
      if ciudad.cp = cliente.cp then
        enc_ciu := true;
    end;
    Close(archivoCiu);

    if enc_ciu then
      WriteLn('Cliente: ', cliente.nombre, ' | Ciudad: ', ciudad.nombre)
    else
      WriteLn('Ciudad no encontrada');
  end
  else
    WriteLn('Cliente no encontrado');
end.