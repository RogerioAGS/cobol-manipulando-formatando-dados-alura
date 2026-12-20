# COBOL: manipulando e formatando dados — Alura

Repositório com programas, rotinas batch e arquivos de exemplo desenvolvidos no curso **COBOL: manipulando e formatando dados** (8h) da **Alura**.

## 🎯 Objetivo

Aprofundar técnicas tradicionais de leitura, cruzamento, formatação e saída de dados em COBOL voltadas para rotinas corporativas e processamento batch.

## 🗂️ Estrutura do Repositório

```text
cobol-manipulando-formatando-dados-alura/
├── 01-leitura-e-formatacao/
├── 02-balance-line/
├── 03-relatorios/
├── 04-manipulacao-csv/
├── copybooks/
├── dados/
│   ├── entrada/
│   └── saida/
├── .gitignore
└── README.md
```

## 📚 Conteúdos Praticados

- **Manipulação e Formatação de Dados:** tratamento de campos numéricos, máscaras de edição e layouts posicionais
- **Balance Line:** algoritmo clássico de cruzamento entre arquivos sequenciais ordenados (mestre/movimento)
- **Geração de Relatórios:** cabeçalhos, detalhes, totalizadores e finalização de relatórios batch
- **Arquivos CSV:** leitura, parsing e gravação de dados delimitados em COBOL

## 🛠️ Tecnologias e Ferramentas

- **Linguagem:** COBOL
- **Compilação / Execução:** GnuCOBOL (`cobc`)
- **Ambiente e Versionamento:** VS Code (IBM Z Open Editor), Git e GitHub

## ⚙️ Como Executar (GnuCOBOL)

1. Clone o repositório:
   ```bash
   git clone [https://github.com/RogerioAGS/cobol-manipulando-formatando-dados-alura.git](https://github.com/RogerioAGS/cobol-manipulando-formatando-dados-alura.git)
   ```
2. Compile o programa desejado indicando a pasta de copybooks (`-I copybooks`):
   ```bash
   cobc -x -free -I copybooks 02-balance-line/NOME_DO_PROGRAMA.cbl -o programa
   ```
   *(Remova a flag `-free` caso o fonte esteja em formato fixo tradicional — colunas 8 a 72.)*
3. Execute o binário gerado a partir da pasta que contém os arquivos de entrada/saída:
   ```bash
   ./programa
   ```
