# Modelo LaTeX GRVA/FEELT/UFU — TCC, Dissertação e Tese

Modelo único para **Trabalhos de Conclusão de Curso** (Engenharia Elétrica e Engenharia de Computação), **Dissertações de Mestrado** e **Teses de Doutorado** (PPGEELT) da Faculdade de Engenharia Elétrica da Universidade Federal de Uberlândia, mantido pelo Grupo de Realidade Virtual e Aumentada (GRVA).

Basta escolher o **tipo de trabalho**, a **etapa** (qualificação, defesa ou versão final) e o **idioma** (português ou inglês) na primeira linha do `main.tex`. Capa, folha de rosto, folha de aprovação, ficha catalográfica, resumos e demais elementos se ajustam automaticamente.

Normas consideradas:

| Norma | Como foi aplicada |
| --- | --- |
| ABNT NBR 14724:2024, versão corrigida de 01.04.2025 (trabalhos acadêmicos) | Conferida no texto oficial |
| NBR 6023:2025 (referências) | Conferida no texto oficial (tipos usuais em engenharia) |
| NBR 6034:2026 (índice) | Conferida no texto oficial |
| NBR 10520:2023 (citações) | Conferida no texto oficial |
| NBR 6024:2012 (numeração progressiva) | Conferida no texto oficial |
| NBR 6027:2012 (sumário) | Conferida no texto oficial |
| NBR 6028:2021 (resumos) | Conferida no texto oficial |
| NBR 6033:2022 (ordem alfabética) | Conferida no texto oficial (referências, glossário e índice) |
| Normas de apresentação tabular do IBGE | — |
| *Orientações para elaboração de dissertações e teses* do PPGEELT (2024) | — |
| Regras de formatação de TCC da FEELT | — |

> **Limitações conhecidas.**
> - NBR 6023:2025: os tipos usuais em engenharia foram conferidos com o texto oficial (livro, capítulo, artigo, evento, trabalho acadêmico, norma técnica, programa de computador e documento on-line). Tipos raros em engenharia (podcast, rede social, jurisprudência com "Julgado em", data incerta com *ca.*) não foram ajustados.
> - NBR 6034:2026: a regra 6.8 ("continuação", quando um cabeçalho com subcabeçalhos passa de uma página ou coluna para outra) não é feita automaticamente.
> - NBR 14724:2024, desvios conhecidos:
>   - as escolhas visuais do estilo GRVA (seção 2);
>   - a página "Publicações", também só no estilo GRVA;
>   - a contagem do verso da folha de rosto no modo `frenteverso` (seção 6);
>   - a página "Banca Examinadora" da qualificação, que a norma não regula;
>   - no sumário do estilo GRVA, os elementos pós-textuais ficam na margem esquerda (a NBR 6027, 5.2, recomenda alinhá-los aos títulos), as seções não repetem o negrito do texto (NBR 14724, 5.4) e o apêndice aparece como "APÊNDICE A — Título", enquanto no texto sai no estilo decorado;
>   - tabelas que continuam na página seguinte: o modelo não repete o título nem escreve "(continua)"/"(conclusão)" automaticamente (IBGE, 8.3).
>
>   TCC de Engenharia Elétrica: as regras da FEELT pedem frente e verso com cada elemento em página ímpar (use a opção `frenteverso`), uma ordem de elementos diferente da NBR (o modelo segue a NBR) e subseções em negrito ou itálico (no estilo `abnt`, a seção secundária sai em caixa alta sem negrito).
>
>   O ajuste de título e fonte às margens da ilustração (5.8) depende do uso de `\ilustracao` ou `\IBGEtab`. A norma recomenda frente e verso para os elementos textuais (5.1), mas o padrão do modelo é só anverso, por causa do depósito digital.
> - NBR 6033:2022 no índice: a ordem correta (acentos ignorados e números pelo valor, "Fase 2" antes de "Fase 10") depende do `upmendex`, que o `latexmkrc` já chama. Se a distribuição não tiver o `upmendex`, o `latexmkrc` usa o `makeindex`: o índice é gerado, mas acentos e números são ordenados como texto. Também não são automáticas a ordem dos cabeçalhos com a mesma parte inicial (4.3) e a dos símbolos (3.6); para esses casos raros, use `\index{chave de ordem@Texto}`. O `upmendex` foi testado no MiKTeX e no Overleaf (TeX Live 2026).
> - NBR 6024:2012: alíneas além da letra z não recebem letras dobradas (4.2).
> - Os testes foram feitos com MiKTeX (LaTeX 2026-11), com e sem a linha `\DocumentMetadata`, e no Overleaf (TeX Live 2026, LaTeX 2026-06). Os PDFs do Overleaf saíram sem erros e com o mesmo texto, as mesmas quebras de linha e de página, as mesmas notas de rodapé e os mesmos destinos de links que os do MiKTeX. A única diferença: no Overleaf, um texto que continua logo depois de uma lista, sem linha em branco entre os dois, fica cerca de 10 pt mais afastado da lista (provavelmente pela diferença entre as versões do LaTeX). Com `\DocumentMetadata`, o LaTeX recente carrega módulos novos (latex-lab) que mudam um pouco o espaçamento de equações destacadas e de códigos (até ~8 pt) e a posição das notas de rodapé (~2 pt); por isso a quebra de páginas pode variar entre versões do LaTeX. Margens, paginação, legendas e as verificações automáticas de formato deram o mesmo resultado nos dois casos.

