#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array de ejemplo
my @array = (1..10);

print "Array original: @array\n";

# Manipular el array: invertir, duplicar valores y barajar
@array = reverse @array;
print "Array invertido: @array\n";

@array = map { $_ * 2 } @array;
print "Array duplicado: @array\n";

@array = shuffle @array;
print "Array barajado: @array\n";

# Generar un nombre de archivo aleatorio
my $random_name = 'array_output_' . int(rand(10000)) . '.txt';

# Guardar el array manipulado en el archivo
open(my $fh, '>', $random_name) or die "No se pudo abrir el archivo '$random_name': $!";
print $fh "Array manipulado:\n";
print $fh join(", ", @array), "\n";
close($fh);

print "Array guardado en: $random_name\n";