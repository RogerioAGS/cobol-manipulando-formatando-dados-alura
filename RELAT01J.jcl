//RELAT01J JOB (ACCT#),'RELATORIO BATCH',CLASS=A,MSGCLASS=X,
//             NOTIFY=&SYSUID
//*************************************************************
//* CARTAO JOB: Define contabilidade, classe e usuario executor
//*************************************************************
//STEP01   EXEC PGM=RELAT01
//*************************************************************
//* STEP01: Executa o programa compilado (LOADLIB)
//*************************************************************
//STEPLIB  DD DSN=SEU.PROD.LOADLIB,DISP=SHR
//ENTRADA  DD DSN=EMP.DADOS.CLIENTES.KSDS,DISP=SHR
//SAIDA    DD DSN=EMP.RELATORIOS.DIARIO(+1),
//             DISP=(NEW,CATLG,DELETE),
//             SPACE=(CYL,(5,2),RLSE),
//             DCB=(RECFM=FB,LRECL=100,BLKSIZE=0)
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//