---

## 1. Início rápido

### Overleaf

1. Compacte a pasta do modelo em um arquivo ZIP.
2. No Overleaf: **New Project → Upload Project** e envie o ZIP.
3. Em **Menu**, confira: *Compiler* = **pdfLaTeX**, *Main document* = **main.tex** e *TeX Live version* = a mais recente disponível.
4. Clique em **Recompile**.

O Overleaf usa o arquivo `latexmkrc` do projeto e executa automaticamente o `biber` (referências) e o `upmendex` (índice).

### Computador local

Requisitos: distribuição TeX recente (MiKTeX atualizado ou TeX Live) com `latexmk`, `biber` e `pdflatex`; o modelo exige LaTeX 2022-06 ou posterior. No MiKTeX, os pacotes que faltarem são instalados na primeira compilação.

```sh
latexmk main.tex      # compila (pdfLaTeX + biber + upmendex, quantas vezes for preciso)
latexmk -c            # remove os arquivos auxiliares
```

No TeXstudio, defina *Compilação padrão* = **Latexmk**. No VS Code (LaTeX Workshop), a receita *latexmk* já funciona.

### Começando um trabalho novo

O modelo vem com conteúdo de exemplo. Para começar o seu trabalho:

1. No `main.tex`, escolha `tipo`, `etapa` e `idioma` (seção 2). O idioma do PDF acompanha a opção `idioma`; não é preciso mexer no `\DocumentMetadata`.
2. Preencha `config/dados.tex`: título, autor, orientação, banca e datas.
3. Pré-textuais (`pre-textuais/`): escreva o resumo e o abstract e troque os exemplos de `siglas.tex` e `simbolos.tex` pelos seus (ou esvazie-os). Dedicatória, agradecimentos e epígrafe são opcionais: se não forem usados, comente as linhas `\input` correspondentes no `main.tex`.
4. Capítulos (`capitulos/`): substitua o texto de exemplo. A introdução e a conclusão trazem versões em português e em inglês (a conclusão, também para a qualificação e para a defesa): fique só com a que usar. No formato tradicional, a pasta `capitulos/artigos/` não é usada e pode ser apagada.
5. Pós-textuais (`pos-textuais/`): troque ou esvazie os termos de `glossario.tex`; o apêndice e o anexo de exemplo podem ser substituídos ou ter as linhas `\apendices`/`\anexos` e `\input` comentadas no `main.tex`.
6. Apague os arquivos de exemplo: `figuras/grafico-exemplo.pdf`, `figuras/diagrama-exemplo.pdf`, a pasta `figuras/fontes/` e `documentos/artigos/artigo-exemplo.pdf`. Mantenha `figuras/logos/`.
7. Referências: troque `referencias/referencias.bib` pelo seu (para o `.bib` exportado do Zotero, veja na seção 5 o que o modelo ajusta sozinho e o que ainda precisa ser completado) e `referencias/publicacoes.bib` pelas suas publicações, ou comente `\imprimirpublicacoes` no `main.tex`.
8. Compile do zero (`latexmk -C` e depois `latexmk main.tex`) e confira no log os avisos `grva-ufu`.

---

## 2. Escolhendo tipo, etapa e idioma

As opções ficam no `\documentclass[...]{grva-ufu}` do `main.tex`:

```latex
\documentclass[
  tipo=mestrado,     % tcc-eletrica | tcc-computacao | mestrado | doutorado
  etapa=defesa,      % qualificacao (só pós) | defesa | final
  idioma=pt,         % pt | en
]{grva-ufu}
```

