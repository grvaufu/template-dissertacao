# Documentos oficiais

Arquivos usados **somente na etapa final** (`etapa=final`):

| Arquivo | Origem |
| --- | --- |
| `ficha-catalografica.pdf` | Portal do Estudante → *Solicitação* → *Ficha Catalográfica* (ou pelo e-mail fichacatalografica@dirbi.ufu.br). Inserida logo após a folha de rosto e não contada na paginação. |
| `ata-defesa.pdf` | Ata de defesa assinada no SEI. Substitui a folha de aprovação gerada pelo modelo. Se o arquivo não existir, o modelo gera uma folha de aprovação com a data definida em `\dataaprovacao`. |
| `artigos/*.pdf` | PDFs dos artigos do formato alternativo (`formato=artigos`). |

Os nomes podem ser alterados em `config/dados.tex`
(`\arquivofichacatalografica{...}` e `\arquivoata{...}`).
