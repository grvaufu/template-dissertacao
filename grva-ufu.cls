%% ===========================================================================
%% grva-ufu.cls
%% Modelo LaTeX para TCC, dissertação e tese -- GRVA / FEELT / UFU
%%
%% Cursos atendidos:
%%   - TCC de Engenharia Elétrica e de Engenharia de Computação (FEELT/UFU)
%%   - Mestrado e Doutorado do PPGEELT (FEELT/UFU)
%% Etapas: qualificação, defesa e versão final (após a aprovação).
%% Idiomas: português (pt) e inglês (en).
%%
%% Baseado na classe abnTeX2 (LPPL 1.3c), que por sua vez estende a memoir.
%% Normas consideradas, conferidas no texto oficial: ABNT NBR 14724:2024
%% (versão corrigida 2025), NBR 6023:2025 (via biblatex-abnt, com ajustes),
%% 6024:2012, 6027:2012, 6028:2021, 6033:2022, 6034:2026 e 10520:2023.
%% Também: normas de apresentação tabular do IBGE, Manual do PPGEELT (2024)
%% e regras de TCC da FEELT.
%%
%% Copyright (c) 2026 Grupo de Realidade Virtual e Aumentada - GRVA/UFU
%%
%% Este arquivo pode ser distribuído e/ou modificado sob os termos da
%% LaTeX Project Public License, versão 1.3c ou posterior.
%% ===========================================================================
\NeedsTeXFormat{LaTeX2e}[2022/06/01]
\ProvidesClass{grva-ufu}[2026/12/02 v1.1.0 Modelo GRVA/FEELT/UFU (TCC, dissertacao e tese)]

% ---------------------------------------------------------------------------
% 1. OPÇÕES DA CLASSE
% ---------------------------------------------------------------------------
\RequirePackage{kvoptions}
\RequirePackage{etoolbox}
\SetupKeyvalOptions{family=grva,prefix=grva@opt@}

% tipo de trabalho: tcc-eletrica | tcc-computacao | mestrado | doutorado
\DeclareStringOption[mestrado]{tipo}
% etapa: qualificacao | defesa | final
\DeclareStringOption[defesa]{etapa}
% idioma do texto: pt | en
\DeclareStringOption[pt]{idioma}
% estilo visual: grva (padrão do laboratório) | abnt (ABNT estrito)
\DeclareStringOption[grva]{estilo}
% ajustes finos (por padrão seguem o estilo escolhido)
\DeclareStringOption[auto]{fonte}      % libertine | times
\DeclareStringOption[auto]{titulos}    % capitulo | abnt
\DeclareStringOption[auto]{cabecalho}  % titulo | numero
\DeclareStringOption[auto]{logos}      % sim | nao
% formato do texto: tradicional | artigos (formato alternativo do PPGEELT)
\DeclareStringOption[tradicional]{formato}
% opções liga/desliga
\DeclareBoolOption{frenteverso}      % impressão em frente e verso
\DeclareBoolOption{linhas}           % números de linha (qualificação/defesa)
\DeclareBoolOption{marcadagua}       % marca d'água (qualificação/defesa)
\DeclareBoolOption{referenciaresumo} % referência do trabalho antes dos resumos
% qualquer outra opção é repassada para a abnTeX2/memoir
\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{abntex2}}
\ProcessKeyvalOptions*

% ---------------------------------------------------------------------------
% 2. INTERPRETAÇÃO DAS OPÇÕES
% ---------------------------------------------------------------------------
\newif\ifgrva@tcc
\newif\ifgrva@doutorado
\newif\ifgrva@pos
\newif\ifgrva@en
\newif\ifgrva@estiloabnt
\newif\ifgrva@times
\newif\ifgrva@titulosabnt
\newif\ifgrva@cabecalhonumero
\newif\ifgrva@logos
% condicionais públicas (podem ser usadas no main.tex)
\newif\ifetapaqualificacao
\newif\ifetapadefesa
\newif\ifetapafinal
\newif\ifformatoartigos
\newif\ifidiomaingles
\newif\iftrabalhotcc

\newcommand*{\grva@curso}{}
\newcommand*{\grva@cursoen}{}

% --- tipo
\ifdefstring{\grva@opt@tipo}{tcc-eletrica}{%
  \grva@tcctrue
  \def\grva@curso{Engenharia Elétrica}\def\grva@cursoen{Electrical Engineering}%
}{%
\ifdefstring{\grva@opt@tipo}{tcc-computacao}{%
  \grva@tcctrue
  \def\grva@curso{Engenharia de Computação}\def\grva@cursoen{Computer Engineering}%
}{%
\ifdefstring{\grva@opt@tipo}{mestrado}{%
  \grva@postrue
}{%
\ifdefstring{\grva@opt@tipo}{doutorado}{%
  \grva@postrue\grva@doutoradotrue
}{%
  \ClassError{grva-ufu}{Opcao tipo=\grva@opt@tipo\space invalida}%
    {Use tipo=tcc-eletrica, tcc-computacao, mestrado ou doutorado.}%
  \grva@postrue
}}}}
\ifgrva@tcc\trabalhotcctrue\fi

% --- etapa
\ifdefstring{\grva@opt@etapa}{qualificacao}{\etapaqualificacaotrue}{%
\ifdefstring{\grva@opt@etapa}{defesa}{\etapadefesatrue}{%
\ifdefstring{\grva@opt@etapa}{final}{\etapafinaltrue}{%
  \ClassError{grva-ufu}{Opcao etapa=\grva@opt@etapa\space invalida}%
    {Use etapa=qualificacao, defesa ou final.}%
  \etapadefesatrue
}}}
\ifgrva@tcc
  \ifetapaqualificacao
    \ClassError{grva-ufu}{TCC nao possui etapa de qualificacao}%
      {Para TCC use etapa=defesa ou etapa=final. Continuando como defesa.}%
    \etapaqualificacaofalse\etapadefesatrue
  \fi
\fi

% --- idioma
\ifdefstring{\grva@opt@idioma}{en}{\grva@entrue\idiomainglestrue}{%
\ifdefstring{\grva@opt@idioma}{pt}{}{%
  \ClassError{grva-ufu}{Opcao idioma=\grva@opt@idioma\space invalida}%
    {Use idioma=pt ou idioma=en.}%
}}
\ifgrva@en\def\grva@lang{en}\else\def\grva@lang{pt}\fi

% --- estilo e ajustes finos
\ifdefstring{\grva@opt@estilo}{abnt}{\grva@estiloabnttrue}{%
\ifdefstring{\grva@opt@estilo}{grva}{}{%
  \ClassError{grva-ufu}{Opcao estilo=\grva@opt@estilo\space invalida}%
    {Use estilo=grva ou estilo=abnt.}%
}}
\ifgrva@estiloabnt
  \grva@timestrue\grva@titulosabnttrue\grva@cabecalhonumerotrue\grva@logosfalse
\else
  \grva@timesfalse\grva@titulosabntfalse\grva@cabecalhonumerofalse\grva@logostrue
\fi
\ifdefstring{\grva@opt@fonte}{times}{\grva@timestrue}{}
\ifdefstring{\grva@opt@fonte}{libertine}{\grva@timesfalse}{}
\ifdefstring{\grva@opt@titulos}{abnt}{\grva@titulosabnttrue}{}
\ifdefstring{\grva@opt@titulos}{capitulo}{\grva@titulosabntfalse}{}
\ifdefstring{\grva@opt@cabecalho}{numero}{\grva@cabecalhonumerotrue}{}
\ifdefstring{\grva@opt@cabecalho}{titulo}{\grva@cabecalhonumerofalse}{}
\ifdefstring{\grva@opt@logos}{sim}{\grva@logostrue}{}
\ifdefstring{\grva@opt@logos}{nao}{\grva@logosfalse}{}

% --- formato
\ifdefstring{\grva@opt@formato}{artigos}{\formatoartigostrue}{%
\ifdefstring{\grva@opt@formato}{tradicional}{}{%
  \ClassError{grva-ufu}{Opcao formato=\grva@opt@formato\space invalida}%
    {Use formato=tradicional ou formato=artigos.}%
}}

% --- recursos de apoio só valem antes da versão final
\ifetapafinal
  \ifgrva@opt@linhas
    \ClassWarningNoLine{grva-ufu}{A opcao 'linhas' e ignorada na etapa final}%
    \grva@opt@linhasfalse
  \fi
  \ifgrva@opt@marcadagua
    \ClassWarningNoLine{grva-ufu}{A opcao 'marcadagua' e ignorada na etapa final}%
    \grva@opt@marcadaguafalse
  \fi
\fi

% ---------------------------------------------------------------------------
% 3. CARREGAMENTO DA abnTeX2 E IDIOMAS
% ---------------------------------------------------------------------------
\ifgrva@opt@frenteverso
  \PassOptionsToClass{twoside,openright}{abntex2}
\else
  \PassOptionsToClass{oneside,openany}{abntex2}
\fi
\ifgrva@titulosabnt
  \PassOptionsToClass{chapter=TITLE,section=TITLE,sumario=abnt-6027-2012}{abntex2}
\else
  \PassOptionsToClass{sumario=tradicional}{abntex2}
\fi
% Babel antes da abnTeX2: define o idioma principal do documento. O português
% do Brasil entra como "brazilian": o babel recente (2026) avisa que o nome
% "brazil" está obsoleto. A abnTeX2 ainda pede \RequirePackage[brazil]{babel};
% para isso não virar um conflito de opções, "brazil" é acrescentado à lista
% de opções já carregadas (sem ser processado de novo pelo babel).
\ifgrva@en
  \RequirePackage[brazilian,english,main=english]{babel}
\else
  \RequirePackage[english,brazilian,main=brazilian]{babel}
\fi
\expandafter\edef\csname opt@babel.sty\endcsname{%
  \csname opt@babel.sty\endcsname,brazil}
% A abnTeX2 grava seus nomes em português (Referências, Lista de
% ilustrações, Índice...) em \captionsbrazil; se o babel não tiver definido
% esse nome, eles são repassados a \captionsbrazilian depois da abnTeX2.
\ifdefined\captionsbrazil
  \let\grva@repassarlegendas\relax
\else
  \def\grva@repassarlegendas{\addto\captionsbrazilian{\captionsbrazil}}
\fi
% Notas de rodapé sem hiperlink: com \DocumentMetadata e LaTeX >= 2025-11, o
% ajuste da memoir para o hyperref (memhfixc) cria links para destinos que o
% kernel não gera mais (Hfootnote.N), deixando links quebrados no PDF.
\PassOptionsToPackage{hyperfootnotes=false}{hyperref}
\LoadClass[12pt,a4paper]{abntex2}
\grva@repassarlegendas

% ---------------------------------------------------------------------------
% 4. FONTES
% ---------------------------------------------------------------------------
\RequirePackage[T1]{fontenc}
\RequirePackage{amsmath}
\RequirePackage{amsthm}
\ifgrva@times
  \RequirePackage{newtxtext}
  \RequirePackage{newtxmath}
  % símbolos ausentes na fonte de texto do newtx (evita substituição por
  % fontes em bitmap)
  \DeclareTextCommand{\textmu}{TS1}{\ensuremath{\upmu}}
  \DeclareTextCommand{\textonesuperior}{TS1}{\textsuperscript{1}}
  \DeclareTextCommand{\texttwosuperior}{TS1}{\textsuperscript{2}}
  \DeclareTextCommand{\textthreesuperior}{TS1}{\textsuperscript{3}}
\else
  \RequirePackage[lining]{libertine}
  \RequirePackage[libertine]{newtxmath}
\fi
\RequirePackage[varqu,scaled=0.95]{zi4}   % Inconsolata (código-fonte)
% Apenas protrusão: a expansão de fontes falha (erro fatal) se algum pacote
% recorrer a uma fonte em bitmap.
\RequirePackage[protrusion=true,expansion=false]{microtype}
% Folga de espaçamento para parágrafos que não se ajustam de outro modo (por
% exemplo, com palavras compostas longas como "LLM-supported", que o TeX só
% quebra no hífen): evita linhas que invadem a margem direita. Parágrafos que
% já se ajustam bem não mudam.
\setlength{\emergencystretch}{1.5em}
\RequirePackage{textcase}

% ---------------------------------------------------------------------------
% 5. PACOTES DE USO GERAL
% ---------------------------------------------------------------------------
\RequirePackage{graphicx}
\RequirePackage[table]{xcolor}
\RequirePackage{indentfirst}
\RequirePackage{lastpage}
\RequirePackage{pdfpages}
\RequirePackage{booktabs}
\RequirePackage{multirow}
\RequirePackage{tabularx}
\RequirePackage{longtable}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{siunitx}
\RequirePackage{icomma}
\RequirePackage{csquotes}
\RequirePackage{listings}
\RequirePackage{algpseudocode}
% Cronograma: \marca pinta a célula do período previsto para uma etapa.
\definecolor{grvacronograma}{gray}{0.62}
\newcommand{\marca}{\cellcolor{grvacronograma}}
\ifgrva@opt@linhas\RequirePackage{lineno}\fi
\ifgrva@opt@marcadagua\RequirePackage{draftwatermark}\fi
\ifetapafinal
  \RequirePackage[disable]{todonotes}
\else
  \RequirePackage[textsize=footnotesize]{todonotes}
  \presetkeys{todonotes}{inline}{}
\fi
% As notas ficam no texto (inline); a largura da nota marginal só existe para
% o todonotes não emitir aviso (a margem direita tem 2 cm).
\AddToHook{begindocument/before}{\setlength{\marginparwidth}{2cm}}