O `idioma` também define o idioma declarado no PDF: pt-BR ou en-US. Para outra variante do mesmo idioma, como o inglês britânico, acrescente `lang=en-GB` ao `\DocumentMetadata` da primeira linha do `main.tex`. Isso muda só a marcação do PDF; a hifenização continua a do inglês americano. Um `lang` de outro idioma (por exemplo, `lang=pt-BR` com `idioma=en`) é ignorado, com um aviso no log.

### O que muda em cada etapa

| Elemento | Qualificação | Defesa | Final (após aprovação) |
| --- | --- | --- | --- |
| Capa | "Proposta de Dissertação/Tese"¹ | "Dissertação/Tese/TCC"¹ | igual à defesa |
| Folha de rosto (natureza) | "submetida ao Exame de Qualificação…" | "apresentada ao … como requisito parcial…" | igual à defesa |
| Ficha catalográfica | — | — | PDF do Sisbi logo após a folha de rosto (não contada) |
| Banca / aprovação | página "Banca Examinadora" (sem assinaturas) | folha de aprovação gerada, com data e assinaturas em branco | PDF da ata assinada no SEI; se não existir, folha gerada com a data |
| Números de linha / marca d'água | opcionais | opcionais | sempre desligados |
| Comandos de revisão (`\todo`, `\rev`) | visíveis | visíveis | ocultos (com aviso no log) |
| Último capítulo (exemplo) | "Conclusões Parciais e Próximas Etapas": Conclusões Parciais, Etapas para a Conclusão da Dissertação/Tese e Cronograma | "Conclusão": Contribuições e Trabalhos Futuros | igual à defesa |

¹ Só no estilo GRVA. No estilo `abnt`, a capa segue a NBR 14724:2024 (4.1.1: instituição, autor, título, local e ano), e o tipo do trabalho aparece apenas na natureza da folha de rosto.

TCC não tem etapa de qualificação.

### Opções adicionais

| Opção | Efeito |
| --- | --- |
| `estilo=abnt` | Modo ABNT estrito: fonte Times, títulos "1 INTRODUÇÃO", seções secundárias em caixa alta, só o número da página no cabeçalho, capa sem logos. |
| `frenteverso` | Impressão em frente e verso: margens espelhadas e seções primárias em página ímpar. Padrão: só anverso (melhor para o PDF digital). |
| `formato=artigos` | Formato alternativo do PPGEELT (Portaria nº 37/2024): dissertação/tese por artigos. |
| `linhas` | Números de linha (qualificação e defesa). |
| `marcadagua` | Marca d'água "Versão para a banca" / "Versão para qualificação". |
| `referenciaresumo` | Referência do trabalho (NBR 6023) acima do resumo e do abstract. |
| `fonte=times\|libertine`, `titulos=abnt\|capitulo`, `cabecalho=numero\|titulo`, `logos=sim\|nao` | Ajustes finos que substituem o padrão do estilo. |

### Estilo GRVA × ABNT estrito

O estilo padrão (`estilo=grva`) reproduz o visual dos modelos do laboratório. **Não seguem literalmente** a NBR 14724:2024 nem a regra Times/Arial do PPGEELT e da FEELT:
- fonte Libertine;
- títulos "Capítulo N" decorados (a norma fala em *seções*, não em capítulos);
- cabeçalho com o capítulo em itálico ("*Capítulo 3.  Materiais e Métodos*"), fio e número da página à direita (a norma só regula o número). Um título longo demais para uma linha é cortado e termina com "..."; para escolher o texto do cabeçalho, use `\chapter[Título completo][Título curto]{Título completo}` (o primeiro argumento vai para o sumário, que deve repetir o título do texto, NBR 6027, 3.4);
- capa com logos, letras maiores que 12 pt, título antes do autor e o tipo do trabalho (a norma, em 4.1.1, lista: instituição, autor, título, local e ano);
- espaço de 1 em entre o número e o título das seções (a NBR 6024, 4.1, fala em "um espaço", como no estilo `abnt`);
- sumário até a seção quaternária; a quinária fica de fora (a NBR 6027, 3.4, define o sumário como a enumeração das seções; o estilo `abnt` inclui a quinária).

Os títulos de exemplo e os títulos automáticos (Lista de Figuras, Índice de Assuntos...) usam **iniciais maiúsculas** nos dois estilos: a NBR 6024 (4.1 j) deixa o destaque tipográfico livre e nenhuma das normas proíbe esse uso. No estilo `abnt`, capítulos e seções secundárias saem em caixa alta de qualquer forma. Escreva os seus títulos como preferir: o modelo não altera a caixa das palavras.

