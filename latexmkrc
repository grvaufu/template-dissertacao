# Configuração do latexmk -- usada na compilação local e pelo Overleaf.
# Local:  latexmk main.tex        (limpar auxiliares: latexmk -c)
$pdf_mode     = 1;          # gera PDF com pdfLaTeX
$bibtex_use   = 2;          # executa o biber quando necessário (biblatex)
$max_repeat   = 6;          # passagens extras para sumário, listas e glossários
@default_files = ('main.tex');

# Índice com o estilo da NBR 6034 (intervalos com hífen). O upmendex (TeX Live
# e MiKTeX) ordena sem considerar acentos e com números pelo valor (NBR 6033).
# Se a distribuição não tiver o upmendex, usa o makeindex (que ordena acentos e
# números como texto) em vez de interromper a compilação.
use File::Spec;
my $tem_upmendex = grep {
  -f File::Spec->catfile($_, 'upmendex') || -f File::Spec->catfile($_, 'upmendex.exe')
} File::Spec->path();
my $grva_indexador = $tem_upmendex ? 'upmendex' : 'makeindex';
# Trabalho sem nenhum \index{...}: o .idx fica vazio e o upmendex termina com
# erro ("Nothing written"), o que fazia o latexmk parar antes do biber (PDF
# com citações "??"). Nesse caso, grava um .ind vazio e segue; o índice não é
# impresso (\imprimirindice só imprime se houver entradas).
$makeindex = 'internal grva_makeindex %O -o %D %S';
sub grva_makeindex {
  my @args = map { my $a = $_; $a =~ s/^"(.*)"$/$1/; $a } @_;
  my ($dest, $src) = @args[-2, -1];
  if (-z $src) {
    open(my $fh, '>', $dest) or return 1;
    close($fh);
    return 0;
  }
  return system($grva_indexador, '-s', 'grva-indice.ist', @args) == 0 ? 0 : 1;
}

# Arquivos extras removidos por "latexmk -c"
$clean_ext .= ' bbl run.xml glo gls glg acn acr alg slo sls slg ist loq loa lol xmpi xmpdata';
