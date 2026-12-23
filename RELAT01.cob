       IDENTIFICATION DIVISION.
       PROGRAM-ID. RELAT01.
      *----------------------------------------------------------------*
      * OBJETIVO: Processamento batch com varredura total por 'A'      *
      *----------------------------------------------------------------*
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARQ-ENT ASSIGN TO ENTRADA.
           SELECT ARQ-SAI ASSIGN TO SAIDA.

       DATA DIVISION.
       FILE SECTION.
       FD  ARQ-ENT
           RECORD CONTAINS 80 CHARACTERS.
       01  REG-ENTRADA             PIC X(80).

       FD  ARQ-SAI
           RECORD CONTAINS 100 CHARACTERS.
       01  REG-SAIDA               PIC X(100).

       WORKING-STORAGE SECTION.
       01  WS-EOF                  PIC X(01) VALUE 'N'.
       01  WS-LIDOS                PIC 9(05) VALUE 0.
       01  WS-GRAVADOS             PIC 9(05) VALUE 0.

      * Variavel auxiliar para inspecionar a linha
       01  WS-IND                  PIC 9(02) VALUE 0.
       01  WS-ENCONTROU            PIC X(01) VALUE 'N'.

       01  WS-LINHA-RELATORIO.
           03 R-ID                 PIC X(05).
           03 FILLER               PIC X(03) VALUE SPACES.
           03 R-NOME               PIC X(35).
           03 FILLER               PIC X(03) VALUE SPACES.
           03 R-VALOR              PIC ZZ,ZZZ,ZZ9.99.
           03 FILLER               PIC X(37) VALUE SPACES.

       PROCEDURE DIVISION.
      *> cobol-lint CL002 0000-principal
       0000-PRINCIPAL.
           PERFORM 1000-INICIALIZAR
           PERFORM 2000-PROCESSAR UNTIL WS-EOF = 'S'
           PERFORM 3000-FINALIZAR
           GOBACK.

       1000-INICIALIZAR.
           OPEN INPUT ARQ-ENT
                OUTPUT ARQ-SAI
           PERFORM 2100-LER.

       2000-PROCESSAR.
           MOVE 'N' TO WS-ENCONTROU

      * Varre os primeiros 50 caracteres da linha procurando pela letra 'A'
           PERFORM VARYING WS-IND FROM 1 BY 1 UNTIL WS-IND > 50
               IF REG-ENTRADA(WS-IND:1) = 'A' OR 
                  REG-ENTRADA(WS-IND:1) = 'a'
                   MOVE 'S' TO WS-ENCONTROU
               END-IF
           END-PERFORM

           IF WS-ENCONTROU = 'S'
              MOVE SPACES             TO WS-LINHA-RELATORIO
              MOVE REG-ENTRADA(1:5)   TO R-ID
              MOVE REG-ENTRADA(6:35)  TO R-NOME
              MOVE 1500.00            TO R-VALOR
              MOVE WS-LINHA-RELATORIO TO REG-SAIDA
              WRITE REG-SAIDA
              ADD 1 TO WS-GRAVADOS
           END-IF

           PERFORM 2100-LER.

       2100-LER.
           READ ARQ-ENT
               AT END
                   MOVE 'S'       TO WS-EOF
               NOT AT END
                   ADD 1          TO WS-LIDOS
           END-READ.

       3000-FINALIZAR.
           CLOSE ARQ-ENT
                 ARQ-SAI
           DISPLAY '========================================'
           DISPLAY ' RELATORIO PROCESSADO COM SUCESSO       '
           DISPLAY ' REGISTROS LIDOS    : ' WS-LIDOS
           DISPLAY ' REGISTROS GRAVADOS : ' WS-GRAVADOS
           DISPLAY '========================================'.