Todo o resto segue as normas nos dois estilos: margens, espaçamentos, paginação, legendas, listas, sumário, citações e referências. Se a banca ou a coordenação exigir conformidade estrita, use `estilo=abnt`.

---

## 3. Estrutura de pastas

```
main.tex                 arquivo principal (opções e ordem dos elementos)
grva-ufu.cls             classe do modelo (não é preciso editar)
latexmkrc                configuração de compilação (local e Overleaf)
config/
  dados.tex              título, autor, orientação, banca, datas, logos
  pacotes.tex            pacotes extras
  comandos.tex           comandos próprios e teoremas
pre-textuais/            dedicatória, agradecimentos, epígrafe, resumo,
                         abstract, errata, siglas e símbolos
capitulos/               capítulos (01-introducao.tex, ...)
  artigos/               capítulos do formato alternativo
pos-textuais/            glossário, apêndices e anexos
figuras/                 figuras (fontes/ guarda o código das figuras de exemplo)
  logos/                 logos da capa (UFU, FEELT, GRVA, Pós-Elétrica)
referencias/
  referencias.bib        referências do trabalho
  publicacoes.bib        publicações do autor (página "Publicações")
documentos/              ficha catalográfica, ata de defesa e PDFs de artigos
```

---

## 4. Preenchendo os dados (`config/dados.tex`)

| Comando | Uso |
| --- | --- |
| `\titulo{...}`, `\subtitulo{...}` | Título e subtítulo (o subtítulo vem após dois-pontos). |
| `\autor{...}` / `\autor[f]{...}` | Autor(a). `[f]` gera Mestra, Doutora, Bacharela. |
| `\autorreferencia{SOBRENOME, Nome}` | Forma do nome na referência do resumo. |
| `\orientador[f]{...}`, `\coorientador[f]{...}` | Orientação (`[f]`: Orientadora/Coorientadora). |
| `\areaconcentracao{...}` | Área de concentração (pós). Padrão: Processamento da Informação. |
| `\local{...}`, `\ano{...}` | Local e ano de depósito. |
| `\dataqualificacao{...}`, `\dataaprovacao{...}` | Datas da qualificação e da aprovação. |
| `\membrobanca[papel]{Nome}{Instituição}` | Um comando por membro, incluindo orientador(a). Com mais de 4 membros, as assinaturas ficam em duas colunas. |
| `\arquivofichacatalografica{...}`, `\arquivoata{...}` | PDFs oficiais da versão final. |
| `\logocentral{...}`, `\logosrodape{a,b}` | Logos da capa (`{}` desliga). O GRVA está desligado por padrão. |
| `\grau{...}`, `\natureza{...}`, `\programa{...}` | Substituem os textos automáticos, se necessário. No bloco da natureza, se a linha quebrar no hífen do nome do programa, o hífen se repete no início da linha seguinte ("Pós- / -Graduação"), como manda o Acordo Ortográfico de 1990 (Base XX, 6º). |

O título acadêmico padrão do PPGEELT é "Mestre/Doutor em Ciências", conforme o modelo de folha de rosto do manual do programa. Altere com `\grau{...}` se necessário.

---

## 5. Escrevendo

### Citações (NBR 10520:2023) e referências (NBR 6023)

O modelo usa **biblatex-abnt** com **biber**, no sistema **autor-data**. Foi ajustado para a NBR 10520:2023: o sobrenome aparece em caixa alta e baixa nas chamadas, e em caixa alta na lista de referências.

| Comando | Resultado |
| --- | --- |
| `\cite{chave}` | (Silva, 2020) |
| `\cite[p.~45]{chave}` | (Silva, 2020, p. 45) |
| `\textcite{chave}` | Silva (2020) |
| `\cite{a,b}` | (Silva, 2020; Souza; Lima, 2021) |
| `\cite{x2021,x2019}` | (Zeta, 2019, 2021) |
| `\apud{original}{consultada}` | (Oliveira, 1985 *apud* Souza; Lima, 2021) |
| `\textapud{original}{consultada}` | Oliveira (1985 *apud* Souza; Lima, 2021) |
| `\citeauthor{chave}` | Souza e Lima (sem parênteses, para usar na frase) |
| `\citeyear{chave}` | 2020b (com a letra, quando houver) |
| `\epigrafecapitulo[p.~3]{Texto.}{chave}` | epígrafe de capítulo: "Texto." (Silva, 2020b, p. 3) |

