# Configuración de latexmk (la usan también Overleaf y GitHub Actions).
# Compila con XeLaTeX + biber y genera glosario y siglas con makeglossaries.
$pdf_mode = 5;          # 5 = XeLaTeX
$bibtex_use = 2;        # ejecutar biber cuando haga falta
$max_repeat = 6;

add_cus_dep('glo', 'gls', 0, 'run_makeglossaries');
add_cus_dep('acn', 'acr', 0, 'run_makeglossaries');
sub run_makeglossaries {
    my ($base_name, $path) = fileparse($_[0]);
    my $return;
    pushd($path);
    if ($silent) { $return = system("makeglossaries", "-q", $base_name); }
    else         { $return = system("makeglossaries", $base_name); }
    popd();
    return $return;
}

push @generated_exts, 'glo', 'gls', 'glg', 'acn', 'acr', 'alg', 'ist', 'lol', 'run.xml', 'xdv';
$clean_ext .= ' %R.ist %R.xdy';
