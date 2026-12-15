# Currículos

O currículo da área de desenvolvimento é o `../assets/curriculo-igor-santos.pdf` (usado no portfólio).
Aqui ficam os **planos B**: versões para vagas fora de TI, onde o que vende é atendimento,
habilitação, formação e disponibilidade — não projeto de código.

| Arquivo | Vaga |
|---|---|
| `zaaz-tecnico-operacional.html` → `curriculo-igor-santos-tecnico-operacional.pdf` | Técnico Operacional — ZaaZ Telecom (Piripiri – PI) |
| `zaaz-tecnico-operacional-email.txt` | texto do e-mail de candidatura (a vaga pede envio por e-mail) |
| `viore-assistente-comercial.html` → `curriculo-igor-santos-assistente-comercial.pdf` | Assistente Comercial e Administrativo — Clínica Viore (Piripiri – PI) |
| `viore-assistente-comercial-whatsapp.txt` | mensagem de envio (a vaga pede currículo por WhatsApp) |
| `curriculo-igor-santos-geral.html` → `curriculo-igor-santos-geral.pdf` | **Currículo geral** — serve para qualquer vaga (atendimento, vendas, admin, TI) |
| `viore-assistente-comercial.html` → `curriculo-igor-santos-assistente-comercial.pdf` | Assistente Comercial e Administrativo — Clínica Viore (Piripiri – PI) |
| `viore-assistente-comercial-whatsapp.txt` | mensagem de envio (a vaga pede currículo por WhatsApp) |

## Como gerar o PDF

```bash
./build.sh zaaz-tecnico-operacional.html curriculo-igor-santos-tecnico-operacional.pdf
```

O segundo argumento é o nome do PDF. Sem ele, o PDF usa o nome do HTML — para anexo em
e-mail, prefira um nome legível (`curriculo-igor-santos-<cargo>.pdf`).

Usa o Chrome em modo headless (`--print-to-pdf`). O CSS do HTML já define A4, margens e
quebra de página.

## Regras destes currículos

- **Uma página.** Se passar de uma, corta conteúdo — não diminui a fonte abaixo de ~9,5pt.
- **Uma coluna, sem foto, sem ícone, sem tabela.** Passa em ATS e imprime igual em qualquer lugar.
- **Palavras da vaga no objetivo e no resumo** (ex.: "instalação e manutenção de internet").
- **Ordem por relevância, não por vaidade:** primeiro o que a vaga pediu, depois o resto.
- **Nada inventado.** Sem curso, sem CNH, sem tempo de experiência que não exista. O que falta
  vira disponibilidade para fazer (ex.: "disponibilidade para os cursos NR 10 e NR 35").
- **Sem projeto de código** em vaga operacional. Formação e experiência de trabalho bastam.

## Dados que se repetem

Nome, telefone, e-mail, cidade, formação e CNH estão no topo de cada HTML. Se mudar um dado,
mude em todos os arquivos — e no `config/candidate.js` do `linkedin-auto-apply`, que é o que
os formulários de candidatura leem.

## `plano-b.json` — os dados soltos

É a fonte da verdade dos fatos usados nestes currículos: dados públicos, CNH,
disponibilidade, as três experiências (com bullets prontos), formação, cursos, idiomas,
conhecimentos, o resumo curto e a lista de **`nao_afirmar`** (o que não pode entrar no
currículo porque não é verdade ou não foi medido).

Também guarda o log `candidaturas`: onde mandou, por qual canal, com qual PDF e em que pé
está. Ao enviar uma candidatura, troque o `status` (`a enviar` → `enviada` → `entrevista` →
`resposta: não` / `contratado`).

Regras:

- **Nada de CPF, RG ou endereço completo** aqui — este repositório é público (GitHub Pages).
  Documento e endereço ficam em `linkedin-auto-apply/config/personal.local.js`, gitignored.
- O HTML é o layout; o JSON são os fatos. Mudou um fato? Mude no JSON **e** no HTML do
  currículo que já existe. Cada currículo novo parte do JSON.
- `nao_afirmar` existe para não inventar. Se a vaga pede algo da lista, escreva
  "disponibilidade para aprender/fazer", nunca "experiência em".