Autor sem data **não** vai entre parênteses (NBR 10520:2023, 6.1.3): para "segundo Souza e Lima (2021)", use `\textcite`; `\citeauthor` e `\citeyear` servem para montar a frase à mão.

Regras da NBR 10520:2023 aplicadas automaticamente:
- várias obras na mesma chamada saem em ordem alfabética de autor e, para o mesmo autor, em ordem cronológica (6.1.7 e 6.1.8);
- obras do mesmo autor e ano recebem letras, com as datas completas: (Silva, 2020a, 2020b) (6.1.6);
- as iniciais do prenome só aparecem quando coincidem sobrenome **e** data: (Barbosa, C., 1958) e (Barbosa, O., 1958); na frase, O. Barbosa (1958) (6.1.5);
- na citação de citação, a obra original **não entra** na lista de referências, só a fonte consultada (7.3). Se a obra original também for citada diretamente em outro ponto, ela continua na lista.

Intervalos de páginas usam **hífen**, como nos exemplos das NBR 6023:2025 e 10520:2023: escreva `\cite[p.~5-7]{chave}`; no `.bib`, `pages = {5--7}` já sai como "p. 5-7".

A lista de referências segue a ordem alfabética das NBR 6023 (9.1) e 6033: o artigo inicial de uma entrada pelo título não conta ("A FLOR prometida" fica na letra F) e os números valem pelo valor ("ABNT NBR 6023" antes de "ABNT NBR 10520"; "Lei nº 9.979" antes de "Lei nº 12.384"). Para outra ordem, informe `sorttitle` no `.bib`. Outras regras aplicadas automaticamente:

- todos os autores na lista, mesmo quando são quatro ou mais (NBR 6023, 8.1.1.2: "convém indicar todos"); nas chamadas, "Alves *et al.*";
- obras do mesmo autor e ano recebem a letra também na lista ("2020a", "2020b"), para corresponderem às chamadas (NBR 10520, 6.1.6);
- uma linha em branco de espaço simples entre as referências (NBR 6023, 6.3);
- trabalho em evento: escreva `booktitle = {Anais [...]}`; sai "**Anais** [...]", só a palavra em negrito;
- `@report` sem `publisher` usa `institution` como editora ("Rio de Janeiro: PETROBRAS, 2007").

Dicas para o `.bib` (NBR 6023:2025):

| Tipo de documento | Como preencher |
| --- | --- |
| DOI | Campo `doi`, com ou sem `https://doi.org/`. Sai sempre como "DOI: https://doi.org/…", uma das formas dos exemplos da norma, de modo uniforme em toda a lista (6.8). O Repositório da UFU exige DOI quando ele existe. |
| Documento on-line | `url` e `urldate` geram "Disponível em:" e "Acesso em:", obrigatórios para documentos on-line (6.6). |
| Artigo sem paginação | Para publicação contínua, use o campo `eid` para a e-localização (ex.: `v. 16, n. 2, e15123, 2024`). |
| Trabalho em evento | `eventtitle` (nome do evento), `number` (numeração), `eventyear` e `venue` (ano e cidade) e `booktitle = {Anais [...]}`. Resultado: "In: SIMPÓSIO …, 24., 2022, Natal. Anais [...]. Porto Alegre: SBC, 2022. p. 45-52." Um `eventdate` com dia ou com intervalo de dias sai só com o ano, como pede a norma (7.8.4.1). |
| Anais em série (CEUR, LNCS) | `series` e `volume`. Resultado: "(CEUR Workshop Proceedings, v. 3456)" (8.10). Em `@inproceedings`, o `number` fica só para a numeração do evento. |
| `.bib` exportado do Zotero | O modelo ajusta sozinho: ignora `language` (não é elemento da referência) e, em artigos, `editor` e `publisher`; converte meses em texto (`jan`, `January`) para número; e reduz a data de eventos e de teses ao ano. Ainda é preciso completar à mão o que o Zotero não exporta: o local de publicação dos artigos (`location`, elemento essencial, 7.7.5) e, nos trabalhos em evento, `eventtitle`, `number` e `venue` (sem `eventtitle`, a referência não segue o formato de evento da 7.8.4.1). |
| Trabalho acadêmico | `@thesis` com `type = {Dissertação (Mestrado em …)}`, `institution` e `location`. A referência termina com "local, ano" (7.1.2). |
| Programa de computador | `@software` com `version`. Resultado: "AUTOR. Título. Versão x. Local, ano. Disponível em: …" (7.20). |
| Autor institucional | `{{Nome da Instituição}}` e `shortauthor`. |
| Sobrenome composto | `{Oliveira Neto}`. |

