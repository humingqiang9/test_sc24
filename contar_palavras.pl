#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Texto de exemplo - você pode modificar conforme necessário
my $texto = "Este é um exemplo de texto para contar palavras. 
Este texto contém várias palavras repetidas e outras diferentes. 
A contagem de palavras é feita usando um hash em Perl.";

# Criar um hash para armazenar a contagem de palavras
my %contagem_palavras;

# Remover pontuação e converter para minúsculas
$texto =~ s/[[:punct:]]/ /g;
$texto = lc($texto);

# Dividir o texto em palavras e contar
my @palavras = split(/\s+/, $texto);
foreach my $palavra (@palavras) {
    # Remover espaços em branco extras
    $palavra =~ s/^\s+|\s+$//g;
    
    # Contar apenas palavras não vazias
    if ($palavra) {
        $contagem_palavras{$palavra}++;
    }
}

# Criar um arquivo temporário com nome aleatório
my ($fh, $nome_arquivo) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);

print $fh "Contagem de palavras:\n";
print $fh "====================\n";

# Escrever a contagem de palavras no arquivo
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras salva no arquivo: $nome_arquivo\n";

# Mostrar o conteúdo do arquivo
open(my $leitura, '<', $nome_arquivo) or die "Não foi possível abrir o arquivo $nome_arquivo: $!";
print "\nConteúdo do arquivo:\n";
print while <$leitura>;
close($leitura);