% Símbolos Unicode colados diretamente no texto (comum ao copiar de outros
% programas): o pdfLaTeX não os reconhece por padrão. Mapeia letras gregas e
% símbolos matemáticos usuais para os comandos equivalentes.
\ifdefined\DeclareUnicodeCharacter
  \newcommand*{\grva@unicodematem}[2]{\DeclareUnicodeCharacter{#1}{\ensuremath{#2}}}
  \grva@unicodematem{03B1}{\alpha}   \grva@unicodematem{03B2}{\beta}
  \grva@unicodematem{03B3}{\gamma}   \grva@unicodematem{03B4}{\delta}
  \grva@unicodematem{03B5}{\varepsilon}\grva@unicodematem{03B6}{\zeta}
  \grva@unicodematem{03B7}{\eta}     \grva@unicodematem{03B8}{\theta}
  \grva@unicodematem{03BA}{\kappa}   \grva@unicodematem{03BB}{\lambda}
  \grva@unicodematem{03BC}{\mu}      \grva@unicodematem{03BD}{\nu}
  \grva@unicodematem{03BE}{\xi}      \grva@unicodematem{03C0}{\pi}
  \grva@unicodematem{03C1}{\rho}     \grva@unicodematem{03C3}{\sigma}
  \grva@unicodematem{03C4}{\tau}     \grva@unicodematem{03C6}{\varphi}
  \grva@unicodematem{03C7}{\chi}     \grva@unicodematem{03C8}{\psi}
  \grva@unicodematem{03C9}{\omega}   \grva@unicodematem{0393}{\Gamma}
  \grva@unicodematem{0394}{\Delta}   \grva@unicodematem{0398}{\Theta}
  \grva@unicodematem{039B}{\Lambda}  \grva@unicodematem{03A0}{\Pi}
  \grva@unicodematem{03A3}{\Sigma}   \grva@unicodematem{03A6}{\Phi}
  \grva@unicodematem{03A8}{\Psi}     \grva@unicodematem{03A9}{\Omega}
  \grva@unicodematem{2264}{\leq}     \grva@unicodematem{2265}{\geq}
  \grva@unicodematem{2260}{\neq}     \grva@unicodematem{2248}{\approx}
  \grva@unicodematem{2261}{\equiv}   \grva@unicodematem{221D}{\propto}
  \grva@unicodematem{221E}{\infty}   \grva@unicodematem{2211}{\sum}
  \grva@unicodematem{220F}{\prod}    \grva@unicodematem{222B}{\int}
  \grva@unicodematem{221A}{\surd}    \grva@unicodematem{2202}{\partial}
  \grva@unicodematem{2207}{\nabla}   \grva@unicodematem{2208}{\in}
  \grva@unicodematem{2209}{\notin}   \grva@unicodematem{2282}{\subset}
  \grva@unicodematem{2286}{\subseteq}\grva@unicodematem{222A}{\cup}
  \grva@unicodematem{2229}{\cap}     \grva@unicodematem{2200}{\forall}
  \grva@unicodematem{2203}{\exists}  \grva@unicodematem{2205}{\emptyset}
  \grva@unicodematem{2190}{\leftarrow}\grva@unicodematem{2192}{\rightarrow}
  \grva@unicodematem{2194}{\leftrightarrow}\grva@unicodematem{21D2}{\Rightarrow}
  \grva@unicodematem{21D4}{\Leftrightarrow}\grva@unicodematem{2191}{\uparrow}
  \grva@unicodematem{2193}{\downarrow}\grva@unicodematem{22C5}{\cdot}
  \grva@unicodematem{2212}{-}        \grva@unicodematem{2032}{\prime}
\fi

% Travessão das legendas, listas de ilustrações e apêndices/anexos, como nos
% exemplos da NBR 14724:2024 ("Quadro 1 — Título", "APÊNDICE A — TÍTULO").
\DeclareRobustCommand{\grvatravessao}{\textemdash}

% ---------------------------------------------------------------------------
% 6. TEXTOS DEPENDENTES DO IDIOMA
%    \grvatexto{chave}{português}{inglês} define (ou redefine) um texto.
%    \grva@s{chave} imprime o texto no idioma do documento.
% ---------------------------------------------------------------------------
\newcommand{\grvatexto}[3]{%
  \@namedef{grva@str@pt@#1}{#2}\@namedef{grva@str@en@#1}{#3}}
\newcommand{\grva@s}[1]{\@nameuse{grva@str@\grva@lang @#1}}
% versão em caixa alta no modo ABNT (títulos sem número que entram no sumário)
\newcommand{\grva@stoc}[1]{%
  \ifgrva@titulosabnt\texorpdfstring{\MakeTextUppercase{\grva@s{#1}}}{\grva@s{#1}}%
  \else\grva@s{#1}\fi}
\newcommand{\grva@sl}[2]{\@nameuse{grva@str@#1@#2}}% idioma explícito

% --- títulos de elementos (iniciais maiúsculas, como os títulos do texto;
%     no estilo abnt os títulos sem número saem em caixa alta)
\grvatexto{capa}{Capa}{Cover}
\grvatexto{folhaderosto}{Folha de Rosto}{Title Page}
\grvatexto{fichacatalografica}{Ficha Catalográfica}{Cataloging-in-Publication Data}
\grvatexto{folhaaprovacao}{Folha de Aprovação}{Approval Sheet}
\grvatexto{ata}{Ata de Defesa}{Defense Minutes}
\grvatexto{bancaexaminadora}{Banca Examinadora}{Examination Committee}
\grvatexto{dedicatoria}{Dedicatória}{Dedication}
\grvatexto{agradecimentos}{Agradecimentos}{Acknowledgements}
\grvatexto{epigrafe}{Epígrafe}{Epigraph}
\grvatexto{errata}{Errata}{Errata}
\grvatexto{publicacoes}{Publicações}{Publications}
\grvatexto{publicacoesintro}{Os seguintes trabalhos foram publicados ou submetidos
  durante o desenvolvimento desta pesquisa:}{The following works were published
  or submitted during the development of this research:}
\grvatexto{sumario}{Sumário}{Contents}
\grvatexto{listafiguras}{Lista de Figuras}{List of Figures}
\grvatexto{listatabelas}{Lista de Tabelas}{List of Tables}
\grvatexto{listaquadros}{Lista de Quadros}{List of Charts}
\grvatexto{listaalgoritmos}{Lista de Algoritmos}{List of Algorithms}
\grvatexto{listacodigos}{Lista de Códigos}{List of Source Codes}
\grvatexto{listasiglas}{Lista de Abreviaturas e Siglas}{List of Abbreviations and Acronyms}
\grvatexto{listasimbolos}{Lista de Símbolos}{List of Symbols}
\grvatexto{glossario}{Glossário}{Glossary}
% NBR 6034:2026, 6.4 -- o título do índice deve definir sua função/conteúdo
\grvatexto{indice}{Índice de Assuntos}{Subject Index}
\grvatexto{ver}{ver}{see}
\grvatexto{vertambem}{ver também}{see also}
\grvatexto{referencias}{Referências}{References}
\grvatexto{apendice}{Apêndice}{Appendix}
\grvatexto{apendices}{Apêndices}{Appendices}
\grvatexto{anexo}{Anexo}{Annex}
\grvatexto{anexos}{Anexos}{Annexes}
\grvatexto{capitulo}{Capítulo}{Chapter}
\grvatexto{secao}{Seção}{Section}
\grvatexto{subsecao}{Subseção}{Subsection}
\grvatexto{artigo}{Artigo}{Paper}
\grvatexto{referenciaartigo}{Referência}{Reference}
\grvatexto{artigonaoencontrado}{Arquivo PDF do artigo não encontrado}{PDF file of the paper not found}
% --- legendas
\grvatexto{figura}{Figura}{Figure}
\grvatexto{tabela}{Tabela}{Table}
\grvatexto{quadro}{Quadro}{Chart}
\grvatexto{algoritmo}{Algoritmo}{Algorithm}
\grvatexto{codigo}{Código}{Listing}
\grvatexto{equacao}{Equação}{Equation}
\grvatexto{fonte}{Fonte}{Source}
\grvatexto{nota}{Nota}{Note}
% NBR 14724:2024, 5.8/5.9: "elaborado pelo próprio autor ou elaboração
% própria ou o próprio autor" (forma neutra, serve a ilustrações e tabelas)
\grvatexto{elaboradoautor}{elaboração própria.}{prepared by the author.}
% --- rótulos das folhas iniciais
\grvatexto{orientador}{Orientador}{Advisor}
\grvatexto{orientadora}{Orientadora}{Advisor}
\grvatexto{coorientador}{Coorientador}{Co-advisor}
\grvatexto{coorientadora}{Coorientadora}{Co-advisor}
\grvatexto{areaconcentracao}{Área de concentração}{Concentration area}
\grvatexto{dataaprovacao}{Data de aprovação}{Date of approval}
\grvatexto{dataqualificacao}{Data do exame de qualificação}{Qualifying examination date}
\grvatexto{datadefesa}{Data da defesa}{Defense date}
\grvatexto{bancaqualificacaointro}{Proposta avaliada pela seguinte banca
  examinadora:}{Proposal evaluated by the following examination committee:}
\grvatexto{fichapendente}{A ficha catalográfica (gerada pelo Sistema de
  Bibliotecas da UFU) será inserida nesta página na versão final.}{The
  cataloging-in-publication data (issued by the UFU Library System) will be
  inserted on this page in the final version.}
% --- marca d'água
\grvatexto{marcaqualificacao}{VERSÃO PARA QUALIFICAÇÃO}{QUALIFYING VERSION}
\grvatexto{marcadefesa}{VERSÃO PARA A BANCA}{VERSION FOR THE COMMITTEE}

% --- instituição (nomes próprios: mantidos em português nos dois idiomas)
\newcommand*{\grva@universidade}{Universidade Federal de Uberlândia}
\newcommand*{\grva@siglauniversidade}{UFU}
\newcommand*{\grva@unidade}{Faculdade de Engenharia Elétrica}
\newcommand*{\grva@programa}{Programa de Pós-Graduação em Engenharia Elétrica}
\newcommand*{\grva@cursograd}{Curso de Graduação em \grva@curso}
\newcommand{\universidade}[2][\grva@siglauniversidade]{%
  \renewcommand*{\grva@universidade}{#2}\renewcommand*{\grva@siglauniversidade}{#1}}
\newcommand{\unidade}[1]{\renewcommand*{\grva@unidade}{#1}}
\newcommand{\programa}[1]{\renewcommand*{\grva@programa}{#1}}
\newcommand{\curso}[2][]{%
  \renewcommand*{\grva@curso}{#2}%
  \ifstrempty{#1}{}{\renewcommand*{\grva@cursoen}{#1}}}

% ---------------------------------------------------------------------------
% 7. DADOS DO TRABALHO (preenchidos em config/dados.tex)
% ---------------------------------------------------------------------------
\newcommand*{\grva@titulo}{Título do trabalho}
\newcommand*{\grva@subtitulo}{}
\newcommand*{\grva@autor}{Nome do Autor}
\newcommand*{\grva@autorref}{}
\newcommand*{\grva@genero}{m}
\newcommand*{\grva@orientador}{}
\newcommand*{\grva@orientadorgenero}{m}
\newcommand*{\grva@coorientador}{}
\newcommand*{\grva@coorientadorgenero}{m}
\newcommand*{\grva@area}{}
\newcommand*{\grva@local}{Uberlândia}
\newcommand*{\grva@ano}{\the\year}
\newcommand*{\grva@dataqualificacao}{}
\newcommand*{\grva@dataaprovacao}{}
\newcommand*{\grva@arquivoficha}{documentos/ficha-catalografica.pdf}
\newcommand*{\grva@arquivoata}{documentos/ata-defesa.pdf}
\newcommand*{\grva@natureza}{}
\newcommand*{\grva@graumanual}{}
\newcommand{\grva@banca}{}

% \titulo{Título}  /  \subtitulo{Subtítulo}
\renewcommand{\titulo}[1]{\renewcommand*{\grva@titulo}{#1}}
\newcommand{\subtitulo}[1]{\renewcommand*{\grva@subtitulo}{#1}}
% \autor[f]{Nome Completo}   (f = feminino: Mestra, Doutora, Bacharela)
\renewcommand{\autor}[2][m]{%
  \renewcommand*{\grva@autor}{#2}\renewcommand*{\grva@genero}{#1}}
% \autorreferencia{SOBRENOME, Nome}  (usado na referência antes do resumo)
\newcommand{\autorreferencia}[1]{\renewcommand*{\grva@autorref}{#1}}
% \orientador[f]{Profa. Dra. Nome}  /  \coorientador[f]{...}
\renewcommand{\orientador}[2][m]{%
  \renewcommand*{\grva@orientador}{#2}\renewcommand*{\grva@orientadorgenero}{#1}}
\renewcommand{\coorientador}[2][m]{%
  \renewcommand*{\grva@coorientador}{#2}\renewcommand*{\grva@coorientadorgenero}{#1}}
\newcommand{\areaconcentracao}[1]{\renewcommand*{\grva@area}{#1}}
\renewcommand{\local}[1]{\renewcommand*{\grva@local}{#1}}
\newcommand{\ano}[1]{\renewcommand*{\grva@ano}{#1}}
\newcommand{\dataqualificacao}[1]{\renewcommand*{\grva@dataqualificacao}{#1}}
\newcommand{\dataaprovacao}[1]{\renewcommand*{\grva@dataaprovacao}{#1}}
\newcommand{\arquivofichacatalografica}[1]{\renewcommand*{\grva@arquivoficha}{#1}}
\newcommand{\arquivoata}[1]{\renewcommand*{\grva@arquivoata}{#1}}
% \natureza{...} substitui o texto automático da natureza do trabalho
\newcommand{\natureza}[1]{\renewcommand*{\grva@natureza}{#1}}
% \grau{...} substitui o título acadêmico automático (ex.: Mestre em Ciências)
\newcommand{\grau}[1]{\renewcommand*{\grva@graumanual}{#1}}
% \membrobanca[papel]{Prof. Dr. Nome}{Instituição}
\newcounter{grvanbanca}
\newcommand{\membrobanca}[3][]{%
  \stepcounter{grvanbanca}%
  \appto\grva@banca{\grva@imprimirmembro{#1}{#2}{#3}}}

% ---------------------------------------------------------------------------
% 8. TEXTOS COMPOSTOS (natureza, grau, tipo de documento)
% ---------------------------------------------------------------------------
\newcommand*{\grva@sefem}[2]{\ifdefstring{\grva@genero}{f}{#2}{#1}}

% Título acadêmico pretendido
\newcommand{\grva@grau}{%
  \ifdefempty{\grva@graumanual}{%
    \ifgrva@en
      \iftrabalhotcc Bachelor of \grva@cursoen\else
        \ifgrva@doutorado Doctor of Science\else Master of Science\fi\fi
    \else
      \iftrabalhotcc\grva@sefem{Bacharel}{Bacharela} em \grva@curso\else
        \ifgrva@doutorado\grva@sefem{Doutor}{Doutora} em Ciências\else
          \grva@sefem{Mestre}{Mestra} em Ciências\fi\fi
    \fi
  }{\grva@graumanual}}

% Tipo de documento (linha da capa)
\newcommand{\grva@tipodocumento}{%
  \ifgrva@en
    \iftrabalhotcc Bachelor's Thesis\else
      \ifgrva@doutorado
        \ifetapaqualificacao Doctoral Thesis Proposal\else Doctoral Thesis\fi
      \else
        \ifetapaqualificacao Master's Dissertation Proposal\else Master's Dissertation\fi
      \fi\fi
  \else
    \iftrabalhotcc Trabalho de Conclusão de Curso\else
      \ifgrva@doutorado
        \ifetapaqualificacao Proposta de Tese de Doutorado\else Tese de Doutorado\fi
      \else
        \ifetapaqualificacao Proposta de Dissertação de Mestrado\else Dissertação de Mestrado\fi
      \fi\fi
  \fi}

% Natureza do trabalho (folha de rosto e folha de aprovação). No texto em
% inglês, os nomes próprios em português (programa, curso, unidade,
% universidade) são marcados como português, para serem hifenizados pelas
% regras do português ("Gradu-ação", e não "Grad-uação").
\newcommand{\grva@nomept}[1]{\foreignlanguage{brazilian}{#1}}
\newcommand{\grva@naturezaauto}{%
  \ifgrva@en
    \iftrabalhotcc
      Bachelor's thesis presented to the \grva@nomept{\grva@cursograd} of the
      \grva@nomept{\grva@unidade}, \grva@nomept{\grva@universidade}, in partial
      fulfillment of the requirements for the degree of \grva@grau.%
    \else
      \ifetapaqualificacao
        \ifgrva@doutorado Thesis\else Dissertation\fi\ proposal submitted to the
        Qualifying Examination of the \grva@nomept{\grva@programa} of the
        \grva@nomept{\grva@unidade}, \grva@nomept{\grva@universidade}, as part
        of the requirements for the degree of \grva@grau.%
      \else
        \ifgrva@doutorado Thesis\else Dissertation\fi\ presented to the
        \grva@nomept{\grva@programa} of the \grva@nomept{\grva@unidade},
        \grva@nomept{\grva@universidade}, in partial fulfillment of the
        requirements for the degree of \grva@grau.%
      \fi
    \fi
  \else
    \iftrabalhotcc
      Trabalho de Conclusão de Curso apresentado ao \grva@cursograd\ da
      \grva@unidade\ da \grva@universidade, como requisito parcial para
      a obtenção do título de \grva@grau.%
    \else
      \ifetapaqualificacao
        Proposta de \ifgrva@doutorado tese\else dissertação\fi\ submetida ao
        Exame de Qualificação do \grva@programa\ da \grva@unidade\ da
        \grva@universidade, como parte dos requisitos para a obtenção do título
        de \grva@grau.%
      \else
        \ifgrva@doutorado Tese\else Dissertação\fi\ apresentada ao
        \grva@programa\ da \grva@unidade\ da \grva@universidade, como
        requisito parcial para a obtenção do título de \grva@grau.%
      \fi
    \fi
  \fi}
\newcommand{\grva@imprimirnatureza}{%
  \ifdefempty{\grva@natureza}{\grva@naturezaauto}{\grva@natureza}}

% Tipo do trabalho na referência (NBR 6023), ex.: Dissertação (Mestrado em ...)
\newcommand{\grva@tiporeferencia}{%
  \ifgrva@en
    \iftrabalhotcc Bachelor's thesis (Undergraduate in \grva@cursoen)\else
      \ifgrva@doutorado Thesis (Doctorate in Electrical Engineering)\else
        Dissertation (Master's in Electrical Engineering)\fi\fi
  \else
    \iftrabalhotcc Trabalho de Conclusão de Curso (Graduação em \grva@curso)\else
      \ifgrva@doutorado Tese (Doutorado em Engenharia Elétrica)\else
        Dissertação (Mestrado em Engenharia Elétrica)\fi\fi
  \fi}

% Nome do trabalho para usar no texto e nos títulos, conforme o tipo:
%   \nometrabalho -> dissertação | tese | trabalho  (en: dissertation | thesis)
%   \Nometrabalho -> Dissertação | Tese | Trabalho  (inicial maiúscula)
\newcommand*{\nometrabalho}{%
  \ifgrva@en
    \ifgrva@doutorado thesis\else\iftrabalhotcc thesis\else dissertation\fi\fi
  \else
    \ifgrva@doutorado tese\else\iftrabalhotcc trabalho\else dissertação\fi\fi
  \fi}
\newcommand*{\Nometrabalho}{%
  \ifgrva@en
    \ifgrva@doutorado Thesis\else\iftrabalhotcc Thesis\else Dissertation\fi\fi
  \else
    \ifgrva@doutorado Tese\else\iftrabalhotcc Trabalho\else Dissertação\fi\fi
  \fi}

% Área de concentração padrão (PPGEELT)
\AtEndPreamble{%
  \ifgrva@pos
    \ifdefempty{\grva@area}{%
      \ifgrva@en\def\grva@area{Information Processing}%
      \else\def\grva@area{Processamento da Informação}\fi}{}%
  \fi}

% Título completo (com subtítulo precedido de dois-pontos)
\newcommand{\grva@titulocompleto}{%
  \grva@titulo\ifdefempty{\grva@subtitulo}{}{: \grva@subtitulo}}
\newcommand{\grva@titulocompletomaiusc}{%
  \MakeTextUppercase{\grva@titulo}\ifdefempty{\grva@subtitulo}{}{:
    \grva@subtitulo}}

% Comandos de impressão públicos (úteis no texto)
\newcommand{\imprimirtitulocompleto}{\grva@titulocompleto}
\newcommand{\imprimirgrau}{\grva@grau}
\newcommand{\imprimirnatureza}{\grva@imprimirnatureza}

% ---------------------------------------------------------------------------
% 9. LEIAUTE GERAL
% ---------------------------------------------------------------------------
% Margens (NBR 14724): 3 cm superior/esquerda, 2 cm inferior/direita.
% Em frente e verso, a memoir espelha as margens no verso.
\setlrmarginsandblock{3cm}{2cm}{*}
\setulmarginsandblock{3cm}{2cm}{*}
% Cabeçalho (NBR 14724, 5.3): o topo do número da página fica a 2 cm da borda
% superior (linha de base a 63 pt) e o último algarismo, a 2 cm da borda
% direita (alinhado à margem direita da mancha).
\setheadfoot{\onelineskip}{1.5\onelineskip}
\setheaderspaces{*}{0.627cm}{*}
% Altura da mancha: o maior número inteiro de linhas (entrelinha 1,5) que cabe
% entre as margens de 3 cm e 2 cm. O ajuste padrão da memoir arredonda para
% cima e levaria a última linha (e as notas de rodapé) para dentro da margem
% inferior.
\begingroup
  \OnehalfSpacing
  \@tempdima=\textheight
  \advance\@tempdima-\topskip
  \@tempcnta=\@tempdima
  \divide\@tempcnta\baselineskip
  \global\textheight=\topskip
  \global\advance\textheight\@tempcnta\baselineskip
\endgroup
\checkandfixthelayout[fixed]

\setlength{\parindent}{1.25cm}
\setlength{\parskip}{0pt}
\OnehalfSpacing
% notas de rodapé no pé da página também em páginas curtas (fim de capítulo)
\feetatbottom
% Com \DocumentMetadata, o LaTeX recente (latex-lab) troca a rotina de saída
% da memoir pela do núcleo, e o \feetatbottom deixa de valer. O mesmo arranjo
% (texto, espaço, notas, flutuantes do pé) vem então do soquete do núcleo.
\ExplSyntaxOn
\cs_new_protected:Npn \grva@notasnorodape
  {
    \cs_if_exist:NT \socket_if_exist:nT
      {
        \socket_if_exist:nT { build/column/outputbox }
          { \AssignSocketPlug { build/column/outputbox } { space-footnotes-floats } }
      }
  }
\ExplSyntaxOff
\AddToHook{begindocument/before}{\grva@notasnorodape}

% Fonte "menor e uniforme" (citações longas, notas, legendas, fontes, paginação)
\renewcommand{\ABNTEXfontereduzida}{\footnotesize}

% Notas de rodapé: filete de 5 cm a partir da margem esquerda; a partir da
% segunda linha, o texto alinha abaixo da primeira palavra, destacando o
% número da nota (NBR 14724). Redefinido no \begin{document} porque, com
% \DocumentMetadata, o kernel substitui a rotina da memoir.
\renewcommand{\footnoterule}{\kern-3pt\hrule width 5cm height 0.4pt\kern 2.6pt}
\long\def\grva@makefntext#1{%
  \linespread{1}\selectfont   % espaço simples nas notas
  \parindent\z@\noindent
  \hangindent\footmarkwidth\hangafter\@ne
  \hb@xt@\footmarkwidth{\@makefnmark\hss}%
  \ignorespaces#1}
\AddToHook{begindocument/end}{\let\@makefntext\grva@makefntext}

% Páginas só de ilustrações: começam no topo (e não centralizadas).
\setlength{\@fptop}{0pt}
\setlength{\@fpbot}{0pt plus 1fil}

% Numeração de figuras, tabelas e equações por capítulo (ex.: Figura 2.1).
\counterwithin{figure}{chapter}
\counterwithin{table}{chapter}
\counterwithin{equation}{chapter}

% Profundidade de numeração e do sumário
\setsecnumdepth{paragraph}
\ifgrva@titulosabnt
  \settocdepth{paragraph}
\else
  \settocdepth{subsubsection}
\fi

% Unidades (siunitx) conforme o idioma
\ifgrva@en
  \sisetup{exponent-product=\times}
\else
  \sisetup{output-decimal-marker={,}, group-separator={\,},
    exponent-product=\times, list-final-separator={ e },
    list-pair-separator={ e }, range-phrase={ a }}
\fi

% Legendas, como no exemplo da NBR 14724:2024 (5.8):
%   - título acima ("Figura 2.1 -- Título"), centralizado sobre a ilustração,
%     em espaço simples (5.2) e no tamanho do texto;
%   - fonte e notas abaixo, em fonte menor (5.1), alinhadas à margem
%     esquerda da ilustração quando se usa \ilustracao ou \IBGEtab;
%   - "tipo, número de ordem, título, fonte, legenda e notas devem respeitar
%     as margens da ilustração": com \ilustracao e \IBGEtab, o título longo
%     quebra dentro da largura da ilustração.
% Espaços: entre o título e a ilustração e entre a ilustração e a fonte.
\newlength{\grvaespacolegenda}\setlength{\grvaespacolegenda}{10pt}
\newlength{\grvaespacofonte}\setlength{\grvaespacofonte}{4pt}
\DeclareCaptionLabelSeparator{travessao}{\space\grvatravessao\space}
\newcommand{\grva@legendascaption}{%
  \captionsetup{position=top, font={stretch=1}, labelfont=normalfont,
    labelsep=travessao, format=plain, justification=centering,
    singlelinecheck=true, skip=\grvaespacolegenda}}
\grva@legendascaption
\newif\ifgrva@legendaesquerda % dentro de \ilustracao / \IBGEtab
\newif\ifgrva@emfonte         % \fonte e \nota (abnTeX2 usa \@makecaption)
% Com \DocumentMetadata, as versões recentes do LaTeX (2025-11 em diante)
% carregam um módulo próprio de legendas (latex-lab) que ignora o pacote
% caption. Nesse caso, usa-se a implementação abaixo, com o mesmo resultado.
% O separador vem de \captiondelim (a abnTeX2 o troca por ":" em \fonte).
\long\def\grva@makecaption#1#2{%
  % espaços exatos, sem a cola entre linhas do TeX (como o pacote caption)
  \ifgrva@emfonte\vskip\grvaespacofonte\nointerlineskip\fi
  \begingroup
    % forma com * : sem ela, o memoir insere uma linha em branco antes
    \SingleSpacing*%
    % entrelinha da fonte menor (senão a linha da fonte fica afastada)
    \ifgrva@emfonte\ABNTEXfontereduzida\fi
    % struts no início e no fim, como o pacote caption (opção strut=true)
    \sbox\@tempboxa{\strut#1\@contdelim #2\strut}%
    \ifgrva@emfonte
      \ifgrva@legendaesquerda\@tempswatrue
      \else\ifdim\wd\@tempboxa>\hsize\@tempswatrue\else\@tempswafalse\fi\fi
    \else
      \@tempswafalse
    \fi
    \if@tempswa
      % fonte e notas: à esquerda; a partir da 2.ª linha, sob o texto
      \settowidth{\@tempdima}{#1\@contdelim}%
      \noindent\hangindent\@tempdima\hangafter\@ne
      \strut#1\@contdelim #2\strut\par
    \else\ifdim\wd\@tempboxa>\hsize
      % título longo: linhas centralizadas, dentro da largura disponível
      \centering\noindent\strut#1\@contdelim #2\strut\par
    \else
      \global\@minipagefalse
      \hb@xt@\hsize{\hfil\box\@tempboxa\hfil}%
    \fi\fi
  \endgroup
  % \kern: o listings descarta um \vskip neste ponto
  \ifgrva@emfonte\else\kern\grvaespacolegenda\nointerlineskip\fi}
% \fonte e \nota da abnTeX2 passam pelo mesmo mecanismo das legendas;
% a marca \ifgrva@emfonte os distingue do título.
\NewCommandCopy\grva@fonteabntex\fonte
\newif\ifgrva@fontecodigo
\renewcommand{\fonte}[2][\fontename]{%
  \begingroup
    \grva@fontecodigofalse
    \ifgrva@aposcodigo
      % tira o espaço depois do código (belowskip padrão do listings,
      % \medskipamount) e o devolve depois da fonte
      \vskip-\medskipamount
      \grva@legendaesquerdatrue
      \global\grva@aposcodigofalse
      \grva@fontecodigotrue
    \fi
    \grva@emfontetrue
    \captionsetup{position=bottom, skip=\grvaespacofonte, format=hang,
      justification=justified}%
    \ifgrva@legendaesquerda\captionsetup{singlelinecheck=false}\fi
    \grva@fonteabntex[#1]{#2}%
    \ifgrva@fontecodigo\vskip\medskipamount\fi
  \endgroup}
% A abnTeX2 (e o kernel) reconfiguram as legendas no \begin{document};
% reaplica as escolhas acima depois de todos. \configurecaptions (usado por
% \IBGEtab e \ilustracao) só marca que fonte e notas vão à esquerda.
\AddToHook{begindocument/end}{%
  \captiondelim{\space\grvatravessao\space}%
  \grva@legendascaption
  \renewcommand{\configurecaptions}{\grva@legendaesquerdatrue}%
  \@ifpackageloaded{latex-lab-testphase-float}%
    {\let\@makecaption\grva@makecaption}{}%
  % códigos (listings): mesmo título e mesmos espaços das demais ilustrações,
  % com ou sem \DocumentMetadata. O fio superior da moldura do listings sobe
  % (\baselineskip - altura do fio - \lineskip) para compensar a cola entre
  % linhas; com \prevdepth = \lineskip, essa compensação se anula e o fio fica
  % exatamente a \grvaespacolegenda do título.
  \let\lst@makecaption\grva@lstmakecaption}
\long\def\grva@lstmakecaption#1#2{%
  \grva@makecaption{#1}{#2}%
  \ifx\lst@frametshape\@empty\else\prevdepth\lineskip\fi}
% Depois de um código (lstlisting ou \lstinputlisting), a fonte (\fonte,
% \fonteautor) fica a \grvaespacofonte da moldura e alinhada à sua margem
% esquerda, como nas outras ilustrações, e o texto seguinte fica afastado
% dela pelo espaço normal depois do código. Sem fonte, nada muda. A marca
% \ifgrva@aposcodigo some no primeiro parágrafo comum.
\newif\ifgrva@aposcodigo
\lst@AddToHook{DeInit}{%
  \lst@ifdisplaystyle
    \global\grva@aposcodigotrue
    \AddToHookNext{para/begin}{\global\grva@aposcodigofalse}%
  \fi}
% algoritmos ocupam a largura do texto: fonte e notas à margem esquerda
\AddToHook{env/algorithm/begin}{\grva@legendaesquerdatrue}
% subfiguras: legenda abaixo de cada uma; o espaço (6 pt) fica entre a
% subfigura e a legenda, e não depois da legenda
% (NBR 14724:2024, 5.1: legendas e fontes em "tamanho menor e uniforme")
\captionsetup[sub]{font=footnotesize, labelfont=normalfont, position=bottom}

% ---------------------------------------------------------------------------
% 10. NOVAS ILUSTRAÇÕES: QUADRO E ALGORITMO
% ---------------------------------------------------------------------------
\newcommand*{\quadroname}{\grva@s{quadro}}
\newcommand*{\algoritmoname}{\grva@s{algoritmo}}
\newfloat[chapter]{quadro}{loq}{\quadroname}
\newlistof{listofquadros}{loq}{\grva@s{listaquadros}}
\newlistentry[chapter]{quadro}{loq}{0}
\newfloat[chapter]{algorithm}{loa}{\algoritmoname}
\newlistof{listofalgorithms}{loa}{\grva@s{listaalgoritmos}}
\newlistentry[chapter]{algorithm}{loa}{0}

% Pseudocódigo (algpseudocode) com palavras-chave no idioma do texto
\ifgrva@en\else
  \algrenewcommand\algorithmicrequire{\textbf{Entrada:}}
  \algrenewcommand\algorithmicensure{\textbf{Saída:}}
  \algrenewcommand\algorithmicfor{\textbf{para}}
  \algrenewcommand\algorithmicforall{\textbf{para todo}}
  \algrenewcommand\algorithmicdo{\textbf{faça}}
  \algrenewcommand\algorithmicwhile{\textbf{enquanto}}
  \algrenewcommand\algorithmicrepeat{\textbf{repita}}
  \algrenewcommand\algorithmicuntil{\textbf{até que}}
  \algrenewcommand\algorithmicif{\textbf{se}}
  \algrenewcommand\algorithmicthen{\textbf{então}}
  \algrenewcommand\algorithmicelse{\textbf{senão}}
  \algrenewcommand\algorithmicreturn{\textbf{retorne}}
  \algrenewcommand\algorithmicfunction{\textbf{função}}
  \algrenewcommand\algorithmicprocedure{\textbf{procedimento}}
  \algrenewcommand\algorithmicend{\textbf{fim}}
\fi

% Código-fonte (listings)
\lstset{basicstyle=\ttfamily\footnotesize, breaklines=true,
  columns=fullflexible, keepspaces=true, showstringspaces=false,
  % números de linha dentro da mancha (nada na margem esquerda)
  numbers=left, numberstyle=\tiny\color{gray}, numbersep=0.6em,
  xleftmargin=2em, framexleftmargin=2em, frame=tb,
  captionpos=t,
  keywordstyle=\color{blue!60!black}\bfseries,
  commentstyle=\color{green!40!black},
  stringstyle=\color{red!60!black}}
% O listings não trata caracteres UTF-8 de mais de um byte: mapeia os acentos
% do português e alguns símbolos comuns em comentários e textos de código.
\lstset{literate=
  {á}{{\'a}}1 {à}{{\`a}}1 {â}{{\^a}}1 {ã}{{\~a}}1 {é}{{\'e}}1 {ê}{{\^e}}1
  {í}{{\'i}}1 {ó}{{\'o}}1 {ô}{{\^o}}1 {õ}{{\~o}}1 {ú}{{\'u}}1 {ü}{{\"u}}1
  {ç}{{\c c}}1 {Á}{{\'A}}1 {À}{{\`A}}1 {Â}{{\^A}}1 {Ã}{{\~A}}1 {É}{{\'E}}1
  {Ê}{{\^E}}1 {Í}{{\'I}}1 {Ó}{{\'O}}1 {Ô}{{\^O}}1 {Õ}{{\~O}}1 {Ú}{{\'U}}1
  {Ü}{{\"U}}1 {Ç}{{\c C}}1 {ñ}{{\~n}}1 {Ñ}{{\~N}}1
  {°}{{\textdegree}}1 {º}{{\textordmasculine}}1 {ª}{{\textordfeminine}}1
  {µ}{{\textmu}}1 {±}{{\textpm}}1 {€}{{\texteuro}}1 {§}{{\S}}1}
\AtBeginDocument{%
  \renewcommand{\lstlistingname}{\grva@s{codigo}}%
  \renewcommand{\lstlistlistingname}{\grva@s{listacodigos}}%
  \counterwithin{lstlisting}{chapter}%
}

% ---------------------------------------------------------------------------
% 11. FORMATO DAS LISTAS (Figura 2.1 -- Título ........ 12)
% ---------------------------------------------------------------------------
\newlength{\grva@lstnumwidth}
\newcommand{\grva@formatarlista}[2]{% #1 = tipo (figure, table...), #2 = nome
  % a memoir imprime o nome ("Figura ") fora da caixa do número
  \settowidth{\grva@lstnumwidth}{0.00\space\grvatravessao\space}%
  \cftsetindents{#1}{0pt}{\grva@lstnumwidth}%
  \expandafter\renewcommand\csname cft#1name\endcsname{#2\space}%
  \expandafter\renewcommand\csname cft#1aftersnum\endcsname{\space\grvatravessao\space}%
  \expandafter\renewcommand\csname cft#1aftersnumb\endcsname{}%
}
% listings usa um mecanismo próprio para sua lista
\newcommand{\grva@formatarlistacodigos}{%
  \settowidth{\grva@lstnumwidth}{\grva@s{codigo}\space 0.00\space\grvatravessao\space}%
  \renewcommand*{\l@lstlisting}[2]{%
    \@dottedtocline{1}{0pt}{\grva@lstnumwidth}{%
      \let\grva@numberline\numberline
      \def\numberline####1{\grva@numberline{\grva@s{codigo}\space ####1\space\grvatravessao\space}}%
      ##1}{##2}}%
}
\AtBeginDocument{%
  \grva@formatarlista{figure}{\grva@s{figura}}%
  \grva@formatarlista{table}{\grva@s{tabela}}%
  \grva@formatarlista{quadro}{\grva@s{quadro}}%
  \grva@formatarlista{algorithm}{\grva@s{algoritmo}}%
  \grva@formatarlistacodigos
}
% Espaço vertical entre capítulos nas listas: nenhum (lista contínua).
\renewcommand*{\insertchapterspace}{}

% Registro das listas usadas: uma lista só é impressa se tiver itens
% (a informação vem da compilação anterior, via arquivo .aux).
\newcommand{\grva@listausada}[1]{\global\@namedef{grva@usou@#1}{}}
\newcommand{\grva@marcarlista}[1]{%
  \ifcsdef{grva@marcada@#1}{}{%
    \global\@namedef{grva@marcada@#1}{}%
    \immediate\write\@auxout{\string\grva@listausada{#1}}}}
\ifdefined\AddToHookWithArguments
  % LaTeX >= 2023-06: gancho com argumentos (funciona com o hyperref)
  \AddToHookWithArguments{cmd/addcontentsline/before}{\grva@marcarlista{#1}}
\else
  \AtBeginDocument{%
    \pretocmd{\addcontentsline}{\grva@marcarlista{#1}}{}%
      {\ClassWarningNoLine{grva-ufu}{Nao foi possivel monitorar as listas}}}
\fi
\newcommand{\grva@selista}[2]{\ifcsdef{grva@usou@#1}{#2}{}}

% ---------------------------------------------------------------------------
% 12. ESTILOS DE TÍTULOS
% ---------------------------------------------------------------------------
\newif\ifgrva@semnumero
\newlength{\grva@px}\newlength{\grva@py}\newlength{\grva@pyy}
\newlength{\grva@mylen}\newlength{\grva@myhi}
\newlength{\grva@regua}\setlength{\grva@regua}{1pt}
\newcommand{\grva@hrulefill}[1]{\leavevmode\leaders\hrule\@height #1\hfill\kern\z@}

% Nome do capítulo/apêndice/anexo no estilo GRVA
\newcommand{\grva@nomecapitulo}{%
  \ifabntex@apendiceousecao\grva@prefixoapendice\else\grva@s{capitulo}\fi}
\newcommand{\grva@prefixoapendice}{\grva@s{apendice}}

% Fontes do estilo GRVA (inspirado no estilo "Lenny" do fncychap)
\newcommand{\grvafontenomecapitulo}{\fontsize{14}{16}\selectfont\sffamily}
\newcommand{\grvafontenumerocapitulo}{\fontsize{60}{62}\selectfont\rmfamily}
\newcommand{\grvafontetitulocapitulo}{\fontsize{24.88}{30}\selectfont\rmfamily\mdseries}

% Caixa "Capítulo N"
\newcommand{\grva@caixacapitulo}[2]{%
  \settowidth{\grva@px}{\grvafontenomecapitulo #1}\addtolength{\grva@px}{2pt}%
  \settoheight{\grva@py}{\grvafontenomecapitulo #1}\addtolength{\grva@py}{1pt}%
  \settowidth{\grva@mylen}{\grvafontenomecapitulo #1\space\grvafontenumerocapitulo #2}%
  \addtolength{\grva@mylen}{1pt}%
  \settoheight{\grva@pyy}{\grvafontenumerocapitulo #2}\addtolength{\grva@pyy}{-2pt}%
  \setlength{\grva@myhi}{\grva@pyy}\addtolength{\grva@myhi}{-1\grva@py}%
  \par\noindent
  % \SingleSpacing sem *: a linha em branco que o memoir insere no topo da
  % caixa faz parte do desenho (posição do título igual à do modelo LyX)
  \parbox[b]{\textwidth}{\SingleSpacing
    \rule[\grva@py]{\grva@regua}{\grva@myhi}%
    \hskip -\grva@regua
    \rule[\grva@pyy]{\grva@px}{\grva@regua}%
    \hskip -\grva@px
    \raggedright
    \grvafontenomecapitulo #1\space\grvafontenumerocapitulo #2%
    \hskip1pt
    \grva@hrulefill{\grva@regua}%
    \rule{\grva@regua}{\grva@pyy}\par\nobreak
    \vskip -\baselineskip
    \vskip -\grva@pyy
    \hskip \grva@mylen
    \grva@hrulefill{\grva@regua}\par\nobreak
    \vskip \grva@pyy}%
  \par\vskip 20\p@}

\makechapterstyle{grva}{%
  \setlength{\beforechapskip}{20pt}%
  \setlength{\afterchapskip}{36pt}%
  \renewcommand{\chapterheadstart}{\vspace*{\beforechapskip}}%
  \renewcommand{\printchaptername}{}%
  \renewcommand{\chapternamenum}{}%
  \renewcommand{\printchapternum}{%
    \global\grva@semnumerofalse
    \grva@caixacapitulo{\grva@nomecapitulo}{\thechapter}}%
  \renewcommand{\afterchapternum}{}%
  \renewcommand{\printchapternonum}{\global\grva@semnumerotrue}%
  \renewcommand{\printchaptertitle}[1]{%
    \ifgrva@semnumero
      \centering\grvafontetitulocapitulo ##1%
    \else
      \raggedright\grvafontetitulocapitulo ##1%
    \fi}%
  \renewcommand{\afterchaptertitle}{\unskip\par\nobreak\vskip\afterchapskip}%
}

\ifgrva@titulosabnt
  % --- Estilo ABNT: 1 INTRODUÇÃO (negrito, caixa alta, 14 pt) ...
  \renewcommand{\ABNTEXchapterfont}{\rmfamily\bfseries}
  \renewcommand{\ABNTEXchapterfontsize}{\large}
  \renewcommand{\ABNTEXsectionfont}{\rmfamily\mdseries}
  \renewcommand{\ABNTEXsectionfontsize}{\normalsize}
  \renewcommand{\ABNTEXsubsectionfont}{\rmfamily\bfseries}
  \renewcommand{\ABNTEXsubsectionfontsize}{\normalsize}
  \renewcommand{\ABNTEXsubsubsectionfont}{\rmfamily\itshape}
  \renewcommand{\ABNTEXsubsubsectionfontsize}{\normalsize}
  \renewcommand{\ABNTEXsubsubsubsectionfont}{\rmfamily\mdseries}
  \renewcommand{\ABNTEXsubsubsubsectionfontsize}{\normalsize}
  \chapterstyle{abnt}
  \setlength{\afterchapskip}{1.5\onelineskip}
  % a memoir deixa um espaço depois do título ("\printchaptertitle{#1} %");
  % com \DocumentMetadata ele não é descartado no fim do parágrafo e criava
  % uma linha vazia sob títulos de uma linha (+21 pt) e tirava do centro os
  % títulos centralizados (APÊNDICE, listas, sumário)
  \renewcommand{\afterchaptertitle}{\unskip\par\nobreak\vskip\afterchapskip}
  % NBR 14724:2024, 5.2.2 -- subseções "separadas do texto que os precede e
  % que os sucede por um espaço de 1,5 entre as linhas": o mesmo espaço (uma
  % linha em branco de 1,5; 1,241 = entrelinha 1,5 da memoir em 12 pt) antes
  % e depois do título, em todos os níveis
  \setbeforesecskip{-1.241\onelineskip plus -0.2\onelineskip minus -0.1\onelineskip}
  \setaftersecskip{1.241\onelineskip plus 0.2\onelineskip minus 0.1\onelineskip}
  \setbeforesubsecskip{-1.241\onelineskip plus -0.2\onelineskip minus -0.1\onelineskip}
  \setaftersubsecskip{1.241\onelineskip plus 0.2\onelineskip minus 0.1\onelineskip}
  \setbeforesubsubsecskip{-1.241\onelineskip plus -0.2\onelineskip minus -0.1\onelineskip}
  \setaftersubsubsecskip{1.241\onelineskip plus 0.2\onelineskip minus 0.1\onelineskip}
  \setbeforeparaskip{-1.241\onelineskip plus -0.2\onelineskip minus -0.1\onelineskip}
  \setafterparaskip{1.241\onelineskip plus 0.2\onelineskip minus 0.1\onelineskip}
  % NBR 6024:2012, 4.1: indicativo separado do título por um espaço
  \setsecnumformat{\csname the#1\endcsname\space}
  % com \DocumentMetadata, o LaTeX recente usa modelos (latex-lab) para as
  % seções; o separador número--título é a chave separator-b (padrão: 1em)
  \@ifpackageloaded{latex-lab-testphase-sec-template}%
    {\EditTemplateDefaults{headformat}{hang}{separator-b={\space}}}{}
  % seção secundária em CAIXA ALTA, no corpo e no sumário (NBR 6024/6027)
  \NewCommandCopy{\grva@secaooriginal}{\section}
  \RenewDocumentCommand{\section}{s o m}{%
    \IfBooleanTF{#1}%
      {\grva@secaooriginal*{\texorpdfstring{\MakeTextUppercase{#3}}{#3}}}%
      {\IfValueTF{#2}%
        {\grva@secaooriginal[\texorpdfstring{\MakeTextUppercase{#2}}{#2}]%
          {\texorpdfstring{\MakeTextUppercase{#3}}{#3}}}%
        {\grva@secaooriginal{\texorpdfstring{\MakeTextUppercase{#3}}{#3}}}}}
  \renewcommand{\cftchapterfont}{\bfseries}
  \renewcommand{\cftchapterpagefont}{\bfseries}
  \renewcommand{\cftsectionfont}{\normalfont}
  \renewcommand{\cftsectionpagefont}{\normalfont}
  \renewcommand{\cftsubsectionfont}{\bfseries}
  \renewcommand{\cftsubsectionpagefont}{\bfseries}
  \renewcommand{\cftsubsubsectionfont}{\itshape}
  \renewcommand{\cftsubsubsectionpagefont}{\itshape}
  \renewcommand{\cftparagraphfont}{\normalfont}
  \renewcommand{\cftparagraphpagefont}{\normalfont}
  \setlength{\cftbeforechapterskip}{0pt}
\else
  % --- Estilo GRVA: "Capítulo N" decorado e seções em negrito
  \chapterstyle{grva}
  \setsecheadstyle{\normalfont\Large\bfseries\raggedright}
  \setsubsecheadstyle{\normalfont\large\bfseries\raggedright}
  \setsubsubsecheadstyle{\normalfont\normalsize\bfseries\raggedright}
  \setparaheadstyle{\normalfont\normalsize\itshape\raggedright}
  % NBR 14724:2024, 5.2.2: o mesmo espaço (uma linha em branco de 1,5) antes
  % e depois do título das subseções, como no estilo abnt
  \setbeforesecskip{-1.241\onelineskip plus -0.2\onelineskip minus -0.1\onelineskip}
  \setaftersecskip{1.241\onelineskip plus 0.2\onelineskip minus 0.1\onelineskip}
  \setbeforesubsecskip{-1.241\onelineskip plus -0.2\onelineskip minus -0.1\onelineskip}
  \setaftersubsecskip{1.241\onelineskip plus 0.2\onelineskip minus 0.1\onelineskip}
  \setbeforesubsubsecskip{-1.241\onelineskip plus -0.2\onelineskip minus -0.1\onelineskip}
  \setaftersubsubsecskip{1.241\onelineskip plus 0.2\onelineskip minus 0.1\onelineskip}
  \setbeforeparaskip{-1.241\onelineskip plus -0.2\onelineskip minus -0.1\onelineskip}
  \setafterparaskip{1.241\onelineskip plus 0.2\onelineskip minus 0.1\onelineskip}
  \renewcommand{\cftchapterfont}{\bfseries}
  \renewcommand{\cftchapterpagefont}{\bfseries}
  \setlength{\cftbeforechapterskip}{0.6\onelineskip}
  % sem esse espaço antes da 1ª entrada: título do sumário e 1ª linha na
  % mesma distância das outras listas (NBR 14724:2024, 5.2.2)
  \renewcommand{\cfttocbeforelisthook}{\vspace{-\cftbeforechapterskip}}
  % NBR 6027:2012, 5.1/5.2: indicativos alinhados à esquerda e títulos
  % alinhados pela margem do indicativo mais extenso
  \cftsetindents{chapter}{0em}{\cftlastnumwidth}
  \cftsetindents{section}{0em}{\cftlastnumwidth}
  \cftsetindents{subsection}{0em}{\cftlastnumwidth}
  \cftsetindents{subsubsection}{0em}{\cftlastnumwidth}
  \cftsetindents{paragraph}{0em}{\cftlastnumwidth}
\fi
% Travessão também nos títulos e no sumário de apêndices/anexos da abnTeX2
\renewcommand{\ABNTEXcaptiondelim}{\grvatravessao~}% a abnTeX2 já põe espaço antes
\ifgrva@titulosabnt
  % "APÊNDICE A — TÍTULO": o travessão fica no espaço reservado ao indicativo;
  % se o indicativo não couber nele (AA, BB...), usa espaços normais
  \newcommand{\grva@sepapendice}{\hfill\grvatravessao\hfill}
  \cftinsertcode{A}{\renewcommand{\cftchapteraftersnum}{\grva@sepapendice}}
  \renewcommand\chapternumberlinebox[2]{%
    \sbox\@tempboxa{\def\grva@sepapendice{\space\grvatravessao\space}#2}%
    \ifdim\wd\@tempboxa>#1\relax\usebox\@tempboxa\else\hb@xt@#1{#2\hfil}\fi}
\fi
% um só espaço entre "APÊNDICE" e a letra (a abnTeX2 grava dois no sumário)
\renewcommand\@switch[1]{%
  \@writefile{toc}{\renewcommand*{\cftappendixname}{#1\space}}}
% Sumário e listas: títulos longos quebram sem justificar (alinhados à
% esquerda), em vez de invadir a coluna dos números de página
\renewcommand{\@tocrmarg}{2.55em plus1fil}
% Título do sumário e das listas com a mesma fonte dos títulos sem número
\renewcommand{\tocheadstart}{\chapterheadstart}

% ---------------------------------------------------------------------------
% 13. CABEÇALHOS E PAGINAÇÃO
% ---------------------------------------------------------------------------
\newcommand{\grvafontecabecalho}{\footnotesize}
% marca do capítulo (cabeçalho), em caixa alta e baixa:
%   títulos "Capítulo N": "Capítulo 2.  Fundamentação Teórica",
%                         "Apêndice A.  Questionário..."
%   títulos ABNT:         "2 Fundamentação Teórica", "Apêndice A — Questionário..."
%   sem número:           "Referências"
\newcommand{\grva@prefixomarca}{%
  \ifabntex@apendiceousecao\grva@prefixoapendice\space
  \else\ifgrva@titulosabnt\else\chaptername\space\fi\fi}
\newcommand{\grva@sufixomarca}{%
  \ifgrva@titulosabnt
    \ifabntex@apendiceousecao\space\grvatravessao\space\else\space\fi
  \else.\ \ \fi}
\createmark{chapter}{both}{shownumber}{\grva@prefixomarca}{\grva@sufixomarca}
\createmark{section}{right}{nonumber}{}{}

% Somente o número da página (canto superior direito; no verso, esquerdo)
\makepagestyle{grvanumero}
\makeoddhead{grvanumero}{}{}{\grvafontecabecalho\thepage}
\makeevenhead{grvanumero}{\grvafontecabecalho\thepage}{}{}

% Texto do cabeçalho numa só linha. Um título longo demais é cortado entre
% palavras e termina com "..."; para escolher o texto, use
% \chapter[Título completo][Título curto]{Título completo} (o sumário repete
% o título do texto, NBR 6027:2012, 3.4).
% Como a marca traz comandos do babel, o corte é feito pelo próprio TeX: o
% texto é composto num parágrafo da largura disponível (sem hifenização) e
% só a primeira linha é usada.
\newsavebox{\grva@caixacab}
\newsavebox{\grva@linhacab}
\newcommand{\grva@marcacabecalho}[2]{% #1: texto, #2: largura disponível
  \sbox\grva@caixacab{#1}%
  \ifdim\wd\grva@caixacab>#2\relax
    \settowidth\dimen@{\ldots}%
    \setbox\z@\vbox{%
      \hsize\dimexpr#2-\dimen@\relax
      \parindent\z@ \leftskip\z@ \rightskip\z@\@plus1fil
      \parfillskip\z@\@plus1fil \everypar{}%
      \hyphenpenalty\@M \exhyphenpenalty\@M \pretolerance\m@ne \tolerance\@M
      % espaços sem encolhimento: a linha não pode passar da largura
      \spaceskip\fontdimen2\font \xspaceskip\fontdimen2\font
      \noindent#1\par
      % tira as linhas de baixo para cima; a última tirada é a primeira linha
      \global\setbox\grva@linhacab\box\voidb@x
      \loop
        \unskip\unpenalty\setbox\z@\lastbox
      \unless\ifvoid\z@
        \global\setbox\grva@linhacab\box\z@
      \repeat}%
    \hbox{\unhbox\grva@linhacab\unskip\ldots}%
  \else
    \usebox\grva@caixacab
  \fi}
\newcommand{\grva@textocabecalho}{%
  \grvafontecabecalho\itshape
  \settowidth\@tempdima{\grvafontecabecalho\thepage}%
  \@tempdimb=\textwidth
  \advance\@tempdimb-\@tempdima
  \advance\@tempdimb-2em
  \grva@marcacabecalho{\leftmark}{\@tempdimb}}

% Capítulo em itálico + número da página à direita, com fio (como no modelo
% do PPGCO); no verso (frenteverso) o número fica à esquerda
\makepagestyle{grvatitulo}
\makeoddhead{grvatitulo}{\grva@textocabecalho}{}%
  {\grvafontecabecalho\thepage}
\makeevenhead{grvatitulo}{\grvafontecabecalho\thepage}{}%
  {\grva@textocabecalho}
\makeheadrule{grvatitulo}{\textwidth}{\normalrulethickness}

% Elementos textuais (NBR 14724:2024, 5.3: as folhas pré-textuais são
% contadas, mas não numeradas; o número aparece a partir da primeira folha
% do texto, continuando a contagem)
\renewcommand{\textual}{%
  \cleardoublepage
  \ifgrva@cabecalhonumero\pagestyle{grvanumero}\else\pagestyle{grvatitulo}\fi
  \aliaspagestyle{chapter}{grvanumero}%
  \aliaspagestyle{cleared}{empty}%
  \nouppercaseheads
  \bookmarksetup{startatroot}%
  % a primeira menção de cada sigla no texto volta a sair por extenso, mesmo
  % que ela já tenha aparecido nos resumos (NBR 14724:2024, 5.6)
  \glsresetall[\acronymtype]%
  \ifgrva@opt@linhas\linenumbers\fi
}
% Elementos pós-textuais
\renewcommand{\postextual}{%
  \phantompart
  \ifgrva@opt@linhas\nolinenumbers\fi
}

% Títulos sem número (Referências, Glossário...) atualizam o cabeçalho
\AtBeginDocument{%
  \ifgrva@titulosabnt
    % no estilo da abnTeX2, registra se o capítulo atual tem número
    \let\grva@abntprintchapternonum\printchapternonum
    \renewcommand\printchapternonum{\grva@abntprintchapternonum\global\grva@semnumerotrue}%
    % mesma lógica da abnTeX2, sem os espaços espúrios do original
    % ("APÊNDICE A — TÍTULO" com um espaço entre os elementos)
    \renewcommand\printchapternum{%
      \global\grva@semnumerofalse
      \tocprintchapter
      % caixa de largura zero: as gravações no sumário valem, mas o espaço
      % espúrio do \cftinserthook da memoir não aparece no título
      \ifabntex@apendiceousecao\makebox[0pt][l]{\tocinnonumchapter}\fi
      \setboolean{abntex@innonumchapter}{false}%
      \chapnumfont
      \ifabntex@apendiceousecao
        \space\thechapter\space\ABNTEXcaptiondelim
      \else
        \thechapter\space
      \fi}%
  \fi
  \let\grva@printchaptertitle\printchaptertitle
  \renewcommand{\printchaptertitle}[1]{%
    % no cabeçalho, em caixa alta e baixa ("Referências", não "REFERÊNCIAS")
    \ifgrva@semnumero
      \begingroup
        \let\MakeTextUppercase\@firstofone\let\MakeUppercase\@firstofone
        \markboth{#1}{#1}%
      \endgroup
    \fi
    \ifgrva@titulosabnt\grva@tituloabnt{#1}\else\grva@printchaptertitle{#1}\fi
    % sem espaço no fim da linha: no sumário e nas listas, a memoir grava a
    % marca do cabeçalho logo depois do título, e o espaço deslocaria o
    % título centralizado cerca de 2 pt para a esquerda
    \unskip}%
}
% Título numerado no estilo ABNT (NBR 14724:2024, 5.2.2): a partir da 2ª
% linha, alinhado sob a primeira letra do título. Parágrafo com recuo
% pendente (e não \parbox, como na abnTeX2), para o espaço até o texto ser o
% mesmo com uma ou mais linhas. APÊNDICE/ANEXO: centralizado se couber numa
% linha; senão, como no EXEMPLO de 4.2.3.4 (2ª linha sob o título).
\newcommand{\grva@tituloabnt}[1]{%
  \ifgrva@semnumero
    \grva@printchaptertitle{#1}%
  \else
    \chaptitlefont
    \settowidth{\@tempdima}{\printchaptername\printchapternum}%
    \hangindent\@tempdima\hangafter\@ne
    \ifabntex@apendiceousecao
      \settowidth{\@tempdimb}{\ABNTEXchapterupperifneeded{#1}}%
      \ifdim\dimexpr\@tempdima+\@tempdimb\relax>\linewidth
        \raggedright
      \else
        \centering\hangindent\z@
      \fi
    \fi
    \ABNTEXchapterupperifneeded{#1}%
  \fi}

% ---------------------------------------------------------------------------
% 14. LOGOS DA CAPA
%     \logocentral{arquivo}          -> logo no centro da capa ({} desliga)
%     \logosrodape{arq1,arq2,...}    -> logos no rodapé da capa ({} desliga)
% ---------------------------------------------------------------------------
\newcommand*{\grva@logocentral}{figuras/logos/ufu.png}
\newcommand*{\grva@logosrodape}{figuras/logos/feelt.pdf}
\newcommand{\logocentral}[1]{\renewcommand*{\grva@logocentral}{#1}}
\newcommand{\logosrodape}[1]{\renewcommand*{\grva@logosrodape}{#1}}
\newlength{\grvaalturalogocentral}\setlength{\grvaalturalogocentral}{4.6cm}
\newlength{\grvaalturalogosrodape}\setlength{\grvaalturalogosrodape}{1.1cm}

\newcommand{\grva@incluirlogo}[2]{% #1 = arquivo, #2 = altura
  \IfFileExists{#1}%
    {\includegraphics[height=#2,width=0.4\textwidth,keepaspectratio]{#1}}%
    {\fbox{\parbox[c][#2][c]{3cm}{\centering\tiny Logo não encontrado:\\\detokenize{#1}}}}}
\newcommand{\grva@imprimirlogosrodape}{%
  \def\grva@sep{}%
  \@for\grva@arq:=\grva@logosrodape\do{%
    \ifx\grva@arq\@empty\else
      \grva@sep\grva@incluirlogo{\grva@arq}{\grvaalturalogosrodape}%
      \def\grva@sep{\hspace{1.5cm}}%
    \fi}}

% ---------------------------------------------------------------------------
% 15. CAPA
% ---------------------------------------------------------------------------
\newcommand{\grva@instituicaocapa}{%
  \MakeTextUppercase{\grva@universidade}\\
  \MakeTextUppercase{\grva@unidade}\\
  \iftrabalhotcc\MakeTextUppercase{\grva@cursograd}\else
    \MakeTextUppercase{\grva@programa}\fi}

% Rótulo da página no leitor de PDF (hyperref), para páginas sem número
\newcommand{\grva@rotulopdf}[1]{\ifdefined\thispdfpagelabel\thispdfpagelabel{#1}\fi}

\renewcommand{\imprimircapa}{%
  % A capa não é contada nem recebe âncora de página (evita "page.1"
  % duplicada com a folha de rosto); no leitor de PDF aparece como "Capa".
  \begingroup\hypersetup{pageanchor=false}%
  \grva@rotulopdf{\grva@s{capa}}%
  % frente e verso: o verso em branco da capa também é rotulado "Capa"
  \ifgrva@opt@frenteverso
    \AddToHookNext{shipout/after}{\grva@rotulopdf{\grva@s{capa}}}%
  \fi
  \begin{capa}%
    \PRIVATEbookmarkthis{\grva@s{capa}}%
    \centering
    \ifgrva@estiloabnt
      % Ordem da NBR 14724: instituição, autor, título, local, ano.
      % (logos só com a opção logos=sim)
      \SingleSpacing*
      {\normalsize\grva@instituicaocapa\par}%
      \ifgrva@logos
        \ifdefempty{\grva@logocentral}{\vspace{3cm}}{%
          \vspace{1cm}%
          \grva@incluirlogo{\grva@logocentral}{0.7\grvaalturalogocentral}\par
          \vspace{1cm}}%
      \else
        \vspace{3cm}%
      \fi
      {\normalsize\MakeTextUppercase{\grva@autor}\par}%
      \vfill
      {\normalsize\bfseries\grva@titulocompletomaiusc\par}%
      \vfill
      % (a NBR 14724, 4.1.1, não inclui o tipo do trabalho na capa; ele
      % aparece na natureza da folha de rosto)
      \ifgrva@logos
        \ifdefempty{\grva@logosrodape}{}{%
          \vspace{0.9cm}%
          \grva@imprimirlogosrodape\par}%
      \fi
      \vspace{1.5cm}%
      {\normalsize\grva@local\\\grva@ano\par}%
    \else
      % Estilo GRVA: instituição, logo, título, autor, tipo, logos, local, ano.
      {\SingleSpacing*\large\grva@instituicaocapa\par}%
      \ifgrva@logos
        \ifdefempty{\grva@logocentral}{\vspace{3cm}}{%
          \vspace{1.2cm}%
          \grva@incluirlogo{\grva@logocentral}{\grvaalturalogocentral}\par
          \vspace{1.2cm}}%
      \else
        \vspace{3cm}%
      \fi
      \SingleSpacing*
      \vskip\baselineskip % (uma linha em branco antes do título)
      {\Large\bfseries\grva@titulocompletomaiusc\par}%
      \vspace{1.8cm}%
      {\Large\bfseries\grva@autor\par}%
      \vfill
      {\large\itshape\grva@tipodocumento\par}%
      \ifgrva@logos
        \ifdefempty{\grva@logosrodape}{}{%
          \vspace{0.9cm}%
          \grva@imprimirlogosrodape\par}%
      \fi
      \vspace{0.9cm}%
      {\large\grva@local\\\grva@ano\par}%
    \fi
  \end{capa}%
  \endgroup
}

% ---------------------------------------------------------------------------
% 16. FOLHA DE ROSTO (+ ficha catalográfica na versão final)
% ---------------------------------------------------------------------------
% Bloco da natureza: do meio da mancha até a margem direita, espaço simples.
\newcommand{\grva@rotuloorientador}{%
  \ifdefstring{\grva@orientadorgenero}{f}{\grva@s{orientadora}}{\grva@s{orientador}}}
\newcommand{\grva@rotulocoorientador}{%
  \ifdefstring{\grva@coorientadorgenero}{f}{\grva@s{coorientadora}}{\grva@s{coorientador}}}
% Na coluna estreita, "Pós-Graduação" deixava a primeira linha da natureza das
% teses com vãos enormes ("Tese apresentada ao Programa de Pós-"): o TeX não
% hifeniza a parte da palavra que vem depois de um hífen. Dentro do bloco, cada
% hífen do nome do programa vira \babelhyphen{repeat}, que permite quebrar
% também em "Gradu-ação" e, se a quebra cair no próprio hífen, o repete no
% início da linha seguinte ("Pós- / -Graduação"), como manda o Acordo
% Ortográfico de 1990 (Decreto 6.583/2008, Base XX, 6º).
\ExplSyntaxOn
\cs_new_protected:Npn \grva@hifenprograma
  {
    \tl_set_eq:NN \l_tmpa_tl \grva@programa
    \tl_replace_all:Nnn \l_tmpa_tl { - } { \babelhyphen { repeat } }
    \cs_set_eq:NN \grva@programa \l_tmpa_tl
  }
\ExplSyntaxOff
\newcommand{\grva@blocojnatureza}[1]{% #1 = 1 mostra orientadores
  \par\noindent\hfill
  \begin{minipage}{0.5\textwidth}
    \SingleSpacing*\normalsize
    \grva@hifenprograma % (só dentro do bloco: a capa usa o nome em caixa alta)
    \vskip\baselineskip % (uma linha em branco antes da natureza)
    \setlength{\parindent}{0pt}\setlength{\parskip}{0.6\baselineskip}%
    \grva@imprimirnatureza\par
    \ifgrva@pos
      \grva@s{areaconcentracao}: \grva@area\par
    \fi
    \ifnum#1=1
      \ifdefempty{\grva@orientador}{}{%
        \grva@rotuloorientador: \grva@orientador
        \ifdefempty{\grva@coorientador}{}{\\\grva@rotulocoorientador: \grva@coorientador}\par}%
    \fi
  \end{minipage}\par}

% NBR 14724:2024 -- a ficha (verso da folha de rosto) não é contada. No
% modo frente e verso ela ocupa o verso e a contagem segue a paridade.
\newcommand{\grva@naocontarpagina}{%
  \ifgrva@opt@frenteverso\else\addtocounter{page}{-1}\fi}
% Página não contada: rótulo próprio no leitor de PDF, em vez de repetir o
% número da página seguinte
\newcommand{\grva@rotulonaocontada}{%
  \ifgrva@opt@frenteverso\else\grva@rotulopdf{\grva@s{fichacatalografica}}\fi}
\newcommand{\grva@inserirficha}{%
  \IfFileExists{\grva@arquivoficha}{%
    \clearpage
    \begingroup\hypersetup{pageanchor=false}%
    \PRIVATEbookmarkthis{\grva@s{fichacatalografica}}%
    \includepdf[pages=1,pagecommand={\thispagestyle{empty}\grva@rotulonaocontada}]%
      {\grva@arquivoficha}%
    \endgroup
    \grva@naocontarpagina
  }{%
    \iftrabalhotcc\else
      \ClassWarningNoLine{grva-ufu}{Ficha catalografica nao encontrada
        (\grva@arquivoficha). Inserindo pagina provisoria}%
      \clearpage
      \begingroup\hypersetup{pageanchor=false}%
      \thispagestyle{empty}\grva@rotulonaocontada
      \vspace*{\fill}
      \begin{center}
        \fbox{\parbox{0.8\textwidth}{\centering\SingleSpacing*\footnotesize
          \grva@s{fichapendente}}}
      \end{center}
      \vspace*{1cm}
      \clearpage
      \endgroup
      \grva@naocontarpagina
    \fi
  }}

\renewcommand{\imprimirfolhaderosto}{%
  \cleardoublepage
  % A capa não é contada: a folha de rosto é a folha 1.
  \setcounter{page}{1}%
  \PRIVATEbookmarkthis{\grva@s{folhaderosto}}%
  \thispagestyle{empty}%
  \begin{center}
    \SingleSpacing*
    \ifgrva@estiloabnt
      {\normalsize\MakeTextUppercase{\grva@autor}\par}%
      \vspace{3.5cm}%
      {\normalsize\bfseries\grva@titulocompletomaiusc\par}%
    \else
      {\Large\bfseries\MakeTextUppercase{\grva@autor}\par}%
      \vspace{3cm}%
      {\Large\bfseries\grva@titulocompletomaiusc\par}%
    \fi
  \end{center}
  \vspace{2.5cm}
  \grva@blocojnatureza{1}%
  \vfill
  \begin{center}
    \SingleSpacing*
    \ifgrva@estiloabnt\normalsize\else\large\fi
    \grva@local\\\grva@ano\par
  \end{center}
  \ifetapafinal\grva@inserirficha\fi
  \cleardoublepage
}

% ---------------------------------------------------------------------------
% 17. BANCA / FOLHA DE APROVAÇÃO / ATA
%   qualificação -> página "Banca examinadora" (sem assinaturas)
%   defesa       -> folha de aprovação gerada, com linhas de assinatura em branco
%   final        -> PDF da ata assinada (SEI); se não existir, folha gerada
% ---------------------------------------------------------------------------
\newif\ifgrva@assinaturas
\newif\ifgrva@colunaesquerda
% Bloco de assinatura: linha, "nome -- papel" e instituição. Espaço livre
% acima de cada linha, para a assinatura. Os espaços da folha podem encolher
% um pouco (parte "minus") quando título, orientação e banca são longos, para
% que a folha caiba em uma página; se ela já cabe, nada muda.
\newlength{\grvaespacoassinatura}\setlength{\grvaespacoassinatura}{1.6cm minus 0.4cm}
\newcommand{\grva@blocoassinatura}[4]{% largura, papel, nome, instituição
  \parbox[t]{#1}{\centering\SingleSpacing*
    \rule{\linewidth}{0.4pt}\\
    #3\ifstrempty{#2}{}{ \grvatravessao~#2}\\
    #4}}
% Até 4 membros: uma coluna; com mais, duas colunas (cabe em uma página).
\newcommand{\grva@imprimirmembro}[3]{% papel, nome, instituição
  \ifgrva@assinaturas
    \ifnum\value{grvanbanca}>4
      \ifgrva@colunaesquerda
        \par\vspace{\grvaespacoassinatura}\noindent
        \grva@blocoassinatura{0.47\textwidth}{#1}{#2}{#3}\hfill
        \global\grva@colunaesquerdafalse
      \else
        \grva@blocoassinatura{0.47\textwidth}{#1}{#2}{#3}\par
        \global\grva@colunaesquerdatrue
      \fi
    \else
      \par\vspace{\grvaespacoassinatura}\noindent\hfill
      \grva@blocoassinatura{0.75\textwidth}{#1}{#2}{#3}\hfill\null\par
    \fi
  \else
    \item #2\ifstrempty{#1}{}{ \grvatravessao~#1}, #3
  \fi}

\newcommand{\grva@folhaaprovacaogerada}{%
  \cleardoublepage
  \PRIVATEbookmarkthis{\grva@s{folhaaprovacao}}%
  \thispagestyle{empty}%
  \begin{center}
    \SingleSpacing*
    {\MakeTextUppercase{\grva@autor}\par}%
    \vspace{1.2cm minus 0.4cm}%
    {\bfseries\grva@titulocompletomaiusc\par}%
  \end{center}
  \vspace{1cm minus 0.4cm}
  % com o orientador no bloco, como no modelo do Sisbi/UFU e do PPGEELT
  \grva@blocojnatureza{1}%
  \vspace{1cm minus 0.4cm}
  \noindent\grva@s{dataaprovacao}:
  \ifetapafinal
    \ifdefempty{\grva@dataaprovacao}{\rule{5cm}{0.4pt}}{\grva@dataaprovacao}%
  \else
    \rule{5cm}{0.4pt}%
  \fi
  \par\vspace{0.6cm minus 0.2cm}%
  \noindent\textbf{\grva@s{bancaexaminadora}:}\par
  \grva@assinaturastrue
  \global\grva@colunaesquerdatrue
  \grva@banca
  \par
  \vfill
  \cleardoublepage}

\newcommand{\grva@paginabancaqualificacao}{%
  \begin{SingleSpace}
  \pretextualchapter{\grva@s{bancaexaminadora}}%
  \thispagestyle{empty}% como a folha de aprovação, sem número
  \noindent\grva@s{bancaqualificacaointro}
  \begin{itemize}
    \grva@assinaturasfalse
    \grva@banca
  \end{itemize}
  \ifdefempty{\grva@dataqualificacao}{}{%
    \par\vspace{\baselineskip}\noindent
    \grva@s{dataqualificacao}: \grva@dataqualificacao\par}%
  \end{SingleSpace}
  \cleardoublepage}

\newcommand{\imprimirfolhadeaprovacao}{%
  \ifetapaqualificacao
    \grva@paginabancaqualificacao
  \else\ifetapadefesa
    \grva@folhaaprovacaogerada
  \else
    \IfFileExists{\grva@arquivoata}{%
      \cleardoublepage
      \PRIVATEbookmarkthis{\grva@s{ata}}%
      \includepdf[pages=-,pagecommand={\thispagestyle{empty}}]{\grva@arquivoata}%
      \cleardoublepage
    }{%
      \ClassWarningNoLine{grva-ufu}{Ata de defesa nao encontrada
        (\grva@arquivoata). Gerando a folha de aprovacao}%
      \grva@folhaaprovacaogerada
    }%
  \fi\fi}

% ---------------------------------------------------------------------------
% 18. RESUMO E ABSTRACT
%   \begin{resumo} ... \palavraschave{a; b; c} \end{resumo}   (português)
%   \begin{abstract} ... \keywords{a; b; c} \end{abstract}    (inglês)
%   \imprimirresumos{arquivo-resumo}{arquivo-abstract} imprime na ordem certa:
%   primeiro o resumo no idioma do texto, depois o outro.
% ---------------------------------------------------------------------------
\newcommand{\grva@referenciatrabalho}{%
  \ifdefempty{\grva@autorref}{\grva@autor}{\grva@autorref}.
  \textbf{\grva@titulo}\ifdefempty{\grva@subtitulo}{}{: \grva@subtitulo}.
  \grva@ano.
  \pageref*{LastPage}~\ifgrva@opt@frenteverso p.\else f.\fi\space
  \grva@tiporeferencia\ -- \grva@universidade, \grva@local, \grva@ano.}

\newcommand{\grva@inicioresumo}[2]{% #1 = idioma babel, #2 = título
  \pretextualchapter{#2}%
  \begin{otherlanguage*}{#1}%
  % cada resumo é lido isoladamente: a primeira sigla sai por extenso
  \glsresetall[\acronymtype]%
  \ifgrva@opt@referenciaresumo
    {\SingleSpacing*\noindent\grva@referenciatrabalho\par}%
    \vspace{\baselineskip}%
  \fi
  % recuo de parágrafo igual ao do texto: "a apresentação gráfica deve seguir
  % o padrão do documento" (NBR 6028:2021, 3.2)
  }
\newcommand{\grva@fimresumo}{\end{otherlanguage*}\cleardoublepage}

\renewenvironment{resumo}{\grva@inicioresumo{brazilian}{Resumo}}{\grva@fimresumo}
\renewenvironment{abstract}{\grva@inicioresumo{english}{Abstract}}{\grva@fimresumo}

% Palavras-chave: separadas por ponto e vírgula; o ponto final é automático.
\newcommand{\palavraschave}[1]{%
  \par\vspace{\baselineskip}\noindent\textbf{Palavras-chave:} #1.\par}
\newcommand{\keywords}[1]{%
  \par\vspace{\baselineskip}\noindent\textbf{Keywords:} #1.\par}

\newcommand{\imprimirresumos}[2]{%
  \ifgrva@en\input{#2}\input{#1}\else\input{#1}\input{#2}\fi}

% ---------------------------------------------------------------------------
% 19. OUTROS ELEMENTOS PRÉ-TEXTUAIS
% ---------------------------------------------------------------------------
% Dedicatória e epígrafe: texto no pé da página, à direita.
\renewenvironment{dedicatoria}{%
  \cleardoublepage\PRIVATEbookmarkthis{\grva@s{dedicatoria}}%
  \thispagestyle{empty}\vspace*{\fill}%
  \begin{flushright}\begin{minipage}{0.5\textwidth}\itshape\SingleSpacing*}%
  {\end{minipage}\end{flushright}\vspace*{2cm}\cleardoublepage}
\renewenvironment{epigrafe}{%
  \cleardoublepage\PRIVATEbookmarkthis{\grva@s{epigrafe}}%
  \thispagestyle{empty}\vspace*{\fill}%
  \begin{flushright}\begin{minipage}{0.5\textwidth}\SingleSpacing*\raggedleft}%
  {\end{minipage}\end{flushright}\vspace*{2cm}\cleardoublepage}
\renewenvironment{agradecimentos}{\pretextualchapter{\grva@s{agradecimentos}}}%
  {\cleardoublepage}
\renewenvironment{errata}{\pretextualchapter{\grva@s{errata}}\SingleSpacing*}%
  {\cleardoublepage}

% Epígrafe na abertura de um capítulo. NBR 14724:2024, 4.2.1.6: "devem ser
% conforme 5.5" (isto é, a NBR 10520): citação direta entre aspas, com
% chamada autor-data e a obra na lista de referências; tamanho do texto
% (5.1), sem itálico (que seria destaque, 7.1.5).
%   \epigrafecapitulo[p.~15]{Texto da citação.}{chave-bib}
\setlength{\epigraphwidth}{0.55\textwidth}
\setlength{\epigraphrule}{0pt}
\epigraphposition{flushright}
\epigraphtextposition{flushleft}
\epigraphsourceposition{flushright}
\epigraphfontsize{\normalsize}
% O ponto final vai depois da chamada: "Texto" (Autor, ano, p. x). (NBR
% 10520:2023, 7.1); um ponto digitado no fim do texto é retirado.
\ExplSyntaxOn
\tl_new:N \l__grva_epigrafe_tl
\NewDocumentCommand{\epigrafecapitulo}{O{}mm}
  {
    \tl_set:Nn \l__grva_epigrafe_tl {#2}
    \regex_replace_once:nnN { \.\s*\Z } { } \l__grva_epigrafe_tl
    \epigraph
      { \enquote{ \tl_use:N \l__grva_epigrafe_tl } }
      { \tl_if_blank:nTF {#1} { \cite{#3} } { \cite[#1]{#3} } . }
  }
\ExplSyntaxOff

% Citação direta longa (NBR 10520:2023, 7.1.1): recuo de exatamente 4 cm
% (a abnTeX2 somava 4 cm ao recuo padrão das listas, ~5 cm no total).
\renewenvironment*{citacao}[1][default]{%
  \list{}{\setlength{\leftmargin}{\ABNTEXcitacaorecuo}%
    \setlength{\rightmargin}{\z@}\setlength{\listparindent}{\z@}}%
  \ABNTEXfontereduzida
  \item[]%
  \begin{SingleSpace}%
  \ifthenelse{\not\equal{#1}{default}}{\itshape\selectlanguage{#1}}{}%
}{%
  \end{SingleSpace}%
  \endlist}

% Subalíneas começam por travessão (NBR 6024:2012, 4.3 a). Alíneas e
% subalíneas na entrelinha do texto (1,5), sem espaço a mais entre os itens
% nem antes/depois das subalíneas (NBR 14724:2024, 5.2). O \setlist de um
% nível substitui o da abnTeX2 para esse nível; por isso, os espaços são
% repetidos aqui junto com o rótulo.
\setlist[alineas,2]{label={\grvatravessao},topsep=0pt,itemsep=0pt,parsep=0pt}
\setlist[subalineas,1]{label={\grvatravessao},topsep=0pt,itemsep=0pt,parsep=0pt}
\setlist[alineas]{parsep=0pt}
\setlist[subalineas]{parsep=0pt}

% ---------------------------------------------------------------------------
% 20. LISTAS E SUMÁRIO
% ---------------------------------------------------------------------------
\newcommand{\grva@imprimirlista}[2]{% #1 = extensão, #2 = comando
  \grva@selista{#1}{%
    \pdfbookmark[0]{\csname grva@titulolista@#1\endcsname}{grva@lista@#1}%
    #2\cleardoublepage}}
\@namedef{grva@titulolista@lof}{\grva@s{listafiguras}}
\@namedef{grva@titulolista@loq}{\grva@s{listaquadros}}
\@namedef{grva@titulolista@loa}{\grva@s{listaalgoritmos}}
\@namedef{grva@titulolista@lol}{\grva@s{listacodigos}}
\@namedef{grva@titulolista@lot}{\grva@s{listatabelas}}

\newcommand{\imprimirlistas}{%
  \grva@imprimirlista{lof}{\listoffigures*}%
  \grva@imprimirlista{loq}{\listofquadros*}%
  \grva@imprimirlista{loa}{\listofalgorithms*}%
  \grva@imprimirlista{lol}{\grva@listadecodigos}%
  \grva@imprimirlista{lot}{\listoftables*}%
  \imprimirsiglas
  \imprimirsimbolos}

% lista de códigos (listings) sem entrada no sumário
\newcommand{\grva@listadecodigos}{%
  \begingroup
    \let\contentsname\lstlistlistingname
    \let\grva@starttoc\@starttoc
    \def\@starttoc##1{\grva@starttoc{lol}}%
    \tableofcontents*%
  \endgroup}

\newcommand{\imprimirsumario}{%
  \pdfbookmark[0]{\contentsname}{grva@sumario}%
  \tableofcontents*%
  \cleardoublepage}

% Títulos das listas conforme o idioma (aplicados pelo babel)
\newcommand{\grva@legendas}{%
  \renewcommand{\contentsname}{\grva@s{sumario}}%
  \renewcommand{\listfigurename}{\grva@s{listafiguras}}%
  \renewcommand{\listtablename}{\grva@s{listatabelas}}%
  \renewcommand{\figurename}{\grva@s{figura}}%
  \renewcommand{\tablename}{\grva@s{tabela}}%
  \renewcommand{\bibname}{\grva@s{referencias}}%
  \renewcommand{\refname}{\grva@s{referencias}}%
  \renewcommand{\indexname}{\grva@stoc{indice}}%
  \renewcommand{\seename}{\grva@s{ver}}%
  \renewcommand{\alsoname}{\grva@s{vertambem}}%
  \renewcommand{\appendixname}{\MakeTextUppercase{\grva@s{apendice}}}%
  \renewcommand{\fontename}{\grva@s{fonte}}%
  \renewcommand{\notaname}{\grva@s{nota}}%
  \renewcommand{\listadesiglasname}{\grva@s{listasiglas}}%
  \renewcommand{\listadesimbolosname}{\grva@s{listasimbolos}}%
  \renewcommand{\apendicename}{\MakeTextUppercase{\grva@s{apendice}}}%
  \renewcommand{\apendicesname}{\grva@s{apendices}}%
  \renewcommand{\anexoname}{\MakeTextUppercase{\grva@s{anexo}}}%
  \renewcommand{\anexosname}{\grva@s{anexos}}%
  \renewcommand{\agradecimentosname}{\grva@s{agradecimentos}}%
  \renewcommand{\errataname}{\grva@s{errata}}%
  \renewcommand{\folhaderostoname}{\grva@s{folhaderosto}}%
}
\addto\captionsbrazilian{\grva@legendas}
\addto\captionsenglish{\grva@legendas}

% Fonte da ilustração/tabela: \fonte{...} (abnTeX2) e atalho \fonteautor
\newcommand{\fonteautor}{\fonte{\grva@s{elaboradoautor}}}
% \ilustracao{legenda}{conteúdo}{fonte e notas}: como o \IBGEtab, faz título,
% fonte e notas respeitarem as margens da ilustração (NBR 14724:2024, 5.8).
\newsavebox{\grva@ilustracaobox}
\newcommand{\ilustracao}[3]{%
  \sbox{\grva@ilustracaobox}{#2}%
  \centering
  \parbox{\wd\grva@ilustracaobox}{%
    \configurecaptions
    #1\par
    \usebox{\grva@ilustracaobox}\par
    #3}\par}

% ---------------------------------------------------------------------------
% 21. APÊNDICES E ANEXOS
% ---------------------------------------------------------------------------
\let\grva@abntapendices\apendices
\let\grva@abntanexos\anexos
\renewcommand{\apendices}{%
  \cleardoublepage
  \renewcommand{\grva@prefixoapendice}{\grva@s{apendice}}%
  \grva@abntapendices
  \grva@letrasapendice
  \crefalias{chapter}{appendix}% \cref -> "Apêndice A"
  \grva@tocapendice{\apendicename}%
}
\renewcommand{\anexos}{%
  \cleardoublepage
  \renewcommand{\grva@prefixoapendice}{\grva@s{anexo}}%
  \grva@abntanexos
  \grva@letrasapendice
  \crefalias{chapter}{anexo}% \cref -> "Anexo A"
  \grva@tocapendice{\anexoname}%
}
% NBR 14724:2024, 4.2.3.3/4.2.3.4: esgotadas as letras do alfabeto, usam-se
% letras maiúsculas dobradas (A, ..., Z, AA, BB, ...).
\newcommand*{\grva@letradobrada}[1]{%
  \ifnum#1>26 \@Alph{\numexpr#1-26\relax}\@Alph{\numexpr#1-26\relax}%
  \else\@Alph{#1}\fi}
\newcommand{\grva@letrasapendice}{%
  \renewcommand{\thechapter}{\grva@letradobrada{\value{chapter}}}}
% No sumário: "APÊNDICE A -- Título", com recuo suficiente para o rótulo.
\newcommand{\grva@tocapendice}[1]{%
  \ifgrva@titulosabnt\else
    \addtocontents{toc}{\protect\renewcommand*{\protect\cftchapteraftersnum}%
      {\protect\space\protect\grvatravessao}}%
    \addtocontents{toc}{\protect\settowidth{\protect\cftchapternumwidth}%
      {\protect\cftchapterfont MM\space\protect\grvatravessao\space}}%
  \fi}

% ---------------------------------------------------------------------------
% 22. REFERÊNCIAS (biblatex-abnt + biber)
% ---------------------------------------------------------------------------
\RequirePackage[style=abnt,backend=biber,backref=false,hyperref=true]{biblatex}
% @standard (norma técnica): o biblatex-abnt não tem modelo próprio e usaria o
% de @misc com um aviso; o apelido dá o mesmo resultado, sem o aviso
\DeclareBibliographyAlias{standard}{misc}
% NBR 10520:2023 -- sobrenomes em caixa alta e baixa nas chamadas de citação:
% (Silva, 2020); Silva e Souza (2021). Na lista de referências (NBR 6023)
% os sobrenomes continuam em caixa alta.
\renewcommand*{\NormalOrACCiteOrSCCite}[1]{#1}
\DeclareFieldFormat{uppercasecite}{#1}
% NBR 10520:2023, 6.1.7 e 6.1.8 -- várias obras na mesma chamada: autores em
% ordem alfabética e, para o mesmo autor, datas em ordem cronológica:
% (Costa, 2017; Silva, 2019, 2021). As citações usam a ordem nome-ano-título;
% a lista de referências mantém a ordem alfabética da NBR 6023 (nome-título).
\DeclareSortingTemplate{grvanyt}{%
  \sort{\field{presort}}%
  \sort[final]{\field{sortkey}}%
  \sort{\field{sortname}\field{holder}\field{author}\field{editor}%
    \field{organization}\field{sorttitle}\field{issuetitle}\field{title}}%
  \sort{\field{sortyear}\field{year}}%
  \sort{\field{sorttitle}\field{issuetitle}\field{title}\field{subtitle}}%
  \sort{\field[padside=left,padwidth=4,padchar=0]{volume}\literal{0000}}}
\ExecuteBibliographyOptions{sorting=grvanyt,sortcites=true}
% NBR 10520:2023, 6.1.5 -- iniciais dos prenomes só quando coincidem
% sobrenome e data (e prenomes por extenso se as iniciais coincidirem)
\ExecuteBibliographyOptions{uniquename=minyearfull}
% Mesmo autor e mesmo ano: (Silva, 2020a, 2020b), datas completas separadas
% por vírgula, como nos exemplos da NBR 10520 (e não "2020a,b").
\xpatchbibmacro{cite}{\setunit{\addcomma}\usebibmacro{cite:extradate}}
  {\setunit{\compcitedelim}\usebibmacro{cite:labeldate+extradate}}{}
  {\ClassWarningNoLine{grva-ufu}{Nao foi possivel ajustar as datas em \string\cite}}
\xpatchbibmacro{textcite}{\setunit{\addcomma}\usebibmacro{cite:extradate}}
  {\setunit{\compcitedelim}\usebibmacro{cite:labeldate+extradate}}{}
  {\ClassWarningNoLine{grva-ufu}{Nao foi possivel ajustar as datas em \string\textcite}}
\xpatchbibmacro{textcitestar}{\setunit{\addcomma}\usebibmacro{cite:extradate}}
  {\setunit{\compcitedelim}\usebibmacro{cite:labeldate+extradate}}{}
  {\ClassWarningNoLine{grva-ufu}{Nao foi possivel ajustar as datas em \string\textcite*}}
% "apud" em itálico, como nos exemplos da NBR 10520:2023. A chave é declarada
% aqui porque o english-abnt.lbx herda as definições do usuário antes de
% declará-la (\NewBibliographyString ignora chaves já existentes).
% As definições em português valem para "brazilian" (o nome passado ao
% babel) e para "brazil" (o nome antigo, ainda aceito em \foreignlanguage):
% o biblatex aplica as do idioma em uso, e o lbx brazil-abnt redefine as
% cadeias herdadas de brazilian.
\NewBibliographyString{apud}
\DefineBibliographyStrings{brazilian}{apud={\mkbibemph{apud}}}
\DefineBibliographyStrings{brazil}{apud={\mkbibemph{apud}}}
\DefineBibliographyStrings{english}{apud={\mkbibemph{apud}}}
% NBR 10520:2023, 7.3 -- citação de citação: a lista de referências traz
% somente a fonte consultada. A obra original citada apenas por \apud ou
% \textapud fica fora da lista (se também for citada diretamente, entra).
\DeclareBibliographyCategory{grvaapud}
\DeclareBibliographyCategory{grvadireta}
\newcommand{\grva@categoria}[1]{%
  \edef\grva@tmp{\noexpand\addtocategory{#1}{\thefield{entrykey}}}\grva@tmp}
\AtEveryCitekey{%
  \ifdef\grva@emapud
    {\ifnumless{\value{multicitecount}}{\value{multicitetotal}}%
       {\grva@categoria{grvaapud}}{\grva@categoria{grvadireta}}}%
    {\ifdef\grva@apudoriginal
       {\edef\grva@tmp{\thefield{entrykey}}%
        \ifdefstrequal{\grva@tmp}{\grva@apudoriginal}%
          {\grva@categoria{grvaapud}}{\grva@categoria{grvadireta}}}%
       {\grva@categoria{grvadireta}}}}
% \@apud da biblatex-abnt, com a marcação "dentro de \apud" (local à citação)
\DeclareCiteCommand{\@apud}%
  {\def\grva@emapud{}%
   \usebibmacro{cite:init}%
   \iffieldundef{prenote}{}{%
     \ifnumgreater{\value{multicitetotal}}{1}{%
       \usebibmacro{prenote}%
     }{%
       \printfield[uppercasecite]{prenote}%
       \isdot\addspace\bibstring{apud}\addspace
     }%
   }}%
  {\usebibmacro{citeindex}%
   \usebibmacro{apud}}%
  {\setunit{\multicitedelim}}%
  {\usebibmacro{postnote}}
% \textapud da biblatex-abnt, idem (marca a obra original, #3)
\RenewDocumentCommand{\textapud}{o o m o o m}{%
  \begingroup\def\grva@apudoriginal{#3}%
  \citelastname{#3}\addspace
  \mkbibparens{%
    \IfNoValueTF{#2}%
      {\IfNoValueTF{#1}{\citeyearorsh*{#3}}{\citeyearorsh*[#1]{#3}}}%
      {\citeyearorsh*[#1][#2]{#3}}\addspace
    \IfNoValueTF{#5}%
      {\IfNoValueTF{#4}%
        {\plaincite[\blx@imc@bibxstring{apud}][]{#6}}%
        {\plaincite[\blx@imc@bibxstring{apud}][#4]{#6}}}%
      {\cite[\blx@imc@bibxstring{apud} #4][#5]{#6}}}%
  \endgroup}
% Autor e ano avulsos, para usar dentro da frase (NBR 10520:2023, 6.1.3: a
% autoria entre parênteses vai sempre com a data): \citeauthor{x} dá
% "Silva e Souza" (forma narrativa, sem parênteses) e \citeyear{x} dá
% "2020b" (com a letra de 6.1.6). As formas com * ficam iguais.
\newcommand{\grva@citeautorini}{%
  \boolfalse{citetracker}\boolfalse{pagetracker}%
  \usebibmacro{prenote}%
  \let\mkbibnamefamily\origmkbibnamefamily
  \let\mkbibnamegiven\origmkbibnamegiven
  \let\mkbibnameprefix\origmkbibnameprefix
  \let\mkbibnamesuffix\origmkbibnamesuffix
  \renewcommand*{\finalnamedelim}{\addspace\bibstring{and}\addspace}%
  \renewcommand*{\multinamedelim}{\addcomma\addspace}}
\newcommand{\grva@citeautor}{%
  \ifciteindex{\indexnames{labelname}}{}%
  \ifnameundef{labelname}%
    {\usebibmacro{cite:label}}%
    {\printtext[bibhyperref]{\printnames[textlabelname]{labelname}}}}
\DeclareCiteCommand{\citeauthor}{\grva@citeautorini}{\grva@citeautor}%
  {\multicitedelim}{\usebibmacro{postnote}}
\DeclareCiteCommand*{\citeauthor}{\grva@citeautorini}{\grva@citeautor}%
  {\multicitedelim}{\usebibmacro{postnote}}
% (\citelastname é o nome usado por \textapud)
\DeclareCiteCommand{\citelastname}{\usebibmacro{cite:init}\grva@citeautorini}%
  {\grva@citeautor}{\multicitedelim}{\usebibmacro{postnote}}
\newcommand{\grva@citeanoini}{%
  \boolfalse{citetracker}\boolfalse{pagetracker}\usebibmacro{prenote}}
\DeclareCiteCommand{\citeyear}{\grva@citeanoini}%
  {\usebibmacro{cite:labeldate+extradate}}{\multicitedelim}{\usebibmacro{postnote}}
\DeclareCiteCommand*{\citeyear}{\grva@citeanoini}%
  {\usebibmacro{cite:labeldate+extradate}}{\multicitedelim}{\usebibmacro{postnote}}
\DeclareCiteCommand*{\citeyearorsh}{\grva@citeanoini}%
  {\iffieldundef{shorthand}%
     {\usebibmacro{cite:labeldate+extradate}}%
     {\printfield[bibhyperref]{shorthand}}}%
  {\multicitedelim}{\usebibmacro{postnote}}
% NBR 10520:2023, 6.1.5, EXEMPLOS 3 e 4 -- na frase, "O. Barbosa (1958)"
% quando as iniciais bastam e "Cássio Barbosa (1965)" quando não bastam
\DeclareNameFormat{textlabelname}{%
  \ifcase\value{uniquename}%
    \usebibmacro{name:family}{\namepartfamily}{\namepartgiven}%
      {\namepartprefix}{\namepartsuffix}%
  \or
    \usebibmacro{name:given-family}{\namepartfamily}{\namepartgiveni}%
      {\namepartprefix}{\namepartsuffixi}%
  \or
    \usebibmacro{name:given-family}{\namepartfamily}{\namepartgiven}%
      {\namepartprefix}{\namepartsuffix}%
  \fi
  \usebibmacro{name:andothers}}
% Em inglês, sem a vírgula antes de "and" ("Cruz, Correa and Costa"), como
% "Cruz, Correa e Costa" nos exemplos da NBR 10520
\DefineBibliographyExtras{english}{\protected\def\finalandcomma{}}
% NBR 10520:2023, 6.1.6 -- as letras de mesmo autor e ano ("2020a") também
% na lista de referências, para a chamada corresponder à referência
\ExecuteBibliographyOptions{extradate=true}
\defbibcheck{grvaconsultada}{%
  \ifcategory{grvaapud}{\ifcategory{grvadireta}{}{\skipentry}}{}}
% NBR 10520:2023, 6.1.1.4 -- entrada pelo título: "(Inglês, 2012)" quando o
% título tem uma só palavra; "(Anteprojeto [...], 1987)" e "(A flor [...],
% 1995)" quando tem mais (o artigo ou monossílabo inicial leva a palavra
% seguinte)
\def\grva@primeirapalavra#1 #2\@nil{%
  \grva@seinicial{#1}%
    {#1\ifblank{#2}{}{ \grva@primeirapalavra#2\@nil}}%
    {\@removecomma#1,\@nil\ifblank{#2}{}{\addspace\mbox{[...]}}}}
\DeclareFieldFormat{firstword}{\normalfont\grva@primeirapalavra#1 \@nil\isdot}
\DefineBibliographyStrings{brazilian}{bibliography={Referências},references={Referências}}
\DefineBibliographyStrings{brazil}{bibliography={Referências},references={Referências}}
\DefineBibliographyStrings{english}{bibliography={References},references={References}}
% DOI e URL na mesma fonte do texto
\urlstyle{same}
% NBR 6023:2025 -- DOI registrado como endereço completo:
%   DOI: https://doi.org/10.xxxx/xxxxx
% O campo doi do .bib pode ser informado com ou sem o prefixo https://doi.org/.
% NBR 6023:2025, 7.1.2 -- trabalho acadêmico termina com "local, ano" da
% apresentação: se eventdate não for informado, usa o ano do trabalho.
\DeclareSourcemap{\maps[datatype=bibtex]{%
  \map{%
    \step[fieldsource=doi,match=\regexp{\A\s*(?:https?://)?(?:dx\.)?doi\.org/},replace={}]%
    \step[fieldsource=doi,match=\regexp{\A\s*(?:doi|DOI):\s*},replace={}]}%
  % Campos comuns em .bib exportados pelo Zotero e por bases on-line:
  % - language: a NBR 6023 não traz o idioma entre os elementos ("en." saía
  %   em toda entrada);
  % - editor e publisher em @article: não são elementos do artigo (7.7.5); o
  %   editor saía como "Edição:"/"Ed. by" e a editora no lugar do local;
  % - month por extenso ou abreviado (jan, January, fev...): vira número, que
  %   o biber espera (cada mês em texto gerava um aviso);
  % - eventdate: só o ano de realização do evento (7.8.4.1); um intervalo de
  %   datas saía quebrado ("10 Dec.-152024");
  % - date de trabalho acadêmico: só o ano de depósito e da defesa (7.1.2,
  %   EXEMPLO 1); uma data completa saía "15 mar. 2023".
  \map{\step[fieldset=language,null]}%
  \map{\pertype{article}\step[fieldset=editor,null]\step[fieldset=publisher,null]}%
  \map{%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:jan)\D*\z},replace={1}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:feb|fev)\D*\z},replace={2}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:mar)\D*\z},replace={3}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:apr|abr)\D*\z},replace={4}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:may|mai)\D*\z},replace={5}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:jun)\D*\z},replace={6}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:jul)\D*\z},replace={7}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:aug|ago)\D*\z},replace={8}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:sep|set)\D*\z},replace={9}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:oct|out)\D*\z},replace={10}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:nov)\D*\z},replace={11}]%
    \step[fieldsource=month,match=\regexp{\A\s*(?i:dec|dez)\D*\z},replace={12}]}%
  \map{\pertype{inproceedings}\pertype{proceedings}\pertype{conference}%
    \step[fieldsource=eventdate,match=\regexp{\A\s*(\d{4}).*\z},replace={$1}]}%
  \map{\pertype{thesis}\pertype{phdthesis}\pertype{mastersthesis}%
    \step[fieldsource=date,match=\regexp{\A\s*(\d{4}).*\z},replace={$1}]%
    \step[fieldsource=eventdate,match=\regexp{\A\s*(\d{4}).*\z},replace={$1}]%
    \step[fieldset=month,null]}%
  \map[overwrite=false]{\pertype{thesis}\pertype{phdthesis}\pertype{mastersthesis}%
    \step[fieldsource=year,final]\step[fieldset=eventyear,origfieldval]}%
  \map[overwrite=false]{\pertype{thesis}\pertype{phdthesis}\pertype{mastersthesis}%
    \step[fieldsource=date,final]\step[fieldset=eventdate,origfieldval]}%
  % NBR 6033:2022, 3.4 -- o artigo inicial do título não conta na ordenação
  % ("A FLOR prometida" é ordenada por "flor"); um sorttitle do .bib prevalece.
  \map[overwrite=false]{%
    \step[fieldsource=title,
      match=\regexp{\A\s*(?:[AaOo]s?|[Uu]ma?s?|[Uu]ns|[Tt]he|[Aa]n)\s+(.+)\z},final]%
    \step[fieldset=sorttitle,fieldvalue={$1}]}%
  % NBR 6023:2025, 9.1 -- "Se houver numerais, considerar a ordem crescente":
  % na chave de ordenação os números ganham zeros à esquerda (8 dígitos) e
  % perdem o ponto de milhar, para "NBR 6023" vir antes de "NBR 10520" e
  % "Lei nº 9.979" antes de "Lei nº 12.384".
  \map[overwrite=false]{\step[fieldsource=title]\step[fieldset=sorttitle,origfieldval]}%
  \map{%
    \step[fieldsource=sorttitle,match=\regexp{(\d)\.(\d{3})(?!\d)},replace={$1$2}]%
    \step[fieldsource=sorttitle,match=\regexp{(\d)\.(\d{3})(?!\d)},replace={$1$2}]%
    \step[fieldsource=sorttitle,match=\regexp{(?:\A|\D)\K(\d)(?!\d)},replace={0000000$1}]%
    \step[fieldsource=sorttitle,match=\regexp{(?:\A|\D)\K(\d\d)(?!\d)},replace={000000$1}]%
    \step[fieldsource=sorttitle,match=\regexp{(?:\A|\D)\K(\d{3})(?!\d)},replace={00000$1}]%
    \step[fieldsource=sorttitle,match=\regexp{(?:\A|\D)\K(\d{4})(?!\d)},replace={0000$1}]%
    \step[fieldsource=sorttitle,match=\regexp{(?:\A|\D)\K(\d{5})(?!\d)},replace={000$1}]%
    \step[fieldsource=sorttitle,match=\regexp{(?:\A|\D)\K(\d{6})(?!\d)},replace={00$1}]%
    \step[fieldsource=sorttitle,match=\regexp{(?:\A|\D)\K(\d{7})(?!\d)},replace={0$1}]}}}
\DeclareFieldFormat{doi}{DOI\addcolon\space\url{https://doi.org/#1}}
% NBR 6023:2025 -- intervalos de páginas com hífen (p. 199-202); o biblatex
% redefine o traço ao selecionar o idioma, por isso vai nos "extras".
\DefineBibliographyExtras{brazilian}{\protected\def\bibrangedash{-}}
\DefineBibliographyExtras{brazil}{\protected\def\bibrangedash{-}}
\DefineBibliographyExtras{english}{\protected\def\bibrangedash{-}}
% NBR 6023:2025, 6.7 / 8.1.4 -- entrada pelo título: primeira palavra em
% maiúsculas, incluindo artigo e palavra monossilábica iniciais
% ("OS GRANDES clássicos", "UM GUIA do conhecimento"); nas chamadas de
% citação, o artigo acompanha a primeira palavra ("Os grandes [...]").
\def\grva@palavrasiniciais{,o,a,os,as,um,uma,uns,umas,e,de,da,do,das,dos,em,no,%
  na,nos,nas,ao,aos,à,às,por,com,sem,sob,the,an,of,in,on,to,}
\newcommand{\grva@seinicial}[1]{%
  \lowercase{\def\grva@tmpword{#1}}%
  \edef\grva@tmp{\noexpand\in@{,\grva@tmpword,}{\grva@palavrasiniciais}}\grva@tmp
  \ifin@\expandafter\@firstoftwo\else\expandafter\@secondoftwo\fi}
\def\@firstwordupper#1 #2\@nil{%
  \grva@seinicial{#1}%
    {\MakeUppercase{#1}\ifblank{#2}{}{ \@firstwordupper#2\@nil}}%
    {\MakeUppercase{#1} #2\unskip}}
\def\@firstword#1 #2\@nil{%
  \grva@seinicial{#1}%
    {#1\ifblank{#2}{}{ \@firstword#2\@nil}}%
    {\@removecomma#1,\@nil}}
% "Anais [...]." -- o "]" não esconde o ponto final do elemento seguinte
\AtBeginBibliography{\sfcode`\]=1000\relax}
% NBR 6023:2025, 7.20 -- programa de computador:
%   AUTOR. Título. Versão x. Local (se houver), data. Disponível em: ... Acesso em: ...
\DefineBibliographyStrings{brazilian}{version={Versão}}
\DefineBibliographyStrings{brazil}{version={Versão}}
\DefineBibliographyStrings{english}{version={Version}}
\DeclareFieldFormat[software]{version}{\bibstring{version}\addspace#1}
\DeclareBibliographyDriver{software}{%
  \usebibmacro{bibindex}%
  \usebibmacro{begentry}%
  \usebibmacro{author/translator+others}%
  \setunit{\labelnamepunct}\newblock
  \usebibmacro{title}%
  \newunit\newblock
  \printfield{version}%
  \newunit\newblock
  \printlist{location}%
  \setunit*{\addcomma\addspace}%
  \printdate
  \newunit\newblock
  \printfield{howpublished}%
  \newunit\newblock
  \printfield{note}%
  \newunit\newblock
  \usebibmacro{doi+eprint+url}%
  \newunit\newblock
  \usebibmacro{addendum+pubstate}%
  \usebibmacro{finentry}}
% NBR 6023:2025, 7.1.1 -- "local, editora e data" (relatório, folheto): o
% modelo @report do biblatex-abnt omitia a editora; usa publisher ou, na
% falta dele, institution ("Rio de Janeiro: PETROBRAS, 2007").
\newbibmacro*{grva:relatorio}{%
  \iflistundef{publisher}%
    {\iflistundef{institution}%
       {\usebibmacro{publisher+location+date}}%
       {\usebibmacro{location}%
        \setunit*{\addcolon\addspace}%
        \printlist{institution}%
        \setunit*{\addcomma\addspace}%
        \usebibmacro{date}%
        \newunit}}%
    {\usebibmacro{publisher+location+date}}}
\xpatchbibdriver{report}{\usebibmacro{location+date}}{\usebibmacro{grva:relatorio}}{}
  {\ClassWarningNoLine{grva-ufu}{Nao foi possivel ajustar o modelo @report}}
% "In:" -- só a palavra em itálico e um único espaço depois dos dois-pontos
% (NBR 6023:2025, 7.3 e 7.8.4.1: "\textit{In}: SIMPÓSIO..."); a macro original
% punha o ":" em itálico e deixava um espaço a mais.
\renewbibmacro*{in:}{\printtext{\mkbibemph{\bibstring{in}}\intitlepunct}}
% "(ed.)" no singular também em inglês (NBR 6023:2025, 8.1.1.4: tipo de
% participação "no singular, após o último nome")
\DefineBibliographyStrings{english}{editors={{editors}{ed\adddot}},
  collaborators={{collaborators}{col\adddot}}}
% Anais: só a palavra em negrito, "\textbf{Anais} [...]" (NBR 6023:2025,
% 7.8.4.1); o "[...]" digitado no booktitle volta ao peso normal.
\def\grva@semnegritoreticencias#1[...]#2\@nil{%
  #1\ifblank{#2}{}{{\mdseries[...]}\grva@tirareticencias#2\@nil}}
\def\grva@tirareticencias#1[...]#2\@nil{#1}
\DeclareFieldFormat{grvabooktitle}{\grva@semnegritoreticencias#1[...]\@nil}
\xpatchbibmacro{booktitle}{\printfield[titlecase]{booktitle}}
  {\printfield[grvabooktitle]{booktitle}}{}
  {\ClassWarningNoLine{grva-ufu}{Nao foi possivel ajustar o booktitle}}
% Anais publicados em série (CEUR Workshop Proceedings, Lecture Notes in
% Computer Science...): em @inproceedings, number é a numeração do evento
% ("24.", NBR 6023:2025, 7.8.4.1), e o volume, quando há série, é a numeração
% da série, entre parênteses: "(CEUR Workshop Proceedings, v. 3456)" (8.10,
% EXEMPLO 3). É assim que o Zotero exporta esses anais. Antes, o number saía
% também dentro da série e o volume ficava fora dela.
\AtEveryBibitem{%
  \let\grva@volumeserie\relax
  \ifboolexpr{test {\ifentrytype{inproceedings}}
    and not test {\iffieldundef{series}}
    and not test {\iffieldundef{volume}}}
    {\savefield{volume}{\grva@volumeserie}\clearfield{volume}}{}}
\renewbibmacro*{series+number}{%
  \iffieldundef{series}{}{%
    \printtext[parens]{%
      \printfield{series}%
      \setunit*{\addcomma\addspace}%
      \ifentrytype{inproceedings}
        {\ifx\grva@volumeserie\relax\else
           \restorefield{volume}{\grva@volumeserie}%
           \printfield{volume}%
         \fi}
        {\printfield[normalfont]{number}}%
      \newunit}}}
% NBR 6023:2025, 8.1.1.2 -- quatro ou mais autores: "convém indicar todos"
% na lista de referências (nas chamadas, "et al.", NBR 10520:2023, 6.1.2)
\ExecuteBibliographyOptions{maxbibnames=99,minbibnames=99}
% Lista de referências: espaço simples e "uma linha em branco de espaço
% simples" entre as entradas (NBR 6023:2025, 6.3). O \itemsep é ajustado
% depois do \SingleSpacing* (a lista já começou; no preâmbulo a entrelinha
% ainda seria a de 1,5).
\AtBeginBibliography{\SingleSpacing*\raggedright\setlength{\itemsep}{\baselineskip}}
\setlength{\bibitemsep}{\onelineskip}
\setlength{\bibhang}{0pt}

\newcommand{\imprimirreferencias}{%
  \cleardoublepage
  \begin{refcontext}[sorting=nty]% ordem alfabética (NBR 6023:2025, 9)
    \printbibliography[heading=bibintoc,title={\grva@stoc{referencias}},
      check=grvaconsultada]%
  \end{refcontext}}

% Publicações do autor (arquivo .bib separado), em ordem cronológica inversa.
%   \imprimirpublicacoes{arquivo.bib} -> página "Publicações" (pré-textual)
%   \listapublicacoes{arquivo.bib}    -> só a lista, para usar dentro de uma
%                                        seção do texto ou de um apêndice
\newcommand{\listapublicacoes}[1]{%
  \IfFileExists{#1}{%
    \begin{refsection}[#1]%
      \nocite{*}%
      \newrefcontext[sorting=ydnt]%
      \printbibliography[heading=none]%
    \end{refsection}}%
  {\ClassWarningNoLine{grva-ufu}{Arquivo de publicacoes '#1' nao encontrado}}}
\newcommand{\imprimirpublicacoes}[1]{%
  \ifgrva@estiloabnt
    % a página "Publicações" não faz parte dos elementos pré-textuais da NBR 14724
    \ClassWarningNoLine{grva-ufu}{Pagina 'Publicacoes' omitida no estilo abnt
      (nao prevista na NBR 14724). Use \string\listapublicacoes\space em uma
      secao do texto ou em um apendice}%
  \else
  \IfFileExists{#1}{%
    \pretextualchapter{\grva@s{publicacoes}}%
    \noindent\grva@s{publicacoesintro}\par\vspace{0.5\baselineskip}%
    \listapublicacoes{#1}%
    \cleardoublepage}%
  {\ClassWarningNoLine{grva-ufu}{Arquivo de publicacoes '#1' nao encontrado}}%
  \fi}

% ---------------------------------------------------------------------------
% 23. SIGLAS, SÍMBOLOS E GLOSSÁRIO (glossaries, sem programa externo)
% ---------------------------------------------------------------------------
\RequirePackage[acronym,symbols,nonumberlist,nopostdot,nogroupskip,
  toc=false,section=chapter,numberedsection=false]{glossaries}
\setacronymstyle{long-short}
\glsnoexpandfields
\makenoidxglossaries
\glsdisablehyper

\newlength{\grvalarguranomeglossario}
\setlength{\grvalarguranomeglossario}{2.8cm}
% Listas de siglas e de símbolos: uma entrada por parágrafo, com a descrição
% alinhada numa segunda coluna (recuo pendente). Parágrafos comuns, e não
% tabela, para que a distância entre o título e a primeira linha e o
% espaçamento entre as linhas sejam os mesmos das outras listas (NBR
% 14724:2024, 5.2.2). Sigla mais larga que a coluna: descrição logo depois.
\newcommand{\grva@itemlista}[2]{%
  \noindent\hangindent\grvalarguranomeglossario\hangafter\@ne
  \sbox\@tempboxa{#1}%
  \ifdim\wd\@tempboxa>\dimexpr\grvalarguranomeglossario-0.5em\relax
    \usebox\@tempboxa\enskip
  \else
    \hb@xt@\grvalarguranomeglossario{\usebox\@tempboxa\hfil}%
  \fi
  #2\par}
\newglossarystyle{grvalista}{%
  \renewenvironment{theglossary}%
    {\par\setlength{\parindent}{0pt}\setlength{\parskip}{0pt}}%
    {\par}%
  \renewcommand*{\glossaryheader}{}%
  \renewcommand*{\glsgroupheading}[1]{}%
  \renewcommand*{\glsgroupskip}{}%
  \renewcommand*{\glossentry}[2]{%
    \grva@itemlista{\glstarget{##1}{\glossentryname{##1}}}%
      {\glossentrydesc{##1}\ifglshasfield{user1}{##1}{ [\glsentryuseri{##1}]}{}}}%
  \renewcommand*{\subglossentry}[3]{\glossentry{##2}{##3}}%
}
\setglossarystyle{grvalista}
% Glossário (NBR 14724:2024, 4.2.3.2): ordem alfabética, "Termo: definição.",
% com inicial maiúscula no termo, como no EXEMPLO ("Deslocamento: ..."),
% mesmo que no texto (\gls) ele apareça em minúsculas; uma entrada por linha,
% sem linha em branco entre elas.
\newglossarystyle{grvaglossario}{%
  \renewenvironment{theglossary}%
    {\par\setlength{\parindent}{0pt}\setlength{\parskip}{0pt}}%
    {\par}%
  \renewcommand*{\glossaryheader}{}%
  \renewcommand*{\glsgroupheading}[1]{}%
  \renewcommand*{\glsgroupskip}{}%
  \renewcommand*{\glossentry}[2]{%
    \glstarget{##1}{\Glossentryname{##1}}: \glossentrydesc{##1}\par}%
  \renewcommand*{\subglossentry}[3]{\glossentry{##2}{##3}}%
}

% Atalhos:  \novasigla{ABNT}{Associação Brasileira de Normas Técnicas}
%           \novosimbolo[unidade]{chave}{símbolo}{descrição}
%           \novotermo{chave}{termo}{definição}
\newcommand{\novasigla}[3][]{%
  \ifstrempty{#1}{\newacronym{#2}{#2}{#3}}{\newacronym{#1}{#2}{#3}}}
\newcommand{\novosimbolo}[4][]{%
  \ifstrempty{#1}%
    {\newglossaryentry{#2}{type=symbols,name={\ensuremath{#3}},description={#4},sort={#2}}}%
    {\newglossaryentry{#2}{type=symbols,name={\ensuremath{#3}},description={#4},sort={#2},user1={#1}}}}
% Ordem alfabética do glossário (NBR 6033:2022): palavra por palavra e
% sem considerar acentos ("Ângulo" vem antes de "Aresta"). A chave de
% ordenação é o termo sem acentos; \novotermo[chave de ordenação]{...}
% permite informá-la à mão (termos com comandos ou fórmulas).
\ExplSyntaxOn
\tl_new:N \l__grva_ordem_tl
\cs_new_protected:Npn \__grva_semacento:nn #1#2
  { \tl_replace_all:Nnn \l__grva_ordem_tl {#1} {#2} }
\cs_new_protected:Npn \grva@ordemalfabetica #1#2
  {
    \tl_set:Nn \l__grva_ordem_tl {#2}
    \clist_map_inline:nn
      {
        á/a, à/a, â/a, ã/a, ä/a, é/e, è/e, ê/e, ë/e, í/i, ì/i, î/i, ï/i,
        ó/o, ò/o, ô/o, õ/o, ö/o, ú/u, ù/u, û/u, ü/u, ç/c, ñ/n,
        Á/A, À/A, Â/A, Ã/A, Ä/A, É/E, È/E, Ê/E, Ë/E, Í/I, Ì/I, Î/I, Ï/I,
        Ó/O, Ò/O, Ô/O, Õ/O, Ö/O, Ú/U, Ù/U, Û/U, Ü/U, Ç/C, Ñ/N
      }
      { \__grva_trocarpar:w ##1 \q_stop }
    \tl_set_eq:NN #1 \l__grva_ordem_tl
  }
\cs_new_protected:Npn \__grva_trocarpar:w #1/#2 \q_stop
  { \__grva_semacento:nn {#1} {#2} }
\ExplSyntaxOff
\newcommand{\novotermo}[4][]{%
  \ifstrempty{#1}{\grva@ordemalfabetica\grva@ordem{#3}}{\def\grva@ordem{#1}}%
  \edef\grva@tmp{\noexpand\newglossaryentry{\unexpanded{#2}}{%
    name={\unexpanded{#3}},description={\unexpanded{#4}},%
    sort={\unexpanded\expandafter{\grva@ordem}}}}%
  \grva@tmp}
\newcommand{\sigla}[1]{\gls{#1}}

\newcommand{\imprimirsiglas}{%
  \ifcsdef{grva@usou@glo@acronym}{%
    \pdfbookmark[0]{\grva@s{listasiglas}}{grva@siglas}%
    \printnoidxglossary[type=acronym,sort=word,title={\grva@s{listasiglas}}]%
    \cleardoublepage}{}}
\newcommand{\imprimirsimbolos}{%
  \ifcsdef{grva@usou@glo@symbols}{%
    \pdfbookmark[0]{\grva@s{listasimbolos}}{grva@simbolos}%
    \printnoidxglossary[type=symbols,sort=use,title={\grva@s{listasimbolos}}]%
    \cleardoublepage}{}}
\newcommand{\imprimirglossario}{%
  \ifcsdef{grva@usou@glo@main}{%
    \cleardoublepage
    \phantomsection
    \addcontentsline{toc}{chapter}{\grva@stoc{glossario}}%
    \printnoidxglossary[type=main,sort=word,style=grvaglossario,
      title={\grva@s{glossario}}]}{}}
% Registra no .aux quais glossários tiveram termos usados
\AtBeginDocument{%
  \renewcommand*{\glspostlinkhook}{%
    \grva@marcarlista{glo@\glsentrytype{\glslabel}}}}

% ---------------------------------------------------------------------------
% 24. ÍNDICE (NBR 6034:2026)
%   - upmendex é executado pelo latexmk com o estilo grva-indice.ist
%     (intervalos de páginas com hífen: "Aleitamento, 3-8");
%   - título que define a função do índice: \tituloindice{Índice onomástico};
%   - remissivas \index{Aviação|see{Aeronáutica}} e \index{Férias|seealso{Licença}}
%     saem com "ver"/"ver também" em itálico;
%   - \textoindice{...}: nota explicativa no início do índice (6.3).
% ---------------------------------------------------------------------------
\makeindex
% Estilo do índice gravado junto do .idx (funciona com ou sem pasta de
% saída separada, como no Overleaf); o latexmkrc chama "upmendex -s
% grva-indice.ist" (o makeindex também aceita o arquivo). 6.15: intervalos com hífen e páginas separadas por vírgula.
\newwrite\grva@ist
\immediate\openout\grva@ist=grva-indice.ist\relax
\immediate\write\grva@ist{delim_0 "\@backslashchar\@backslashchar grvaidxsep "}
\immediate\write\grva@ist{delim_1 "\@backslashchar\@backslashchar grvaidxsep "}
\immediate\write\grva@ist{delim_2 "\@backslashchar\@backslashchar grvaidxsep "}
\immediate\write\grva@ist{delim_n "\@backslashchar\@backslashchar grvaidxsep "}
\immediate\write\grva@ist{delim_r "--"}
% upmendex (ICU): ordem alfabética sem considerar acentos (NBR 6033:2022, 3.1)
% e números pelo valor ("termo 2" antes de "termo 10", 3.5.1). O makeindex
% comum ignora esta linha (com um aviso no .ilg).
\immediate\write\grva@ist{icu_attributes "numeric-ordering:on"}
\immediate\closeout\grva@ist
% Remissivas "ver"/"ver também" sempre depois dos indicativos (NBR 6034:2026,
% 6.10 e 6.13), onde quer que o \index{...|see{...}} esteja no texto: a
% página registrada é 99999 (o \see e o \seealso não a imprimem).
\renewcommand{\@wrindexm@m}[1]{\grva@wrindex#1||\\}
\def\grva@wrindex#1|#2|#3\\{%
  \grva@seremissiva{#2}%
    {\protected@write\@auxout{}{\string\@@wrindexm@m{\@idxfile}{#1|#2}{99999}}%
     \endgroup\@esphack}% (fecha o grupo do \@sanitize, como a memoir)
    {\@@wrindexhyp#1|#2|#3\\}}
\def\grva@seremissiva#1{\grva@seremissiva@#1\@empty\@empty\@empty\@nil}
\def\grva@seremissiva@#1#2#3#4\@nil{%
  \ifnum0\if s#11\fi\if e#21\fi\if e#31\fi=111
    \expandafter\@firstoftwo\else\expandafter\@secondoftwo\fi}
% Páginas seguintes do índice: cabeçalho com o título do índice (e não o do
% último capítulo ou anexo)
\renewcommand*{\indexmark}{%
  \begingroup\let\MakeTextUppercase\@firstofone\let\MakeUppercase\@firstofone
    \markboth{\indexname}{\indexname}\endgroup}
\AtBeginDocument{%
  \let\grva@index\index
  \renewcommand{\index}{\grva@marcarlista{idx}\grva@index}}
% Separador entre cabeçalho e indicativo: vírgula ("Aleitamento, 3, 8"), mas
% só espaço antes das remissivas ("Aviação ver Aeronáutica", 6.10).
\newcommand*{\grvaidxsep}{\@ifnextchar\see{\space}{\@ifnextchar\seealso{\space}{,\space}}}
% 6.15 a): intervalos "3-8" com hífen. O makeindex escreve "3--8" (o hyperref
% só separa os links nesse formato) e a ligação é impressa como hífen.
\AtBeginDocument{%
  \@ifundefined{@hyperpage}{}{%
    \def\@hyperpage#1--#2--#3\\{%
      \ifx\\#2\\\@commahyperpage{#1}%
      \else\HyInd@pagelink{#1}-\HyInd@pagelink{#2}\fi}}}
\newcommand*{\grva@tituloindice}{}
\newcommand{\tituloindice}[1]{\renewcommand*{\grva@tituloindice}{#1}}
\newcommand{\textoindice}[1]{\renewcommand{\preindexhook}{#1\par\bigskip}}
\newcommand{\imprimirindice}{%
  \grva@selista{idx}{%
    \cleardoublepage
    \ifdefempty{\grva@tituloindice}{}{%
      \renewcommand{\indexname}{\ifgrva@titulosabnt
        \texorpdfstring{\MakeTextUppercase{\grva@tituloindice}}{\grva@tituloindice}%
        \else\grva@tituloindice\fi}}%
    \printindex}}

% ---------------------------------------------------------------------------
% 25. FORMATO ALTERNATIVO (artigos) -- Portaria PPGEELT nº 37/2024
%   \artigo[opções do includepdf]{Título}{Referência ou situação}{arquivo.pdf}
% ---------------------------------------------------------------------------
\newcounter{grvaartigo}
\newcommand{\artigo}[4][]{%
  \clearpage
  \refstepcounter{grvaartigo}%
  \section[\grva@s{artigo}~\thegrvaartigo: #2]{\grva@s{artigo}~\thegrvaartigo}%
  \begin{center}
    \vspace*{2cm}
    {\Large\bfseries\enquote{#2}\par}
    \vspace{1.5cm}
    \begin{minipage}{0.85\textwidth}\SingleSpacing*
      \noindent\textbf{\grva@s{referenciaartigo}:} #3
    \end{minipage}
  \end{center}
  \clearpage
  \IfFileExists{#4}{%
    \includepdf[pages=-,scale=0.88,pagecommand={\thispagestyle{grvanumero}},#1]{#4}%
  }{%
    \ClassWarningNoLine{grva-ufu}{Artigo '#4' nao encontrado}%
    \begin{center}\fbox{\parbox{0.8\textwidth}{\centering
      \grva@s{artigonaoencontrado}:\\\detokenize{#4}}}\end{center}%
    \clearpage}}

% ---------------------------------------------------------------------------
% 26. COMANDOS DE REVISÃO (somem na versão final)
%   \todo{texto}  -> pendência destacada (todonotes)
%   \rev{texto}   -> trecho revisado, em azul
% ---------------------------------------------------------------------------
\newcounter{grvapendencias}
\ifetapafinal
  \renewcommand{\todo}[2][]{\stepcounter{grvapendencias}}
  \newcommand{\rev}[1]{\stepcounter{grvapendencias}#1}
  \AtEndDocument{%
    \ifnum\value{grvapendencias}>0
      \ClassWarningNoLine{grva-ufu}{Ha \arabic{grvapendencias} comando(s) de
        revisao (\string\todo/\string\rev) no texto da versao final}%
    \fi}
\else
  \newcommand{\rev}[1]{\textcolor{blue!70!black}{#1}}
\fi

% ---------------------------------------------------------------------------
% 27. NÚMEROS DE LINHA E MARCA D'ÁGUA (opcionais, só antes da versão final)
% ---------------------------------------------------------------------------
\ifgrva@opt@linhas
  \renewcommand{\linenumberfont}{\normalfont\tiny\color{gray}}
  \setlength{\linenumbersep}{0.6cm}
  \@ifundefined{linenomathpatchAMS}{}{\linenomathpatchAMS}
\fi
\ifgrva@opt@marcadagua
  \DraftwatermarkOptions{%
    text={\ifetapaqualificacao\grva@s{marcaqualificacao}\else\grva@s{marcadefesa}\fi},
    fontsize=1.4cm, color=gray!18, angle=55}
\fi

% ---------------------------------------------------------------------------
% 28. REFERÊNCIAS CRUZADAS (cleveref) E METADADOS DO PDF
% ---------------------------------------------------------------------------
\hypersetup{hidelinks,bookmarksnumbered=true,unicode=true}
% Idioma do PDF (/Lang e metadados XMP), no preâmbulo (no \begin{document} o
% hyperref já o fixou). Segue a opção idioma: pt-BR ou en-US. Um lang=... no
% \DocumentMetadata só é usado se for uma variante do mesmo idioma (por
% exemplo, lang=en-GB com idioma=en); se for de outro, a classe avisa e usa o
% padrão do idioma.
\def\grva@bcpprimario#1-#2\@nil{#1}
\ifgrva@en
  \def\grva@pdflang{en-US}\def\grva@bcpidioma{en}%
\else
  \def\grva@pdflang{pt-BR}\def\grva@bcpidioma{pt}%
\fi
\ifdefined\GetDocumentProperties
  \edef\grva@langmeta{\GetDocumentProperties{document/lang}}%
  \ifx\grva@langmeta\@empty\else
    \edef\grva@tmp{\expandafter\grva@bcpprimario\grva@langmeta-\@nil}%
    \lowercase\expandafter{\expandafter\def\expandafter\grva@tmp\expandafter{\grva@tmp}}%
    \ifdefstrequal{\grva@tmp}{\grva@bcpidioma}%
      {\let\grva@pdflang\grva@langmeta}%
      {\ClassWarningNoLine{grva-ufu}{O lang=\grva@langmeta\space do
         \string\DocumentMetadata\space nao corresponde a
         idioma=\grva@bcpidioma; o PDF foi marcado como \grva@pdflang.
         Apague o lang ou use uma variante do mesmo idioma}}%
  \fi
\fi
\edef\grva@tmp{\noexpand\hypersetup{pdflang=\grva@pdflang}}\grva@tmp
% Sumário e listas com hiperlinks (NBR 6027:2012, 5.7). Com \DocumentMetadata,
% o LaTeX troca o \contentsline do hyperref por ganchos que só as entradas das
% classes padrão chamam; as da memoir (capítulos, seções, figuras, tabelas...)
% ficavam sem link. Volta o \contentsline clássico do hyperref para todas.
\def\grva@contentsline#1#2#3#4{%
  \gdef\@contentsline@destination{#4}%
  \begingroup\Hy@safe@activestrue
    \edef\x{\endgroup\def\noexpand\Hy@tocdestname{#4}}\x
  \ifx\Hy@tocdestname\@empty
    \csname l@#1\endcsname{#2}{#3}%
  \else
    \csname l@#1\endcsname{\Hy@toclinkstart{#2}\Hy@toclinkend}{#3}%
  \fi}
\IfDocumentMetadataT{%
  \AddToHook{begindocument/before}{%
    \RemoveFromHook{contentsline/text/before}[hyp]%
    \RemoveFromHook{contentsline/text/after}[hyp]%
    \RemoveFromHook{contentsline/page/before}[hyp]%
    \RemoveFromHook{contentsline/page/after}[hyp]%
    \let\contentsline\grva@contentsline}}
% URLs longos podem quebrar em qualquer caractere (texto e referências)
\RequirePackage{xurl}
\ifgrva@en
  \RequirePackage[english,noabbrev,nameinlink]{cleveref}
\else
  \RequirePackage[brazilian,noabbrev,nameinlink]{cleveref}
\fi
% Nomes usados por \cref/\Cref (texto literal: o cleveref não aceita macros
% de texto como primeiro elemento do nome). Em português, seções no meio da
% frase ficam em minúscula, como nos EXEMPLOS da NBR 6024:2012, 4.4 ("na
% seção 3"); \Cref (início de frase) escreve "Seção 3". Ilustrações,
% tabelas e apêndices mantêm a maiúscula ("Figura 1", NBR 14724, 5.8).
\newcommand{\grva@cref}[3]{\crefname{#1}{#2}{#3}\Crefname{#1}{#2}{#3}}
\newcommand{\grva@crefmin}[5]{\crefname{#1}{#2}{#3}\Crefname{#1}{#4}{#5}}
\ifgrva@en
  \grva@cref{figure}{Figure}{Figures}
  \grva@cref{subfigure}{Figure}{Figures}
  \grva@cref{subtable}{Table}{Tables}
  \grva@cref{table}{Table}{Tables}
  \grva@cref{quadro}{Chart}{Charts}
  \grva@cref{algorithm}{Algorithm}{Algorithms}
  \grva@cref{lstlisting}{Listing}{Listings}
  \grva@cref{listing}{Listing}{Listings}
  \grva@cref{equation}{Equation}{Equations}
  \grva@cref{section}{Section}{Sections}
  \grva@cref{subsection}{Subsection}{Subsections}
  \grva@cref{subsubsection}{Subsection}{Subsections}
  \grva@cref{appendix}{Appendix}{Appendices}
  \grva@cref{anexo}{Annex}{Annexes}
  \ifgrva@titulosabnt
    \grva@cref{chapter}{Section}{Sections}
  \else
    \grva@cref{chapter}{Chapter}{Chapters}
  \fi
\else
  \grva@cref{figure}{Figura}{Figuras}
  \grva@cref{subfigure}{Figura}{Figuras}
  \grva@cref{subtable}{Tabela}{Tabelas}
  \grva@cref{table}{Tabela}{Tabelas}
  \grva@cref{quadro}{Quadro}{Quadros}
  \grva@cref{algorithm}{Algoritmo}{Algoritmos}
  \grva@cref{lstlisting}{Código}{Códigos}
  \grva@cref{listing}{Código}{Códigos}
  \grva@cref{equation}{Equação}{Equações}
  \grva@crefmin{section}{seção}{seções}{Seção}{Seções}
  \grva@crefmin{subsection}{subseção}{subseções}{Subseção}{Subseções}
  \grva@crefmin{subsubsection}{subseção}{subseções}{Subseção}{Subseções}
  \grva@cref{appendix}{Apêndice}{Apêndices}
  \grva@cref{anexo}{Anexo}{Anexos}
  \ifgrva@titulosabnt
    \grva@crefmin{chapter}{seção}{seções}{Seção}{Seções}
  \else
    \grva@crefmin{chapter}{capítulo}{capítulos}{Capítulo}{Capítulos}
  \fi
\fi
\creflabelformat{equation}{(#2#1#3)}

\AtBeginDocument{%
  \hypersetup{
    pdftitle={\grva@titulocompleto},
    pdfauthor={\grva@autor},
    pdfsubject={\grva@tipodocumento\space--\space\grva@universidade},
    pdfcreator={LaTeX -- modelo grva-ufu}}%
}

% Aviso: PDF/A depende do \DocumentMetadata na primeira linha do main.tex
\AtBeginDocument{%
  \ifetapafinal
    \ifdefined\IfDocumentMetadataTF
      \IfDocumentMetadataTF{}{%
        \ClassWarningNoLine{grva-ufu}{Versao final sem PDF/A: o Repositorio da
          UFU exige PDF/A. Mantenha a linha \string\DocumentMetadata\space no
          inicio do main.tex}}%
    \fi
  \fi}

% PDF/A-2 e PDF/A-3: o /CharSet das fontes Type 1 é opcional, mas, se
% presente, tem de listar todos os glifos do programa da fonte (ISO 19005-2,
% 6.2.11.4). Há validadores que recusam o /CharSet gerado pelo pdfTeX; sem ele
% a regra não se aplica. A PDF/A-1 exige o /CharSet, que então é mantido.
\ExplSyntaxOn
\hook_gput_code:nnn { begindocument } { grva-ufu }
  {
    \bool_lazy_and:nnT
      { \cs_if_exist_p:N \pdfmeta_standard_item:n }
      { \cs_if_exist_p:N \tex_pdfomitcharset:D }
      {
        \str_if_eq:eeT { \pdfmeta_standard_item:n { type } } { A }
          {
            \int_compare:nNnT { 0 \pdfmeta_standard_item:n { level } } > { 1 }
              { \tex_pdfomitcharset:D = 1 \scan_stop: }
          }
      }
  }
\ExplSyntaxOff

\endinput