Citação direta longa: ambiente `citacao` (recuo de 4 cm, fonte menor, espaço simples).

### Siglas, símbolos e glossário

- `pre-textuais/siglas.tex`: `\novasigla{ABNT}{Associação Brasileira de Normas Técnicas}` e, no texto, `\gls{ABNT}`. A primeira ocorrência sai por extenso, e de novo no início do texto e de cada resumo, que são lidos isoladamente (NBR 14724:2024, 5.6). As listas só incluem os itens usados. No resumo na outra língua, `\gls` escreveria a forma por extenso na língua em que a sigla foi definida; ali, escreva-a à mão.
- `pre-textuais/simbolos.tex`: `\novosimbolo[unidade]{chave}{símbolo}{descrição}`.
- `pos-textuais/glossario.tex`: `\novotermo{chave}{termo}{definição}`. O glossário sai em ordem alfabética, no formato "Termo: definição." (NBR 14724:2024, 4.2.3.2), com a inicial do termo maiúscula no glossário mesmo que no texto ele apareça em minúsculas. A ordem segue a NBR 6033: palavra por palavra ("Monte Alegre" antes de "Monteiro") e sem considerar acentos ("Ângulo" antes de "Aresta"). Para termos com comandos ou fórmulas, informe a forma de ordenação: `\novotermo[ordem]{chave}{termo}{definição}`.

Não é preciso rodar programas extras.

### Ilustrações e tabelas

- A identificação fica **acima**, com travessão ("Figura 2.1 — Título"), e a fonte **abaixo**: `\fonte{...}`, `\fonteautor` ("Fonte: elaboração própria.", uma das formas da NBR 14724:2024) e `\nota{...}`.
- Título, fonte e notas devem respeitar as margens da ilustração (5.8): use `\ilustracao{\caption{...}\label{...}}{\includegraphics...}{\fonteautor}`. Como no exemplo da norma, o título fica centralizado sobre a ilustração (o título longo quebra dentro da largura dela), e a fonte e as notas ficam alinhadas à margem esquerda da ilustração. O comando não altera a fonte do conteúdo e serve a figuras, subfiguras e quadros. Para tabelas no padrão IBGE, `\IBGEtab{...}{...}{...}` faz o mesmo e reduz a fonte da tabela.
- Espaços: 10 pt entre o título e a ilustração e 4 pt entre a ilustração e a fonte. Para mudar, no preâmbulo: `\setlength{\grvaespacolegenda}{12pt}` e `\setlength{\grvaespacofonte}{6pt}`.
- O título da ilustração fica no tamanho do texto e em espaço simples; fonte, legenda e notas ficam em tamanho menor (NBR 14724:2024, 5.1 e 5.2). Sumário, listas e glossário usam espaçamento 1,5, porque a norma não os inclui entre as exceções.
- Numeração por seção primária (capítulo): Figura 2.1, Tabela 3.2, equação (2.5); nos apêndices, Figura A.1.
- Tipos de ilustração com lista própria: `figure`, `table`, `quadro`, `algorithm` (pseudocódigo com `algpseudocode`) e `lstlisting` (código-fonte). Cada lista só é impressa se tiver itens. Algoritmos e códigos também são ilustrações e precisam de fonte: no `algorithm`, `\fonteautor` vai dentro do ambiente; no código, logo depois de `\end{lstlisting}` (fica a 4 pt da moldura, alinhada à esquerda). Os números de linha do código ficam dentro da mancha.
- Tabelas no padrão IBGE: `booktabs` e `\IBGEtab{legenda}{tabela}{fonte}`.
- Apêndices e anexos: depois de "Z", as letras são dobradas (AA, BB…), como pede a norma.
- Subfiguras: `subfigure` (pacote `subcaption`).
- Referências cruzadas: `\cref{fig:x}` → "Figura 2.1"; `\cref{eq:x}` → "Equação (2.1)". Seções no meio da frase saem em minúscula, como nos exemplos da NBR 6024:2012, 4.4: `\cref{sec:x}` → "seção 1.2". No início da frase, use `\Cref`: "Seção 1.2". Seções primárias aparecem como "capítulo 2" (estilo grva) ou "seção 2" (estilo abnt), palavras de gêneros diferentes; para o texto servir aos dois estilos, comece a frase com `\Cref` ou escreva "(ver `\cref{...}`)", como no exemplo "ver 3.3" da NBR 6024.

