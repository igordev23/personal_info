# Currículos

O currículo da área de desenvolvimento é o `../assets/curriculo-igor-santos.pdf` (usado no portfólio).
Aqui ficam os **planos B**: versões para vagas fora de TI, onde o que vende é atendimento,
habilitação, formação e disponibilidade — não projeto de código.

| Arquivo | Vaga |
|---|---|
| `zaaz-tecnico-operacional.html` → `curriculo-igor-santos-tecnico-operacional.pdf` | Técnico Operacional — ZaaZ Telecom (Piripiri – PI) |
| `zaaz-tecnico-operacional-email.txt` | texto do e-mail de candidatura (a vaga pede envio por e-mail) |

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
