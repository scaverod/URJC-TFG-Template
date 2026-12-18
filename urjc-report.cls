\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{urjc-report}[2026/12/18 v1.0 Plantilla URJC-TFG-Template]
% Versión de la plantilla (https://github.com/scaverod/URJC-TFG-Template/releases)
\newcommand{\versionplantilla}{1.0}
\newcommand{\fechaversionplantilla}{diciembre de 2026}

\LoadClass[12pt,a4paper,oneside]{book}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Nos aseguramos de que usamos xetex como motor de compilación
%
\RequirePackage{ifxetex}
\RequireXeTeX

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Paquetes globales
%
\RequirePackage[%
    titletoc
    ]{appendix}             % "Apéndice" antes del nombre del capítulo
\RequirePackage{awesomebox} % Bloques de texto más molones
\RequirePackage{changepage} % Para poder usar los adjustwidth
\RequirePackage{csquotes}   % Facilitar el trabajo con citas
\RequirePackage{eso-pic}    % Colores y fondos
\RequirePackage{graphicx}   % Mejoras sobre el paquete graphics
\RequirePackage{hologo}     % Para poner logos relacionados con LaTeX
\RequirePackage{ifthen}     % Para poder usar condicionales en la clase
\RequirePackage{pdflscape}  % Posibilidad de páginas en apaisado
\RequirePackage{xcolor}     % Mejoras sobre el paquete color
\RequirePackage{algorithm}  % Generación de pseudocódigos
\RequirePackage{algorithmic}% Generación de pseudocódigos 
% Pseudocódigo en español
\floatname{algorithm}{Algoritmo}
\renewcommand{\listalgorithmname}{Índice de algoritmos}
\renewcommand{\algorithmicrequire}{\textbf{Entrada:}}
\renewcommand{\algorithmicensure}{\textbf{Salida:}}
\renewcommand{\algorithmicend}{\textbf{fin}}
\renewcommand{\algorithmicif}{\textbf{si}}
\renewcommand{\algorithmicthen}{\textbf{entonces}}
\renewcommand{\algorithmicelse}{\textbf{si no}}
\renewcommand{\algorithmicfor}{\textbf{para}}
\renewcommand{\algorithmicforall}{\textbf{para todo}}
\renewcommand{\algorithmicdo}{\textbf{hacer}}
\renewcommand{\algorithmicwhile}{\textbf{mientras}}
\renewcommand{\algorithmicrepeat}{\textbf{repetir}}
\renewcommand{\algorithmicuntil}{\textbf{hasta}}
\renewcommand{\algorithmicreturn}{\textbf{devolver}}
\renewcommand{\algorithmicand}{\textbf{y}}
\renewcommand{\algorithmicor}{\textbf{o}}
\RequirePackage{colortbl}   % Color de tablas
\RequirePackage{tabularx}   % Tablas avanzadas
\RequirePackage{epstopdf}   % Conversión de EPS a PDF para XeLaTeX
\RequirePackage{array}      % Columnas de tabla configurables
\RequirePackage{enumitem}   % Listas configurables (etiquetas OE1, OE2...)
\RequirePackage{multirow}   % Celdas que ocupan varias filas
\RequirePackage{environ}    % Entornos que pueden descartar su contenido
\RequirePackage[most]{tcolorbox} % Cajas de la guía didáctica
\RequirePackage{refcount}   % Leer números de página de etiquetas
\RequirePackage{tikz}       % Diagramas como código
\usetikzlibrary{arrows.meta,positioning,shapes.geometric,shapes.multipart,fit,backgrounds,calc,shadows}
\RequirePackage{pgfplots}   % Gráficas como código
\pgfplotsset{compat=1.18}
\usepgfplotslibrary{statistics}
\RequirePackage{pgfplotstable} % Tablas generadas desde ficheros CSV
\RequirePackage{pgfgantt}   % Diagramas de Gantt

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Valores constantes
%
\def\universityname{Universidad Rey Juan Carlos}
\def\templaterepository{https://github.com/scaverod/URJC-TFG-Template}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Opciones de la clase
%
\RequirePackage{kvoptions} % Para usar argumentos al importar la clase
\SetupKeyvalOptions{family=@urjc, prefix=@urjc@}

% Opciones de configuración de la clase
\DeclareStringOption{school}
\DeclareStringOption{type}
\DeclareStringOption{degree}
\DeclareStringOption{academicyear}
% Género gramatical de las etiquetas de la portada y los créditos
% (art. 7 de la normativa ETSII: un tutor/a y, opcionalmente, un cotutor/a):
%   genero-autor   = masculino | femenino | neutro   -> Autor   | Autora   | Autoría
%   genero-tutor   = masculino | femenino | neutro   -> Tutor   | Tutora   | Tutoría
%   genero-cotutor = masculino | femenino | neutro   -> Cotutor | Cotutora | Cotutoría
% «neutro» usa sustantivos abstractos, como recomienda la guía de lenguaje
% igualitario de las universidades (normativa/), en lugar de barras (Autor/a).
\DeclareStringOption[neutro]{genero-autor}
\DeclareStringOption[neutro]{genero-tutor}
\DeclareStringOption[neutro]{genero-cotutor}
% Opciones antiguas, aceptadas por compatibilidad
\DeclareStringOption{autor}
\DeclareStringOption{tutor}
\DeclareStringOption{cotutor}
\DeclareStringOption{authorsex}
\DeclareStringOption{directorsex}
\DeclareStringOption{codirectorsex}
% guia=true  -> muestra las cajas didácticas (qué contar, ejemplos, errores frecuentes...)
% guia=false -> versión limpia para entregar: desaparecen todas las cajas de ayuda
\DeclareBoolOption[true]{guia}
% Licencia de la memoria (Anexo IV de la normativa ETSII):
%   by | by-sa | by-nd | by-nc | by-nc-sa | by-nc-nd | ninguna
\DeclareStringOption[by-sa]{licencia}
\ProcessKeyvalOptions*

% Atajo público para condicionar contenido al modo guía
\newcommand{\siGuia}[1]{\if@urjc@guia#1\fi}
\newcommand{\noGuia}[1]{\if@urjc@guia\else#1\fi}

% Variables relacionadas con el curso académico
\newcommand{\academicyear}{\@urjc@academicyear}

\ifthenelse{\equal{\academicyear}{}}{
    \PackageError{urjc-report}{Academic year}{Falta el parámetro 'academicyear'}
}{}

% Variables relacionadas con la escuela (arg. 'school')
\newcommand{\schoolname}{}
\newcommand{\schoolabbr}{}
\newcommand{\schoollogo}{}
\newcommand{\schooladdress}{}
\ifthenelse{\equal{\@urjc@school}{etsii}}{%
    \renewcommand{\schoolname}{E.T.S. de Ingeniería Informática}
    \renewcommand{\schoolabbr}{ETSII}
    \renewcommand{\schoollogo}{urjc-report/logos/logo-urjc-etsii.png}
    \renewcommand{\schooladdress}{%
        Campus de Móstoles, Calle Tulipán s/n.\\
        28933 Móstoles, Madrid
    }
    \definecolor{schoolcolor}{RGB}{203, 0, 23}
    \definecolor{linkcolor}{RGB}{203, 0, 23}
}{}
\ifthenelse{\equal{\schoolname}{}}{
    \PackageError{urjc-report}{School}{Falta el parámetro 'school'}
}{}

% Variables relacionadas con el tipo de memoria (arg. 'type')
\newcommand{\reporttype}{}
\newcommand{\reporttypeabbr}{}
\ifthenelse{\equal{\@urjc@type}{pfg}}{
    \renewcommand{\reporttype}{Proyecto Fin de Grado}
    \renewcommand{\reporttypeabbr}{PFG}
}{}
\ifthenelse{\equal{\@urjc@type}{tfg}}{
    \renewcommand{\reporttype}{Trabajo Fin de Grado}
    \renewcommand{\reporttypeabbr}{TFG}
}{}
\ifthenelse{\equal{\@urjc@type}{pfm}}{
    \renewcommand{\reporttype}{Proyecto Fin de Máster}
    \renewcommand{\reporttypeabbr}{PFM}
}{}
\ifthenelse{\equal{\@urjc@type}{tfm}}{
    \renewcommand{\reporttype}{Trabajo Fin de Máster}
    \renewcommand{\reporttypeabbr}{TFM}
}{}
\ifthenelse{\equal{\@urjc@type}{td}}{
    \renewcommand{\reporttype}{Tesis Doctoral}
    \renewcommand{\reporttypeabbr}{PhD}
}{}
\ifthenelse{\equal{\reporttype}{}}{
    \PackageError{urjc-report}{Report type}{Falta el parámetro 'type'}
}{}

% Variables relacionadas con el título de estudios (arg. 'degree')
\newcommand{\degreecode}{}
\newcommand{\degreename}{}
%% ETSIDI
\ifthenelse{\equal{\@urjc@degree}{GCID}}{
    \renewcommand{\degreecode}{GCID}
    \renewcommand{\degreename}{Grado en Ciencia e Ingeniería de Datos}
}{}
\ifthenelse{\equal{\@urjc@degree}{GDDV}}{
    \renewcommand{\degreecode}{GDDV}
    \renewcommand{\degreename}{Grado en Diseño y Desarrollo de Videojuegos}
}{}
\ifthenelse{\equal{\@urjc@degree}{GIC}}{
    \renewcommand{\degreecode}{GIC}
    \renewcommand{\degreename}{Grado en Ingeniería de Computadores}
}{}
\ifthenelse{\equal{\@urjc@degree}{GICIB}}{
    \renewcommand{\degreecode}{GICIB}
    \renewcommand{\degreename}{Grado en Ingeniería de la Ciberseguridad}
}{}
\ifthenelse{\equal{\@urjc@degree}{GIS}}{
    \renewcommand{\degreecode}{GIS}
    \renewcommand{\degreename}{Grado en Ingeniería del Software}
}{}
\ifthenelse{\equal{\@urjc@degree}{GII}}{
    \renewcommand{\degreecode}{GII}
    \renewcommand{\degreename}{Grado en Ingeniería Informática}
}{}
\ifthenelse{\equal{\@urjc@degree}{GIA}}{
    \renewcommand{\degreecode}{GIA}
    \renewcommand{\degreename}{Grado en Inteligencia Artificial}
}{}
\ifthenelse{\equal{\@urjc@degree}{MAT}}{
    \renewcommand{\degreecode}{MAT}
    \renewcommand{\degreename}{Grado en Matemáticas}
}{}
\ifthenelse{\equal{\degreecode}{}}{
    \PackageError{urjc-report}{Degree}{Falta el parámetro 'degree'}
}{}

% Etiquetas según el género gramatical. Indicadores internos: m, f, n.
\newcommand{\@urjc@genero}[2]{% #1 = valor de la opción, #2 = macro destino
    \ifthenelse{\equal{#1}{masculino}\OR\equal{#1}{m}}{\def#2{m}}{%
    \ifthenelse{\equal{#1}{femenino}\OR\equal{#1}{f}}{\def#2{f}}{%
    \ifthenelse{\equal{#1}{neutro}\OR\equal{#1}{n}}{\def#2{n}}{%
        \PackageError{urjc-report}{Valor de género no válido: '#1'}{Usa masculino, femenino o neutro}}}}}
\edef\@urjc@tmp{\csname @urjc@genero-autor\endcsname}\@urjc@genero{\@urjc@tmp}{\@urjc@ga}
\edef\@urjc@tmp{\csname @urjc@genero-tutor\endcsname}\@urjc@genero{\@urjc@tmp}{\@urjc@gt}
\edef\@urjc@tmp{\csname @urjc@genero-cotutor\endcsname}\@urjc@genero{\@urjc@tmp}{\@urjc@gc}
% Compatibilidad: autor=autora, tutor=tutor, cotutor=cotutora o authorsex=m...
\ifthenelse{\equal{\@urjc@autor}{autor}}{\def\@urjc@ga{m}}{}
\ifthenelse{\equal{\@urjc@autor}{autora}}{\def\@urjc@ga{f}}{}
\ifthenelse{\equal{\@urjc@tutor}{tutor}}{\def\@urjc@gt{m}}{}
\ifthenelse{\equal{\@urjc@tutor}{tutora}}{\def\@urjc@gt{f}}{}
\ifthenelse{\equal{\@urjc@cotutor}{cotutor}}{\def\@urjc@gc{m}}{}
\ifthenelse{\equal{\@urjc@cotutor}{cotutora}}{\def\@urjc@gc{f}}{}
\ifthenelse{\equal{\@urjc@authorsex}{}}{}{\let\@urjc@ga\@urjc@authorsex}
\ifthenelse{\equal{\@urjc@directorsex}{}}{}{\let\@urjc@gt\@urjc@directorsex}
\ifthenelse{\equal{\@urjc@codirectorsex}{}}{}{\let\@urjc@gc\@urjc@codirectorsex}
\newcommand{\@urjc@etiqueta}[4]{% #1 = indicador; #2, #3, #4 = masculino, femenino, neutro
    \ifthenelse{\equal{#1}{m}}{#2}{\ifthenelse{\equal{#1}{f}}{#3}{#4}}}
\newcommand{\@urjc@lblautor}{\@urjc@etiqueta{\@urjc@ga}{Autor}{Autora}{Autoría}}
\newcommand{\@urjc@lbltutor}{\@urjc@etiqueta{\@urjc@gt}{Tutor}{Tutora}{Tutoría}}
% Con dos tutores: «Tutoras» solo si ambas son femeninas; «Tutoría» si alguno es neutro
\newcommand{\@urjc@lbltutores}{%
    \ifthenelse{\equal{\@urjc@gt}{n}\OR\equal{\@urjc@cg}{n}}{Tutoría}{%
    \ifthenelse{\equal{\@urjc@gt}{f}\AND\equal{\@urjc@cg}{f}}{Tutoras}{Tutores}}}
% Compatibilidad con código antiguo que use \authorsex o \directorsex
\newcommand{\authorsex}{\@urjc@ga}
\newcommand{\directorsex}{\@urjc@gt}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Variables
%
\makeatletter
\newcommand{\bibauthor}[1]{\gdef\@bibauthor{#1}}%
\newcommand{\@bibauthor}{\@latex@warning@no@line{No \noexpand\bibauthor given}}
\newcommand{\director}[1]{\gdef\@director{#1}}%
\newcommand{\@director}{\@latex@warning@no@line{No \noexpand\director given}}
\newcommand{\bibdirector}[1]{\gdef\@bibdirector{#1}}%
\newcommand{\@bibdirector}{\@latex@warning@no@line{No \noexpand\bibdirector given}}




% Forma antigua, por compatibilidad: \codirector[m|f]{Nombre}{Apellidos, Nombre}
\newcommand{\codirector}[3][]{%
    \gdef\@codirector{#2}%
    \gdef\@codirectorsex{#1}%
    \ifthenelse{\equal{#1}{}}{}{\@urjc@genero{#1}{\@urjc@cg}}%
    \gdef\@bibcodirector{#3}%
}

% Interfaz recomendada, con la terminología de la normativa:
%   \tutor{Nombre Apellidos}{Apellidos, Nombre}
%   \cotutor{Nombre Apellidos}{Apellidos, Nombre}     (opcional)
\newcommand{\tutor}[2]{\gdef\@director{#1}\gdef\@bibdirector{#2}}
\newcommand{\cotutor}[2]{\gdef\@codirector{#1}\gdef\@bibcodirector{#2}}
% ¿Hay cotutor/a? y su etiqueta: argumento opcional de \codirector >
% opción genero-cotutor de la clase
\newcommand{\@urjc@haycotutor}[2]{\ifthenelse{\equal{\@codirector}{}}{#2}{#1}}
\let\@urjc@cg\@urjc@gc
\newcommand{\@urjc@cotutorlabel}{\@urjc@etiqueta{\@urjc@cg}{Cotutor}{Cotutora}{Cotutoría}}
\newcommand{\@codirector}{} % Inicializar la macro del nombre del codirector para que esté vacía
\newcommand{\@codirectorsex}{} % Inicializar la macro codirector sex para que esté vacía
\newcommand{\@bibcodirector}{} % Inicializar la macro nombre del babero codirector para que esté vacía

\newcommand{\githuburl}[1]{\def\@githuburl{#1}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Comandos para controlar el orden de las portadas
%
% \mostrarPortadaOficial{N}   — posición de la portada oficial de la ETSII (0=no mostrar, 1=primero, 2=segundo)
% \mostrarPortadaNoficial{N}  — posición de la portada no oficial generada por la clase (0=no mostrar, 1=primero, 2=segundo)
%
% Si ambas reciben el mismo valor (distinto de 0), se muestran las dos:
%   primero la No Oficial y luego la Oficial (comportamiento de seguridad).
%
\newcommand{\@posPortadaOficial}{0}
\newcommand{\@posPortadaNoficial}{0}
\newcommand{\mostrarPortadaOficial}[1]{\gdef\@posPortadaOficial{#1}}
\newcommand{\mostrarPortadaNoficial}[1]{\gdef\@posPortadaNoficial{#1}}

\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Idioma
%
\RequirePackage[spanish,es-tabla,es-ucroman]{babel}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Geometría general de las páginas
%
\RequirePackage[
    top=3.5cm,
    bottom=3cm,
    left=2.5cm,
    right=2.5cm,
]{geometry}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Cabeceras y pies de página
%
\RequirePackage{fancyhdr}
\setlength{\headheight}{15.1pt}
\pagestyle{fancy}

% Estilos globales
\fancyhf{}
\fancyhead[L]{\textcolor{schoolcolor}{\sffamily\nouppercase{\rightmark}}}
\fancyhead[R]{\textcolor{schoolcolor}{\sffamily\thepage}}
\renewcommand{\headrulewidth}{0.5pt}

% Estilos en páginas "plain" (e.g. primera de capítulo)
\fancypagestyle{plain}{%
    \fancyhf{}
    \renewcommand{\headrule}{}
    \renewcommand{\footrule}{}
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Estilos de capítulo, sección, ...
%
\RequirePackage{titlesec}

\titleformat{\chapter}%
    {\fontsize{38}{38}}%
    {\sffamily\fontsize{38}{38}\color{schoolcolor}\thechapter.}%
    {0.6em}%
    {\sffamily\fontsize{38}{38}\raggedleft\hspace*{\fill}}
    [\hrule]
\titlespacing*{\chapter}{0pt}{0pt}{25pt}

\titleformat{\section}%
    {}{\sffamily\huge\thesection.}{0.6em}{\sffamily\huge}
\titleformat{\subsection}%
    {}{\sffamily\Large\thesubsection.}{0.6em}{\sffamily\Large}
\titleformat{\subsubsection}%
    {}{\sffamily\large\thesubsubsection.}{0.6em}{\sffamily\large}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Estilos de la tabla de contenidos
%
\RequirePackage{titletoc}
\setcounter{tocdepth}{1}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Fuentes
%
\RequirePackage{fontspec}  % Para importar fuentes externas
\RequirePackage{microtype} % Mejoras tipográficas generales
\setmainfont[
    Path=urjc-report/fonts/Montserrat/,
    Extension=.ttf,
    UprightFont=*-Regular,
    BoldFont=*-SemiBold,
    ItalicFont=*-Italic,
    BoldItalicFont=*-SemiBoldItalic,
]{Montserrat}

\setsansfont[
    Path=urjc-report/fonts/Barlow Condensed/,
    Extension=.ttf,
    UprightFont=*-Medium,
    BoldFont=*-Bold,
    ItalicFont=*-MediumItalic,
    BoldItalicFont=*-BoldItalic,
]{BarlowCondensed}

\setmonofont[
    Path=urjc-report/fonts/Fira Code/,
    Extension=.ttf,
    UprightFont=*-regular,
    BoldFont=*-bold,
]{firacode}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Fórmulas matemáticas
%
\RequirePackage{amsmath}   % Mejoras presentación matemática
\RequirePackage{mathtools} % Más mejoras de presentación matemática
\RequirePackage{amssymb}   % Símbolos matemáticos adicionales

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Configuración de figuras y tablas
%
\RequirePackage{float}      % Mejorar colocación de elementos flotantes
\RequirePackage{tabularx}   % Tablas más configurables
\newcolumntype{C}{%
    >{\centering\arraybackslash}X%
    }                       % Para tener columnas tipo X centradas
\RequirePackage{booktabs}   % Configuraciones para tablas más bonitas
\RequirePackage{caption}    % Mejora de pies de figuras
\RequirePackage{subcaption} % Pies de subfiguras


\DeclareCaptionFormat{caption-urjc}{#1#2~\small #3}
\DeclareCaptionLabelFormat{caption-urjc}{\textbf{#1 #2}}
\DeclareCaptionLabelSeparator{caption-urjc}{.}

\captionsetup{
    format=caption-urjc,
    labelformat=caption-urjc,
    labelsep=caption-urjc,
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Configuración general de espaciados, geometrías y otros
%
\setlength{\parskip}{1em}
\linespread{1.2}
\setlength{\parindent}{0pt}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Configuración para PDF e hipervínculos
%
\RequirePackage[naturalnames]{hyperref}
\makeatletter
\hypersetup{
    pdfauthor={\@author},
    pdftitle={\@title},
    pdfcreator={URJC-TFG-Template v\versionplantilla},
    pdfproducer={},
    breaklinks=true,
    linktoc=all,
    plainpages=false,
    unicode=true,
    colorlinks=true,
    linkcolor={linkcolor},
    citecolor={linkcolor},
}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Estilos de los listados de código fuente
%
\RequirePackage{listings}
\renewcommand{\lstlistingname}{Listado}
\renewcommand*{\lstlistlistingname}{Índice de listados}

\makeatletter
\renewcommand\lstlistoflistings{\bgroup
  \let\contentsname\lstlistlistingname
  \def\l@lstlisting##1##2{\@dottedtocline{1}{1.5em}{2.3em}{##1}{##2}}
  \let\lst@temp\@starttoc \def\@starttoc##1{\lst@temp{lol}}%
  \tableofcontents \egroup}
\makeatother

\definecolor{sbase03}{HTML}{002B36}
\definecolor{sbase02}{HTML}{073642}
\definecolor{sbase01}{HTML}{586E75}
\definecolor{sbase00}{HTML}{657B83}
\definecolor{sbase0}{HTML}{839496}
\definecolor{sbase1}{HTML}{93A1A1}
\definecolor{sbase2}{HTML}{EEE8D5}
\definecolor{sbase3}{HTML}{FDF6E3}
\definecolor{syellow}{HTML}{B58900}
\definecolor{sorange}{HTML}{CB4B16}
\definecolor{sred}{HTML}{DC322F}
\definecolor{smagenta}{HTML}{D33682}
\definecolor{sviolet}{HTML}{6C71C4}
\definecolor{sblue}{HTML}{268BD2}
\definecolor{scyan}{HTML}{2AA198}
\definecolor{sgreen}{HTML}{859900}
\lstset{
    sensitive=true,
    aboveskip=\baselineskip,
    belowskip=\baselineskip,
    frame=lines,
    xleftmargin=\parindent,
    belowcaptionskip=1\baselineskip,
    keywordstyle=\color{scyan},
    commentstyle=\color{sbase1},
    stringstyle=\color{sblue},
    numberstyle=\color{sviolet},
    identifierstyle=\color{sbase00},
    breaklines=true,
    showstringspaces=false,
    tabsize=2,
    columns=fullflexible,
    keepspaces=true,
    basicstyle=\color{sbase00}\ttfamily\small,
}

% Lenguajes adicionales habituales en los TFG
\lstdefinelanguage{Gherkin}{%
    morekeywords={Feature,Scenario,Given,When,Then,And,But,Background,Examples,%
        Característica,Escenario,Antecedentes,Dado,Dada,Cuando,Entonces,Y,Pero,Ejemplos},
    sensitive=true, morecomment=[l]{\#}, morestring=[b]",
}
\lstdefinelanguage{JavaScript}{%
    morekeywords={async,await,break,case,catch,class,const,continue,default,do,%
        else,export,extends,false,finally,for,from,function,if,import,in,let,%
        new,null,return,static,super,switch,this,throw,true,try,typeof,%
        undefined,var,while,interface,type},
    sensitive=true, morecomment=[l]{//}, morecomment=[s]{/*}{*/},
    morestring=[b]', morestring=[b]", morestring=[b]`,
}
\lstdefinelanguage{JSON}{%
    morestring=[b]", sensitive=true, literate={:}{{\textcolor{sorange}{:}}}1,
}
\lstdefinelanguage{YAML}{%
    morekeywords={true,false,null,on}, sensitive=false,
    morecomment=[l]{\#}, morestring=[b]', morestring=[b]",
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Listados condicionales
%
\RequirePackage[
    figure,table,lstlisting
    ]{totalcount}  % Contar las veces que aparecen entradas en listados

\newcommand\conditionalLoF{\iftotalfigures\listoffigures\fi}
\newcommand\conditionalLoT{\iftotaltables\listoftables\fi}
\newcommand\conditionalLoL{\iftotallstlistings\lstlistoflistings\fi}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Licencia de la memoria (configurable con la opción 'licencia')
%
\makeatletter
\ifthenelse{\equal{\@urjc@licencia}{ninguna}}{%
    \newcommand{\licencia}{%
        \begin{center}
            Todos los derechos reservados. No se concede ningún permiso de
            distribución de esta memoria.
        \end{center}
        Maquetada con la plantilla \href{\templaterepository}{\templaterepository}.\\
    }%
}{%
    \edef\@urjc@doclicopts{type={CC},modifier={\@urjc@licencia},version={4.0}}%
    \expandafter\RequirePackage\expandafter[\@urjc@doclicopts]{doclicense}%
    \newcommand{\licencia}{%
        \setlength{\doclicense@hsize}{\linewidth-\doclicense@imagewidth-\doclicense@imagedistance}%
        \begin{center}
            \begin{minipage}{\doclicense@hsize}
                \doclicenseLongText
            \end{minipage}
            \hfill
            \begin{minipage}{\doclicense@imagewidth}\doclicenseImage\end{minipage}
        \end{center}
        \vspace{-1.5em}
        Maquetada con la plantilla \href{\templaterepository}{\templaterepository}.\\
    }%
}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Cajas de la guía didáctica
%
% Todas desaparecen al compilar con la opción guia=false, de modo que la
% versión final queda limpia sin tener que borrar nada a mano.
%
%   guia          ¿Qué hay que contar aquí? (azul)
%   ejemplo       Fragmento de ejemplo o plantilla de redacción (verde)
%   consejo       Buenas prácticas, trucos (ámbar)
%   cuidado       Errores frecuentes detectados por tribunales (rojo)
%   normativa     Lo que exige la normativa de la ETSII/URJC (granate)
%   investigacion Adaptación para TFG de investigación (morado)
%   iagen         Uso de IA generativa / LLM (turquesa)
%
\definecolor{guiacolor}{HTML}{1F5F99}
\definecolor{ejemplocolor}{HTML}{2E7D32}
\definecolor{consejocolor}{HTML}{B7791F}
\definecolor{cuidadocolor}{HTML}{C62828}
\definecolor{normativacolor}{HTML}{7B1E2B}
\definecolor{investigacioncolor}{HTML}{6A1B9A}
\definecolor{iagencolor}{HTML}{00796B}
\definecolor{datoscolor}{HTML}{B35C00}

\newtcolorbox{urjccaja}[3]{%
    enhanced, breakable,
    colback=#1!5!white, colframe=#1,
    boxrule=0pt, leftrule=3pt, arc=0pt, outer arc=0pt,
    left=8pt, right=8pt, top=4pt, bottom=6pt,
    before skip=0.8em, after skip=1em,
    fontupper=\small, parbox=false,
    title={\faIcon{#2}\hspace{0.6em}#3},
    fonttitle=\sffamily\bfseries\large,
    coltitle=#1!85!black, colbacktitle=#1!12!white,
    titlerule=0pt, toptitle=3pt, bottomtitle=1pt,
}

\makeatletter
\newcommand{\@urjc@nuevacaja}[4]{% nombre, color, icono, título por defecto
    \NewEnviron{#1}[1][#4]{%
        \if@urjc@guia
            \begin{urjccaja}{#2}{#3}{##1}\setlength{\parskip}{0.5em}\BODY\end{urjccaja}%
        \fi
    }%
}
\@urjc@nuevacaja{guia}{guiacolor}{compass}{Qué contar aquí}
\@urjc@nuevacaja{ejemplo}{ejemplocolor}{pen-nib}{Ejemplo}
\@urjc@nuevacaja{consejo}{consejocolor}{lightbulb}{Consejo}
\@urjc@nuevacaja{cuidado}{cuidadocolor}{exclamation-triangle}{Error frecuente}
\@urjc@nuevacaja{normativa}{normativacolor}{gavel}{Lo que dice la normativa}
\@urjc@nuevacaja{investigacion}{investigacioncolor}{flask}{Si tu TFG es de investigación}
\@urjc@nuevacaja{iagen}{iagencolor}{robot}{IA generativa}
\@urjc@nuevacaja{datos}{datoscolor}{database}{Si tu TFG trabaja con datos}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Ficha de historia de usuario
%
% \fichaHU{ID}{Título}{Rol}{Sprint}{Prioridad}{Estimación}{Dedicado}{Fecha}
%         {Descripción (Como..., quiero..., para...)}{Criterios de aceptación}
%
\newcommand{\urjcfilaHU}[2]{\textbf{#1} & #2 \\ \hline}
\makeatletter
\newcommand{\fichaHU}[2]{%
    \def\urjcHUid{#1}\def\urjcHUtitulo{#2}\urjc@fichaHUresto
}
\newcommand{\urjc@fichaHUresto}[8]{%
    \begin{table}[htbp]
        \centering\small
        \renewcommand{\arraystretch}{1.25}
        \begin{tabular}{|>{\raggedright\arraybackslash}p{0.24\textwidth}|>{\raggedright\arraybackslash}p{0.66\textwidth}|}
            \hline
            \cellcolor{schoolcolor}\color{white}\textbf{\urjcHUid} &
            \cellcolor{schoolcolor}\color{white}\textbf{\urjcHUtitulo} \\ \hline
            \urjcfilaHU{Rol}{#1}
            \urjcfilaHU{Sprint}{#2}
            \urjcfilaHU{Prioridad}{#3}
            \urjcfilaHU{Estimación}{#4}
            \urjcfilaHU{Tiempo dedicado}{#5}
            \urjcfilaHU{Finalización}{#6}
            \urjcfilaHU{Descripción}{#7}
            \textbf{Criterios de aceptación} & \vspace{-0.9\baselineskip}
                \begin{itemize}\setlength{\itemsep}{0pt}\setlength{\parskip}{0pt}#8\end{itemize}
                \vspace{-0.9\baselineskip}\\ \hline
        \end{tabular}
        \caption{Historia de usuario \urjcHUid: \urjcHUtitulo.}
        \label{hu:\urjcHUid}
    \end{table}%
}
\makeatother

% Marca de trabajo pendiente: se ve siempre (también con guia=false) para
% que no se olvide nada antes del depósito, y deja aviso en el log.
\newcommand{\pendiente}[1]{%
    \PackageWarning{urjc-report}{Pendiente: #1}%
    \colorbox{yellow!60}{\sffamily\small\textbf{PENDIENTE:} #1}%
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Contador de extensión del cuerpo de la memoria
%
% La normativa ETSII fija 40-60 páginas desde la introducción hasta el
% final de las conclusiones (sin apéndices). \extensionmemoria imprime la
% extensión actual (requiere dos compilaciones).
%
\makeatletter
\newcommand{\extensionmemoria}{%
    \IfRefUndefinedExpandable{urjc:fincuerpo}{??}{\getpagerefnumber{urjc:fincuerpo}}%
}
\let\@urjc@oldappendix\appendix
\newif\if@urjc@apendice
\renewcommand{\appendix}{%
    \label{urjc:fincuerpo}\global\@urjc@apendicetrue%
    \@urjc@oldappendix
}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Referencias y bibliografía
%
\RequirePackage[backend=biber, style=ieee, sorting=nyt]{biblatex}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Portada no oficial (generada por la clase, con barra lateral roja)
%
\makeatletter         
\renewcommand\maketitle{{
    \sffamily
    \thispagestyle{empty}
    % Barra lateral izquierda y logo fondo
    \AddToShipoutPicture*{%
        \AtPageLowerLeft{%
            \makebox[1\paperwidth][r]{%
                \includegraphics[width=0.9\paperwidth]{urjc-report/logos/logo-urjc}
            }%
        }
        \put(0,0){%
            \colorbox{schoolcolor}{%
                \parbox[b][\paperheight]{2cm}{\vfill\hfill}
            }%
        }
    }
    \begin{adjustwidth}{1.5cm}{}
        {\large \MakeUppercase{\universityname}}\\*[1em]
        {\large \MakeUppercase{\textbf{\schoolname}}}\\*[1em]
        {\large \MakeUppercase{\reporttype}}\\*[1em]
        {\large \MakeUppercase{\textbf{\degreename}}}
        \vfill
        {\fontsize{38}{38}\selectfont\@title}\\*[0.3cm]
        \vfill
        \parbox[b]{\linewidth}{%
            \normalsize
            \textbf{\@urjc@lblautor}: \@author\\*[1em]
            \textbf{\@urjc@lbltutor}: \@director\\*[1em]
            \@urjc@haycotutor{\textbf{\@urjc@cotutorlabel}: \@codirector\\*[1em]}{}%
            Madrid, \@date
        }
    \end{adjustwidth}
    \normalfont
    \normalsize
}}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Portada oficial de la ETSII
%
% Reproduce el modelo oficial de la URJC (Anexo I):
%   logo centrado, escuela, grado, curso académico, tipo de trabajo,
%   título, autor y tutores.
%
\makeatletter


\newcommand{\makeportadaoficial}{{%
    \clearpage
    \thispagestyle{empty}
    \begin{center}
        % Logo URJC color (EPS → PDF vía epstopdf, o PNG de respaldo)
        % Se intenta primero el EPS en color; si no existe, se usa el PNG.
        % Logo URJC en color. Orden de preferencia: PDF (vectorial, rápido),
        % EPS (vectorial, requiere epstopdf/ghostscript, p. ej. Overleaf) y,
        % como último recurso, el PNG del logo de la escuela.
        \IfFileExists{urjc-report/logos/URJ_logo_Color_POS.pdf}{%
            \includegraphics[width=7cm]{urjc-report/logos/URJ_logo_Color_POS.pdf}%
        }{%
            \IfFileExists{urjc-report/logos/URJ_logo_Color_POS.eps}{%
                \includegraphics[width=7cm]{urjc-report/logos/URJ_logo_Color_POS.eps}%
            }{%
                \includegraphics[width=9cm]{\schoollogo}%
            }%
        }

        \vspace{1.5cm}
        {\large\bfseries\MakeUppercase{Escuela Técnica Superior de Ingeniería Informática}}

        \vspace{0.8cm}
        {\large\bfseries\MakeUppercase{\degreename}}

\vspace{0.5cm}
{\large \bfseries Curso Académico \academicyear}

        \vspace{0.5cm}
        {\large\bfseries \reporttype}

        \vspace{2cm}
        {\Large\bfseries\MakeUppercase{\@title}}

        \vspace{2.5cm}
        \begin{tabular}{rl}
            \textbf{\@urjc@lblautor:}
                & \@author \\[1em]
            \textbf{\ifthenelse{\equal{\@codirector}{}}%
                {\@urjc@lbltutor}%
                {\@urjc@lbltutores}:}
                & \@director
            \@urjc@haycotutor{\\[0.3em] & \@codirector}{}%
        \end{tabular}
    \end{center}
    \clearpage
}}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Lógica de presentación de portadas
%
% Reglas:
%   · Si ambas tienen el mismo valor (≠ 0): NoOficial primero, Oficial después.
%   · Si tienen valores distintos: la de valor 1 va primera, la de valor 2 va segunda.
%   · Si alguna vale 0: no se muestra esa portada.
%
\makeatletter
\newcommand{\@imprimirportadas}{%
    \edef\@posO{\@posPortadaOficial}%
    \edef\@posN{\@posPortadaNoficial}%
    %
    % Caso: ambas con el mismo valor ≠ 0  →  NoOficial primero, Oficial después
    \ifthenelse{%
        \NOT \equal{\@posN}{0} \AND \NOT \equal{\@posO}{0} \AND \equal{\@posN}{\@posO}%
    }{%
        \maketitle%
        \makeportadaoficial%
    }{%
        % Caso general: ordenar por valor 1 → 2
        % Primero imprimimos la que tenga posición 1 (si existe), luego la 2.
        %
        % Posición 1:
        \ifthenelse{\equal{\@posN}{1}}{\maketitle}{}%
        \ifthenelse{\equal{\@posO}{1}}{\makeportadaoficial}{}%
        % Posición 2:
        \ifthenelse{\equal{\@posN}{2}}{\maketitle}{}%
        \ifthenelse{\equal{\@posO}{2}}{\makeportadaoficial}{}%
    }%
}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Licencia
%
\makeatletter
\newcommand\makelicense{{
    \footnotesize
    \clearpage
    \thispagestyle{empty}
    ~\vfill
    \par{
        \textit{\@title}\\
        \reporttype, \today\\
        \textbf{\@urjc@lblautor}: \@author\\
        \textbf{\@urjc@lbltutor}: \@director
        \@urjc@haycotutor{\\\textbf{\@urjc@cotutorlabel}: \@codirector}{}
            \ifthenelse{\isundefined{\@githuburl}}{}{%
                    \ifthenelse{\equal{\@githuburl}{}}{}{%
                       \\\textbf{Repositorio}: \url{\@githuburl}
                    }%
                }%
    }
    
    \par{
        \textbf{\schoolname}\\
        \schooladdress
    }
    \newline
    \hrule
    \par{
        Si deseas citar este trabajo, la entrada completa en \hologo{BibTeX} es la siguiente:

        % El autor es solo el estudiante; los tutores van en la nota
        \texttt{%
            @thesis\{citekey,\\
                title   = \{\@title\},\\
                author  = \{\@bibauthor\},\\
                note    = \{\@urjc@haycotutor{\@urjc@lbltutores}{\@urjc@lbltutor}: \@bibdirector\@urjc@haycotutor{~ y \@bibcodirector}{}\},\\
                institution = \{\universityname, \schoolname\},\\
                year    = \{\the\year\},\\
                month   = \{\the\month\},\\
                type    = \{\reporttype\},\\
                \ifthenelse{\isundefined{\@githuburl}}{}{%
                    \ifthenelse{\equal{\@githuburl}{}}{}{%
                        url    = \{\url{\@githuburl}\},\\
                    }%
                }%
            \}
        }
    }
    \newline
    \hrule
    \vspace*{-0.5cm}\par{\licencia}
 }}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Agradecimientos
%
\makeatletter
\newcommand{\acknowledgements}[1]{\long\gdef\@acknowledgements{#1}}%
\def\@acknowledgements{}
% \ifx (y no \equal) para poder usar \input dentro de \acknowledgements
\newcommand\makeacknowledgements{{
    \ifx\@acknowledgements\@empty\else
        \clearpage
        \thispagestyle{empty}
        \chapter*{Agradecimientos}
        \@acknowledgements
    \fi
}}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Resumen y abstract
%
\makeatletter
\newcommand{\abstract}[2]{%
    \ifthenelse{\equal{#1}{spanish}}{\gdef\@abstractsp{#2}}{}%
    \ifthenelse{\equal{#1}{english}}{\gdef\@abstracten{#2}}{}%
}%
\newcommand{\keywords}[2]{%
    \ifthenelse{\equal{#1}{spanish}}{\gdef\@keywordssp{#2}}{}%
    \ifthenelse{\equal{#1}{english}}{\gdef\@keywordsen{#2}}{}%
}%

\newcommand\makeresumen{{
    \clearpage
    \thispagestyle{empty}
    \chapter*{Resumen}
    \@abstractsp

    \textbf{Palabras clave}: \@keywordssp
}}

\newcommand\makeabstract{{
    \@ifundefined{@abstracten}{}{%
        \clearpage
        \thispagestyle{empty}
        \chapter*{Abstract}
        \@abstracten

        \@ifundefined{@keywordsen}{}{\textbf{Keywords}: \@keywordsen}
    }%
}}

% Declaración de uso de IA generativa (art. 1 del reglamento de TFG de la
% ETSII: el estudiante debe declarar el uso que ha hecho de estas herramientas)
\newcommand{\declaracionIA}[1]{\gdef\@declaracionIA{#1}}
\newcommand\makedeclaracionIA{{
    \@ifundefined{@declaracionIA}{}{%
        \clearpage
        \thispagestyle{empty}
        \chapter*{Declaración de uso de IA generativa}
        \@declaracionIA
    }%
}}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Glosario
%
\RequirePackage[acronym,section,nowarn,toc]{glossaries}
% Hacemos que no haya salto de página entre glosario y siglas
\renewcommand*{\glsclearpage}{}
\makeglossaries

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Cubierta trasera
%
\makeatletter         
\newcommand{\makebackcover}{
    \clearpage
    \thispagestyle{empty}
    \pagecolor{schoolcolor}
    \AddToShipoutPicture*{%
        \put(0,0){%
            \colorbox{black}{%
                \parbox[b][12cm]{\paperwidth}{\vfill\hfill}
            }%
        }
    }
    \vspace*{\fill}
    \begin{center}
        \includegraphics[width=8cm]{\schoollogo}
    \end{center}
}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Elementos del comienzo del documento
%
\makeatletter
\AtBeginDocument{%
    \frontmatter
    \@imprimirportadas
    \makelicense
    \makeacknowledgements
    \makeresumen
    \makeabstract
    \makedeclaracionIA
    
    \frontmatter

    \begingroup
        \tableofcontents
        \conditionalLoF
        \conditionalLoT
        \conditionalLoL
    \endgroup

    \mainmatter
}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Elementos del fin del documento
%
\makeatletter
\AtEndDocument{
    \if@urjc@apendice\else\label{urjc:fincuerpo}\fi
    \backmatter

    \printbibliography
    \chapter*{Índice de términos}
    \printglossaries
    \makebackcover
}
\makeatother

\endinput