### Outros recursos

| Recurso | Comando |
| --- | --- |
| Unidades (vírgula decimal em pt) | `\qty{9.81}{\metre\per\second\squared}`, `\num{1234.5}`, `\unit{\hertz}` |
| Alíneas (NBR 6024) | ambiente `alineas` (a, b, c); subalíneas com travessão (alíneas aninhadas ou `subalineas`) |
| Nome do trabalho no texto | `\nometrabalho` (dissertação, tese ou trabalho) e `\Nometrabalho` (com inicial maiúscula, para títulos) |
| Cronograma (qualificação) | `\marca` pinta a célula do período previsto (ver `capitulos/05-conclusao.tex`). Para mais de cerca de 10 meses, o mesmo arquivo traz uma alternativa comentada, com um bloco por ano. |
| Epígrafe na abertura de capítulo | `\epigrafecapitulo[p.~3]{texto}{chave}`: citação direta com aspas e chamada autor-data (NBR 14724, 4.2.1.6, e NBR 10520); a obra entra nas referências |
| Pendências e trechos revisados | `\todo{...}` e `\rev{...}` (somem na versão final) |
| Índice | `\index{termo}` (impresso só se usado; ver abaixo) |
| Símbolos Unicode no texto | α, β, ≤, →, ∞ etc. funcionam no pdfLaTeX |

### Índice (NBR 6034:2026)

- O título padrão é "Índice de Assuntos", porque a norma pede que o título indique a função do índice. Altere com `\tituloindice{Índice onomástico}`.
- Cabeçalhos com inicial maiúscula, como nos exemplos da norma: `\index{Realidade virtual}`; subcabeçalhos: `\index{Realidade virtual!imersiva}`.
- Remissivas: `\index{RV|see{Realidade virtual}}` sai como "RV *ver* Realidade virtual"; `\index{Imersão|seealso{Presença}}`, como "Imersão, 19 *ver também* Presença". A remissiva sai sempre depois dos números de página, onde quer que o comando esteja. O cabeçalho indicado ("Presença") precisa existir no índice.
- Intervalos: `\index{termo|(}` … `\index{termo|)}` gera "termo, 17-24", com hífen.
- Ordem (NBR 6033:2022) automática: acentos não contam ("Ângulo" fica no A) e números valem pelo valor ("Fase 2" antes de "Fase 10"; "3" antes de "1001"). Para outra ordem, use `\index{chave de ordem@Texto impresso}`.
- Nota explicativa no início do índice: `\textoindice{...}`.
- O índice é processado pelo `upmendex` (MiKTeX e TeX Live), com o estilo `grva-indice.ist` que a classe grava; o `latexmkrc` já faz isso. Sem latexmk, rode `upmendex -s grva-indice.ist main.idx`. (O `makeindex` comum também funciona, mas ordena acentos e números como texto.)
- Trabalho sem nenhum `\index`: nada a fazer. O `latexmkrc` grava um índice vazio, a compilação segue e o índice não é impresso.

### Publicações do autor

`\imprimirpublicacoes{referencias/publicacoes.bib}` cria a página "Publicações", depois dos resumos, em ordem cronológica inversa. Essa página **não faz parte** da lista de elementos pré-textuais da NBR 14724. Para conformidade estrita, comente essa linha no `main.tex` e use `\listapublicacoes{referencias/publicacoes.bib}`, que imprime só a lista, dentro de uma seção do texto (por exemplo, "Publicações Decorrentes" na conclusão) ou de um apêndice.

### Formato alternativo (artigos)

Com `formato=artigos`, o `main.tex` usa os capítulos de `capitulos/artigos/`. Cada artigo recebe uma página de apresentação, e o PDF é inserido logo depois:

```latex
\artigo{Título do artigo}{Referência completa ou situação (aceito, publicado)}{documentos/artigos/artigo1.pdf}
```

---

## 6. Preparando a versão final

