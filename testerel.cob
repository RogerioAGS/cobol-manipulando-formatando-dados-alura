       IDENTIFICATION DIVISION.
       PROGRAM-ID. TSTPRG01.
      *----------------------------------------------------------------*
      * OBJETIVO: Programa de teste para leitura e gravacao sequencial *
      *----------------------------------------------------------------*
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARQ-ENT ASSIGN TO "ENTRADA.txt".
           SELECT ARQ-SAI ASSIGN TO "SAIDA.txt".

       DATA DIVISION.
       FILE SECTION.
       FD  ARQ-ENT
           RECORD CONTAINS 80 CHARACTERS.
       01  REG-ENTRADA.
           03 ENTRADA-CHAVE        PIC X(10).
           03 ENTRADA-NOME         PIC X(40).
           03 ENTRADA-VALOR        PIC 9(08)V99.
           03 ENTRADA-FILLER       PIC X(20).

       FD  ARQ-SAI
           RECORD CONTAINS 80 CHARACTERS.
       01  REG-SAIDA.
           03 SAIDA-CHAVE          PIC X(10).
           03 SAIDA-SP1            PIC X(02) VALUE SPACES.
           03 SAIDA-NOME           PIC X(40).
           03 SAIDA-SP2            PIC X(02) VALUE SPACES.
           03 SAIDA-VALOR          PIC ZZZZ0.99.
           03 SAIDA-FILLER         PIC X(14) VALUE SPACES.

       WORKING-STORAGE SECTION.
       01  WS-CONTADORES.
           03 WS-LIDOS             PIC 9(05) VALUE 0.
           03 WS-GRAVADOS          PIC 9(05) VALUE 0.

       01  WS-FLAGS.
           03 WS-FIM-EOF           PIC X(01) VALUE 'N'.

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
           INITIALIZE REG-SAIDA
           
           MOVE ENTRADA-CHAVE  TO SAIDA-CHAVE
           MOVE ENTRADA-NOME   TO SAIDA-NOME
           MOVE ENTRADA-VALOR  TO SAIDA-VALOR

           WRITE REG-SAIDA
           ADD 1 TO WS-GRAVADOS

           PERFORM 2100-LER-REGISTRO.

       2100-LER-REGISTRO.
           READ ARQ-ENT
               AT END
                   MOVE 'S' TO WS-FIM-EOF
               NOT AT END
                   ADD 1 TO WS-LIDOS
           END-READ.

       3000-FINALIZAR.
           CLOSE ARQ-ENT
                 ARQ-SAI
           DISPLAY '****************************************'
           DISPLAY '* FIM DO PROCESSAMENTO - TSTPRG01      *'
           DISPLAY '* REGISTROS LIDOS    : ' WS-LIDOS
           DISPLAY '* REGISTROS GRAVADOS : ' WS-GRAVADOS
           DISPLAY '****************************************'.