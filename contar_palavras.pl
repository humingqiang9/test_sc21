#!/usr/bin/perl
use strict;
use warnings;

# Texto de exemplo para contar palavras
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e únicas. Vamos contar cada palavra.";

# Converter o texto para minúsculas e dividir em palavras
$texto = lc($texto);
my @palavras = split(/\s+/, $texto);

# Criar um hash para contar as palavras
my %contagem_palavras;

foreach my $palavra (@palavras) {
    # Remover pontuação
    $palavra =~ s/[^\w]//g;
    
    # Ignorar palavras vazias
    if ($palavra ne '') {
        $contagem_palavras{$palavra}++;
    }
}

# Gerar um nome de arquivo aleatório
my $nome_arquivo = "contagem_palavras_" . int(rand(10000)) . ".txt";

# Abrir o arquivo para escrita
open(my $fh, '>', $nome_arquivo) or die "Não foi possível abrir o arquivo '$nome_arquivo': $!";

# Escrever a contagem de palavras no arquivo
print $fh "Contagem de palavras:\n";
print $fh "-" x 30 . "\n";
for my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras salva em: $nome_arquivo\n";

# Mostrar também na tela
print "\nContagem de palavras:\n";
print "-" x 30 . "\n";
for my $palavra (sort keys %contagem_palavras) {
    print "$palavra: $contagem_palavras{$palavra}\n";
}