1. Troque para `etapa=final`.
2. **Ficha catalográfica**: gere no Portal do Estudante (*Solicitação → Ficha Catalográfica*) e salve como `documentos/ficha-catalografica.pdf`.
3. **Ata de defesa**: baixe o PDF assinado no SEI e salve como `documentos/ata-defesa.pdf`.
4. Se for o caso, inclua a errata (`pre-textuais/errata.tex`).
5. Compile e confira no log se não há avisos `grva-ufu` (pendências de revisão, documentos faltando).
6. **PDF/A**: a primeira linha do `main.tex` (`\DocumentMetadata{pdfstandard=a-2b, ...}`) gera o arquivo declarado como PDF/A-2b (metadados XMP e fontes embutidas), exigido pelo Repositório Institucional. A conformidade foi confirmada com o pdfforge. Os PDFs inseridos (ficha, ata, artigos) também precisam ser compatíveis. Antes do depósito, valide com o [veraPDF](https://verapdf.org).

**Paginação (NBR 14724:2024, 5.3):**
- a capa não é contada;
- a folha de rosto é a folha 1;
- a ficha catalográfica, que na versão digital fica logo após a folha de rosto (4.2.1.1.2), não é contada;
- as demais folhas pré-textuais são contadas, mas não numeradas;
- o número aparece a partir da Introdução, no canto superior direito, continuando a contagem: o topo do número fica a 2 cm da borda superior e o último algarismo, a 2 cm da borda direita (no verso, em `frenteverso`, o número fica no canto superior esquerdo, a 2 cm da borda esquerda).

Margens (5.1): 3 cm (superior e esquerda) e 2 cm (inferior e direita); no verso, em `frenteverso`, esquerda e direita se invertem. A mancha tem um número inteiro de linhas: numa página cheia, a última linha fica a cerca de 2,2 cm da borda inferior, sem nunca invadir a margem de 2 cm.

No modo `frenteverso`, a ficha ocupa o verso da folha de rosto e **entra na contagem**, embora a 5.3 diga que "o verso da folha de rosto [...] não pode ser contado ou numerado". A norma é contraditória aqui: sem contar esse verso, as páginas de número ímpar cairiam no verso da folha, e a 5.2.2 pede que as seções primárias comecem "em página ímpar (anverso)". O modelo segue a 5.2.2.

---

## 7. Solução de problemas

| Sintoma | O que fazer |
| --- | --- |
| `MiKTeX could not find the script engine 'perl'` ao rodar `latexmk` no Windows | O latexmk precisa de Perl. Instale o Strawberry Perl (`winget install StrawberryPerl.StrawberryPerl`) e reabra o terminal, ou use o Git Bash, que já traz Perl. Sem latexmk: `pdflatex main`, `biber main`, `upmendex -s grva-indice.ist main.idx`, `pdflatex main` e `pdflatex main`. |
| Citações aparecem como **??** ou em negrito com a chave | Compile de novo (são precisas várias passagens). No Overleaf: *Recompile from scratch*. Confira se a chave existe no `.bib`. |
| `I found no \citation commands` / biber falha | Não misture `\bibliography` e `\addbibresource`. Use pdfLaTeX + biber (não BibTeX). |
| Lista ou sumário desatualizado | Compile novamente; listas vazias não são impressas. |
| Erro com `\DocumentMetadata` | Use uma distribuição TeX atualizada (2024+). Em último caso, comente a linha; a versão final, porém, precisa de PDF/A. |
| `Unicode character ... not set up` | Caractere não suportado pelo pdfLaTeX. Use o comando LaTeX equivalente. |
| Linha passando da margem direita (`Overfull \hbox`) | O modelo já dá uma folga de espaçamento (`\emergencystretch`) aos parágrafos difíceis. Se ainda sobrar, em geral é uma palavra longa com hífen, que o TeX só quebra no hífen: indique outros pontos de quebra com `\-` (por exemplo, `teach\-er-au\-thor\-ized`) ou reescreva o trecho. |

---

## 8. Créditos e licença

- Classe baseada na **abnTeX2** (LPPL 1.3c) e na **memoir**; referências com **biblatex-abnt**.
- Organização inspirada no modelo LaTeX do PPGMC/FURG.
- O estilo "Capítulo N" se inspira no estilo *Lenny* do pacote `fncychap`.
- Os logotipos pertencem às respectivas instituições e devem ser usados de acordo com suas normas de identidade visual.

O código do modelo pode ser distribuído e modificado sob a LaTeX Project Public License 1.3c ou posterior (texto completo em [`LICENSE`](LICENSE)).

<br/>

---

> Universidade Federal de Uberlândia (UFU)  
Faculdade de Engenharia Elétrica (FEELT)  
(c) 2026 Grupo de Realidade Virtual e Aumentada (GRVA)