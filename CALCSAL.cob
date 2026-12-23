       IDENTIFICATION DIVISION.
       PROGRAM-ID. CALCSAL.
      *----------------------------------------------------------------*
      * OBJETIVO: Programa de calculo de reajuste salarial e validacao *
      *           de regras de negocio com condicionais.               *
      *----------------------------------------------------------------*
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARQ-ENT ASSIGN TO "FUNCIONARIOS.txt".
           SELECT ARQ-SAI ASSIGN TO "RELATORIO.txt".

       DATA DIVISION.
       FILE SECTION.
       FD  ARQ-ENT
           RECORD CONTAINS 80 CHARACTERS.
       01  REG-ENTRADA.
           03 ENTR-CODIGO          PIC X(04).
           03 ENTR-NOME            PIC X(30).
           03 ENTR-CARGO           PIC X(01).
              88 CARGO-GERENTE     VALUE 'G'.
              88 CARGO-ANALISTA    VALUE 'A'.
              88 CARGO-OPERARIO    VALUE 'O'.
           03 ENTR-SALARIO         PIC 9(06)V99.
           03 ENTR-FILLER          PIC X(37).

       FD  ARQ-SAI
           RECORD CONTAINS 100 CHARACTERS.
       01  REG-SAIDA               PIC X(100).

       WORKING-STORAGE SECTION.
       01  WS-FIM-EOF              PIC X(01) VALUE 'N'.
       01  WS-CONT-LIDOS           PIC 9(03) VALUE 0.
       01  WS-CONT-GRAVADOS        PIC 9(03) VALUE 0.

       01  WS-CALCULOS.
           03 WS-VALOR-AUMENTO     PIC 9(06)V99 VALUE 0.
           03 WS-NOVO-SALARIO      PIC 9(06)V99 VALUE 0.

      * Layout da linha de relatorio formatada (Corrigido para mascara GnuCOBOL)
       01  WS-LINHA-RELATORIO.
           03 R-CODIGO             PIC X(04).
           03 FILLER               PIC X(02) VALUE SPACES.
           03 R-NOME               PIC X(30).
           03 FILLER               PIC X(02) VALUE SPACES.
           03 R-CARGO              PIC X(10).
           03 FILLER               PIC X(02) VALUE SPACES.
           03 R-SAL-ATUAL          PIC ZZ,ZZZ,ZZ9.99.
           03 FILLER               PIC X(02) VALUE SPACES.
           03 R-NOVO-SAL           PIC ZZ,ZZZ,ZZ9.99.

       PROCEDURE DIVISION.
      *> cobol-lint CL002 0000-principal
       0000-PRINCIPAL.
           PERFORM 1000-INICIALIZAR
           PERFORM 2000-PROCESSAR UNTIL WS-FIM-EOF = 'S'
           PERFORM 3000-FINALIZAR
           GOBACK.

       1000-INICIALIZAR.
           OPEN INPUT ARQ-ENT
                OUTPUT ARQ-SAI
           PERFORM 2100-LER-REGISTRO.

       2000-PROCESSAR.
           INITIALIZE WS-CALCULOS
                      WS-LINHA-RELATORIO

      * Aplicando regras de negocio com ponto decimal padrao do compilador
           EVALUATE TRUE
               WHEN CARGO-GERENTE
                   COMPUTE WS-VALOR-AUMENTO = ENTR-SALARIO * 0.10
                   MOVE 'GERENTE'    TO R-CARGO
               WHEN CARGO-ANALISTA
                   COMPUTE WS-VALOR-AUMENTO = ENTR-SALARIO * 0.15
                   MOVE 'ANALISTA'   TO R-CARGO
               WHEN CARGO-OPERARIO
                   COMPUTE WS-VALOR-AUMENTO = ENTR-SALARIO * 0.20
                   MOVE 'OPERARIO'   TO R-CARGO
               WHEN OTHER
                   COMPUTE WS-VALOR-AUMENTO = ENTR-SALARIO * 0.05
                   MOVE 'OUTROS'     TO R-CARGO
           END-EVALUATE

           COMPUTE WS-NOVO-SALARIO = ENTR-SALARIO + WS-VALOR-AUMENTO

      * Movendo dados para o formato de relatorio
           MOVE ENTR-CODIGO        TO R-CODIGO
           MOVE ENTR-NOME          TO R-NOME
           MOVE ENTR-SALARIO       TO R-SAL-ATUAL
           MOVE WS-NOVO-SALARIO    TO R-NOVO-SAL

           MOVE WS-LINHA-RELATORIO TO REG-SAIDA
           WRITE REG-SAIDA
           ADD 1 TO WS-CONT-GRAVADOS

           PERFORM 2100-LER-REGISTRO.

       2100-LER-REGISTRO.
           READ ARQ-ENT
               AT END
                   MOVE 'S' TO WS-FIM-EOF
               NOT AT END
                   ADD 1 TO WS-CONT-LIDOS
           END-READ.

       3000-FINALIZAR.
           CLOSE ARQ-ENT
                 ARQ-SAI
           DISPLAY '----------------------------------------'
           DISPLAY 'PROCESSAMENTO DE REAJUSTE CONCLUIDO'
           DISPLAY 'REGISTROS LIDOS    : ' WS-CONT-LIDOS
           DISPLAY 'REGISTROS GRAVADOS : ' WS-CONT-GRAVADOS
           DISPLAY '----------------------------------------'.