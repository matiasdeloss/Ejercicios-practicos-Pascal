program ej5;

type
DescPelicula= record
    codigo: integer;
    titulo : String[30];
    idgenero : integer;
    end;
ListaPeliculas = file of DescPelicula;

PeliculaGenero = record
    idgenero : integer;
    nombre: String[30];
    end;
ListaGeneros = file of PeliculaGenero;
var
archivo_peliculas: ListaPeliculas;
archivo_genero : ListaGeneros;
pelicula : DescPelicula;
genero: PeliculaGenero;
codigo_buscado: integer;
enc_peli, enc_gen: boolean;
begin

{Entrada de genero}
Assign(archivo_genero , 'generos.dat');
Rewrite(archivo_genero);

Write('Ingrese el genero: ');
ReadLn(genero.idgenero);

while genero.idgenero <> 0 do
    begin
        Write('Ingrese el nombre del genero: ');
        ReadLn(genero.nombre);

        Write(archivo_genero, genero);
    Write('Ingrese el genero (0 para salir): ');
    ReadLn(genero.idgenero);
    end;
Close(archivo_genero);

{Entrada de peliculas}
Assign(archivo_peliculas, 'peliculas.dat');
Rewrite(archivo_peliculas);

Write('Ingrese el codigo de la pelicula: ');
ReadLn(pelicula.codigo);

while pelicula.codigo <> 0 do
    begin
        Write('Ingrese titulo: ');
        readln(pelicula.titulo);
        Write('Ingrese id del genero: ');
        ReadLn(pelicula.idgenero);

        Write(archivo_peliculas, pelicula);
    
    Write('Ingrese codigo de la pelicula (0 para salir): ');
    ReadLn(pelicula.codigo);
    end;
close(archivo_peliculas);

{Consulta entre listas}
Write('Ingrese el codigo a buscar: ');
ReadLn(codigo_buscado);

Reset(archivo_peliculas);
enc_peli:= false;

while (not eof(archivo_peliculas)) and (enc_peli = false) do
    begin
    Read(archivo_peliculas , pelicula);
    if pelicula.codigo = codigo_buscado then
        enc_peli := True;
    end;
Close(archivo_peliculas);

if enc_peli = true then
    begin
        Reset(archivo_genero);
        enc_gen:= false;
        while (not Eof(archivo_genero)) and (enc_gen = false) do
        begin
            Read(archivo_genero, genero);
            if genero.idgenero = pelicula.idgenero then
                enc_gen:= true;
        end;
Close(archivo_genero);
if enc_gen = true then
    WriteLn('Pelicula: ',pelicula.titulo, ' -Genero: ',genero.nombre)
    else 
        WriteLn('Pelicula: ',pelicula.titulo, ' -Genero no encontrado')
    end
else
    WriteLn('Pelicula no encontrada');
end.