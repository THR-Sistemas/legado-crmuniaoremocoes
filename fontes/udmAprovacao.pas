unit udmAprovacao;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.Provider, Datasnap.DBClient, IdIOHandler, IdIOHandlerSocket,
  IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdComponent, IdTCPConnection,
  IdTCPClient, IdExplicitTLSClientServerBase, IdMessageClient, IdSMTPBase,
  IdSMTP, IdMessage, IdBaseComponent, IdAntiFreezeBase, Vcl.IdAntiFreeze,
  Vcl.ExtCtrls;

type
  TdmAprovacao = class(TDataModule)
    sqlMov: TSQLDataSet;
    dspMov: TDataSetProvider;
    cdsMov: TClientDataSet;
    dtsMov: TDataSource;
    sqlItens: TSQLDataSet;
    dspItens: TDataSetProvider;
    cdsItens: TClientDataSet;
    dstItens: TDataSource;
    sqlCentroCusto: TSQLDataSet;
    dspCentroCusto: TDataSetProvider;
    cdsCentroCusto: TClientDataSet;
    dtsCentroCusto: TDataSource;
    sqlLanc: TSQLDataSet;
    dspLanc: TDataSetProvider;
    cdsLanc: TClientDataSet;
    dtsLanc: TDataSource;
    sqlCCLanc: TSQLDataSet;
    sqlCCLancCODCCUSTO: TWideStringField;
    sqlCCLancNOME: TWideStringField;
    dspCClanc: TDataSetProvider;
    cdsCCLanc: TClientDataSet;
    cdsCCLancCODCCUSTO: TWideStringField;
    cdsCCLancNOME: TWideStringField;
    dtsCCLanc: TDataSource;
    sqlFornecedores: TSQLDataSet;
    sqlFornecedoresNOMEFANTASIA: TWideStringField;
    sqlFornecedoresCODCFO: TWideStringField;
    sqlFornecedoresTELEFONE: TWideStringField;
    sqlFornecedoresCONTATO: TWideStringField;
    dspFornecedores: TDataSetProvider;
    cdsFornecedores: TClientDataSet;
    cdsFornecedoresNOMEFANTASIA: TWideStringField;
    cdsFornecedoresCODCFO: TWideStringField;
    cdsFornecedoresTELEFONE: TWideStringField;
    cdsFornecedoresCONTATO: TWideStringField;
    dtsFornecedores: TDataSource;
    sqlCotItens: TSQLDataSet;
    dspCotItens: TDataSetProvider;
    cdsCotItens: TClientDataSet;
    dtsCotItens: TDataSource;
    sqlCotValores: TSQLDataSet;
    sqlCotValoresVALNEGOCIADO: TFMTBCDField;
    sqlCotValoresDATAENTREGA: TSQLTimeStampField;
    sqlCotValoresVALTRB: TFMTBCDField;
    sqlCotValoresDESPESA: TFMTBCDField;
    sqlCotValoresCODCPG: TWideStringField;
    dspCotValores: TDataSetProvider;
    cdsCotValores: TClientDataSet;
    cdsCotValoresVALNEGOCIADO: TFMTBCDField;
    cdsCotValoresDATAENTREGA: TSQLTimeStampField;
    cdsCotValoresVALTRB: TFMTBCDField;
    cdsCotValoresDESPESA: TFMTBCDField;
    cdsCotValoresCODCPG: TWideStringField;
    dtsCotValores: TDataSource;
    sqlHistItem: TSQLDataSet;
    dspHistItem: TDataSetProvider;
    cdsHistItem: TClientDataSet;
    dtsHistItem: TDataSource;
    sqlHistCC: TSQLDataSet;
    sqlHistCCNUMERODOCUMENTO: TWideStringField;
    sqlHistCCDATAEMISSAO: TSQLTimeStampField;
    sqlHistCCDATAVENCIMENTO: TSQLTimeStampField;
    sqlHistCCDATABAIXA: TSQLTimeStampField;
    sqlHistCCHISTORICO: TWideStringField;
    sqlHistCCNOMEFANTASIA: TWideStringField;
    dspHistCC: TDataSetProvider;
    cdsHistCC: TClientDataSet;
    dtsHistCC: TDataSource;
    cdsHistCCNUMERODOCUMENTO: TWideStringField;
    cdsHistCCDATAEMISSAO: TSQLTimeStampField;
    cdsHistCCDATAVENCIMENTO: TSQLTimeStampField;
    cdsHistCCDATABAIXA: TSQLTimeStampField;
    cdsHistCCHISTORICO: TWideStringField;
    cdsHistCCNOMEFANTASIA: TWideStringField;
    sqlHistCCCODTDO: TWideStringField;
    cdsHistCCCODTDO: TWideStringField;
    sqlReprovacao: TSQLDataSet;
    sqlReprovacaoREPROVADO: TWideStringField;
    dspReprovacao: TDataSetProvider;
    cdsReprovacao: TClientDataSet;
    cdsReprovacaoREPROVADO: TWideStringField;
    dtsReprovacao: TDataSource;
    IdAntiFreeze1: TIdAntiFreeze;
    IdMessage1: TIdMessage;
    IdSMTP1: TIdSMTP;
    IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL;
    sqlMovCODTMV: TWideStringField;
    sqlMovNOME: TWideStringField;
    sqlMovNUMEROMOV: TWideStringField;
    sqlMovDATAEMISSAO: TSQLTimeStampField;
    sqlMovCODCFO: TWideStringField;
    sqlMovCLIENTE: TWideStringField;
    sqlMovCODCPG: TWideStringField;
    sqlMovCONDPAGTO: TWideStringField;
    sqlMovCODCOLIGADA: TFMTBCDField;
    sqlMovIDMOV: TFMTBCDField;
    sqlMovSTATUS: TFMTBCDField;
    sqlMovCODFILIAL: TFMTBCDField;
    sqlMovRECCREATEDBY: TWideStringField;
    cdsMovCODTMV: TWideStringField;
    cdsMovNOME: TWideStringField;
    cdsMovNUMEROMOV: TWideStringField;
    cdsMovDATAEMISSAO: TSQLTimeStampField;
    cdsMovCODCFO: TWideStringField;
    cdsMovCLIENTE: TWideStringField;
    cdsMovCODCPG: TWideStringField;
    cdsMovCONDPAGTO: TWideStringField;
    cdsMovCODCOLIGADA: TFMTBCDField;
    cdsMovIDMOV: TFMTBCDField;
    cdsMovSTATUS: TFMTBCDField;
    cdsMovCODFILIAL: TFMTBCDField;
    cdsMovRECCREATEDBY: TWideStringField;
    sqlLancCODCOLIGADA: TFMTBCDField;
    sqlLancCODTDO: TWideStringField;
    sqlLancCODFILIAL: TFMTBCDField;
    sqlLancIDLAN: TFMTBCDField;
    sqlLancNUMERODOCUMENTO: TWideStringField;
    sqlLancDATAEMISSAO: TSQLTimeStampField;
    sqlLancDATAVENCIMENTO: TSQLTimeStampField;
    sqlLancHISTORICO: TWideStringField;
    sqlLancCODTB1FLX: TWideStringField;
    sqlLancDESCRICAO: TWideStringField;
    sqlLancCODCFO: TWideStringField;
    sqlLancNOME: TWideStringField;
    sqlLancCHAPA: TWideStringField;
    sqlLancFUNCIONARIO: TWideStringField;
    sqlLancSTATUS: TFMTBCDField;
    sqlLancRECCREATEDBY: TWideStringField;
    cdsLancCODCOLIGADA: TFMTBCDField;
    cdsLancCODTDO: TWideStringField;
    cdsLancCODFILIAL: TFMTBCDField;
    cdsLancIDLAN: TFMTBCDField;
    cdsLancNUMERODOCUMENTO: TWideStringField;
    cdsLancDATAEMISSAO: TSQLTimeStampField;
    cdsLancDATAVENCIMENTO: TSQLTimeStampField;
    cdsLancHISTORICO: TWideStringField;
    cdsLancCODTB1FLX: TWideStringField;
    cdsLancDESCRICAO: TWideStringField;
    cdsLancCODCFO: TWideStringField;
    cdsLancNOME: TWideStringField;
    cdsLancCHAPA: TWideStringField;
    cdsLancFUNCIONARIO: TWideStringField;
    cdsLancSTATUS: TFMTBCDField;
    cdsLancRECCREATEDBY: TWideStringField;
    sqlItensCODCOLIGADA: TFMTBCDField;
    sqlItensIDMOV: TFMTBCDField;
    sqlItensIDPRD: TFMTBCDField;
    sqlItensQUANTIDADE: TFMTBCDField;
    sqlItensCODIGOPRD: TWideStringField;
    sqlItensDESCRICAO: TWideStringField;
    sqlItensCODUND: TWideStringField;
    sqlItensHISTORICOCURTO: TWideStringField;
    cdsItensCODCOLIGADA: TFMTBCDField;
    cdsItensIDMOV: TFMTBCDField;
    cdsItensIDPRD: TFMTBCDField;
    cdsItensQUANTIDADE: TFMTBCDField;
    cdsItensCODIGOPRD: TWideStringField;
    cdsItensDESCRICAO: TWideStringField;
    cdsItensCODUND: TWideStringField;
    cdsItensHISTORICOCURTO: TWideStringField;
    sqlCentroCustoIDMOV: TFMTBCDField;
    sqlCentroCustoCODCCUSTO: TWideStringField;
    sqlCentroCustoNOME: TWideStringField;
    sqlCentroCustoCODCOLIGADA: TFMTBCDField;
    cdsCentroCustoIDMOV: TFMTBCDField;
    cdsCentroCustoCODCCUSTO: TWideStringField;
    cdsCentroCustoNOME: TWideStringField;
    cdsCentroCustoCODCOLIGADA: TFMTBCDField;
    sqlCotItensSEQ: TFMTBCDField;
    sqlCotItensCODIGOPRD: TWideStringField;
    sqlCotItensDESCRICAO: TWideStringField;
    sqlCotItensUND: TWideStringField;
    sqlCotItensQTD: TFMTBCDField;
    sqlCotItensNUMEROMOV: TWideStringField;
    sqlCotItensCODCCUSTO: TWideStringField;
    cdsCotItensSEQ: TFMTBCDField;
    cdsCotItensCODIGOPRD: TWideStringField;
    cdsCotItensDESCRICAO: TWideStringField;
    cdsCotItensUND: TWideStringField;
    cdsCotItensQTD: TFMTBCDField;
    cdsCotItensNUMEROMOV: TWideStringField;
    cdsCotItensCODCCUSTO: TWideStringField;
    sqlLancVALORORIGINAL: TWideStringField;
    sqlLancVALORLIQUIDO: TWideStringField;
    sqlLancVALORDESCONTO: TWideStringField;
    cdsLancVALORORIGINAL: TWideStringField;
    cdsLancVALORLIQUIDO: TWideStringField;
    cdsLancVALORDESCONTO: TWideStringField;
    sqlMovVALORBRUTO: TWideStringField;
    sqlMovVALORLIQUIDO: TWideStringField;
    cdsMovVALORBRUTO: TWideStringField;
    cdsMovVALORLIQUIDO: TWideStringField;
    sqlCCLancVALOR: TWideStringField;
    cdsCCLancVALOR: TWideStringField;
    sqlItensPRECOUNITARIO: TWideStringField;
    sqlItensVALORTOTALITEM: TWideStringField;
    sqlItensVALORDESC: TWideStringField;
    cdsItensPRECOUNITARIO: TWideStringField;
    cdsItensVALORTOTALITEM: TWideStringField;
    cdsItensVALORDESC: TWideStringField;
    sqlCentroCustoVALOR: TWideStringField;
    cdsCentroCustoVALOR: TWideStringField;
    sqlHistCCVALOR: TWideStringField;
    cdsHistCCVALOR: TWideStringField;
    sqlItensCODCCUSTO: TWideStringField;
    cdsItensCODCCUSTO: TWideStringField;
    sqlCentroCustoItem: TSQLDataSet;
    sqlCentroCustoItemCODCOLIGADA: TFMTBCDField;
    sqlCentroCustoItemIDMOV: TFMTBCDField;
    sqlCentroCustoItemNSEQITMMOV: TFMTBCDField;
    sqlCentroCustoItemCODCCUSTO: TWideStringField;
    sqlCentroCustoItemPERCENTUAL: TFMTBCDField;
    sqlCentroCustoItemNOME: TWideStringField;
    dspCentroCustoItem: TDataSetProvider;
    cdsCentroCustoItem: TClientDataSet;
    cdsCentroCustoItemCODCOLIGADA: TFMTBCDField;
    cdsCentroCustoItemIDMOV: TFMTBCDField;
    cdsCentroCustoItemNSEQITMMOV: TFMTBCDField;
    cdsCentroCustoItemPERCENTUAL: TFMTBCDField;
    cdsCentroCustoItemCODCCUSTO: TWideStringField;
    cdsCentroCustoItemNOME: TWideStringField;
    dtsCentroCustoItem: TDataSource;
    sqlCentroCustoItemVALOR: TWideStringField;
    cdsCentroCustoItemVALOR: TWideStringField;
    sqlHistItemCODCFO: TWideStringField;
    sqlHistItemNOMEFANTASIA: TWideStringField;
    sqlHistItemDATAEMISSAO: TSQLTimeStampField;
    sqlHistItemCODIGOPRD: TWideStringField;
    sqlHistItemDESCRICAO: TWideStringField;
    sqlHistItemQUANTIDADE: TFMTBCDField;
    sqlHistItemPRECOUNITARIO: TWideStringField;
    sqlHistItemCODUND: TWideStringField;
    sqlHistItemCODTMV: TWideStringField;
    sqlHistItemCODCOLIGADA: TFMTBCDField;
    sqlHistItemSELECIONADA: TFMTBCDField;
    sqlHistItemIDMOV: TFMTBCDField;
    sqlHistItemNSEQITMMOV: TFMTBCDField;
    sqlHistItemCODCCUSTO: TWideStringField;
    sqlHistItemNOME: TWideStringField;
    sqlHistItemPRECOTOTAL: TWideStringField;
    sqlHistItemVALOR: TFMTBCDField;
    sqlHistItemPERCENTUAL: TFMTBCDField;
    sqlHistItemVALORSTRING: TWideStringField;
    sqlHistItemPERCENTUALSTRING: TWideStringField;
    cdsHistItemCODCFO: TWideStringField;
    cdsHistItemNOMEFANTASIA: TWideStringField;
    cdsHistItemDATAEMISSAO: TSQLTimeStampField;
    cdsHistItemCODIGOPRD: TWideStringField;
    cdsHistItemDESCRICAO: TWideStringField;
    cdsHistItemQUANTIDADE: TFMTBCDField;
    cdsHistItemPRECOUNITARIO: TWideStringField;
    cdsHistItemCODUND: TWideStringField;
    cdsHistItemCODTMV: TWideStringField;
    cdsHistItemCODCOLIGADA: TFMTBCDField;
    cdsHistItemSELECIONADA: TFMTBCDField;
    cdsHistItemIDMOV: TFMTBCDField;
    cdsHistItemNSEQITMMOV: TFMTBCDField;
    cdsHistItemCODCCUSTO: TWideStringField;
    cdsHistItemNOME: TWideStringField;
    cdsHistItemPRECOTOTAL: TWideStringField;
    cdsHistItemVALOR: TFMTBCDField;
    cdsHistItemPERCENTUAL: TFMTBCDField;
    cdsHistItemVALORSTRING: TWideStringField;
    cdsHistItemPERCENTUALSTRING: TWideStringField;
    procedure cdsHistItemAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
    function TipoDocAtualizar : String;
  public
    { Public declarations }
    procedure AtualizaMov(DataIni, DataFim : TDateTime; Mov : String; Emp : String);
    procedure AtualizaLanc(DataIni, DataFim : TDateTime; Emp, TipoDoc : String);
    procedure AtualizaHistItem(idprd, registros, idmov, coligada: integer; Emp, Mov: String; DataEmissao : TDateTime; SQLcodccusto : String = '');
    procedure AtualizaHistCC(codccusto, Emp, codcfo : String; registros : integer);
  end;

var
  dmAprovacao: TdmAprovacao;

implementation

uses udmPrincipal, untVisaoAprovacao, untFuncoes;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmAprovacao.AtualizaHistCC(codccusto, Emp, codcfo : String; registros : integer);
var
  Empresa : String;
begin
  Empresa := StringReplace(Emp, ';', ',', [rfReplaceAll, rfIgnoreCase]);

  cdsHistCC.Close;
  sqlHistCC.CommandText := ' SELECT B.NUMERODOCUMENTO, B.DATAEMISSAO, B.DATAVENCIMENTO, '+
                           ' B.DATABAIXA, B.HISTORICO, C.NOMEFANTASIA,                  '+
                           ' to_char(A.VALOR,''FM999G999G999D90'') VALOR, B.CODTDO      '+
                           ' FROM FLANRATCCU  A                                         '+
                           ' INNER JOIN FLAN B ON A.CODCOLIGADA = B.CODCOLIGADA         '+
                           ' AND A.IDLAN = B.IDLAN                                      '+
                           ' INNER JOIN FCFO C ON C.CODCOLIGADA = B.CODCOLCFO           '+
                           ' AND C.CODCFO = B.CODCFO                                    '+
                           ' WHERE A.CODCOLIGADA IN ('+ Empresa +')                     '+
                           ' AND A.CODCCUSTO =:CODCCUSTO                                '+
                           ' AND B.CODCFO =:CODCFO                                      '+
                           ' AND ROWNUM <='+ IntToStr(registros)                         +
                           ' ORDER BY B.DATABAIXA DESC'                                  ;
  sqlHistCC.ParamByName('CODCCUSTO').AsString := codccusto;
  sqlHistCC.ParamByName('CODCFO').AsString := codcfo;
  cdsHistCC.Open;
end;

procedure TdmAprovacao.AtualizaHistItem(idprd, registros, idmov, coligada: integer; Emp, Mov: String; DataEmissao : TDateTime; SQLcodccusto : String = '');
var
  Empresa, Movimentos : String;
begin
  Empresa := StringReplace(Emp, ';', ',', [rfReplaceAll, rfIgnoreCase]);

  cdsHistItem.Close;
  sqlHistItem.CommandText :=  '    SELECT X.*, to_char(X.VALOR, ''FM999G999G999D90'') VALORSTRING,                           '+
                              '              CASE WHEN X.PERCENTUAL < 0 THEN                                                 '+
                              '                   to_char(X.PERCENTUAL * 100, ''FM999G999G999D90'')                          '+
                              '              ELSE                                                                            '+
                              '                   to_char(X.PERCENTUAL, ''FM999G999G999D90'')                                '+
                              '              END PERCENTUALSTRING                                                            '+
                              '  FROM(                                                                                       '+
                              '  SELECT                                                                                      '+
                              '        T.CODCFO, FC.NOMEFANTASIA, T.DATAEMISSAO,                                             '+
                              '        PD.CODIGOPRD, PD.DESCRICAO, TT.QUANTIDADEORIGINAL QUANTIDADE,                         '+
                              '        to_char(TT.PRECOUNITARIO, ''FM999G999G999D90'') PRECOUNITARIO, TT.CODUND, T.CODTMV,   '+
                              '        TT.CODCOLIGADA, 1 SELECIONADA,                                                        '+
                              '        TT.IDMOV, TT.NSEQITMMOV, A.CODCCUSTO, G.NOME,                                         '+
                              '        to_char(TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL,''FM999G999G999D90'') PRECOTOTAL,    '+
                              '        CASE WHEN NVL(A.VALOR, 0) = 0 THEN                                                    '+
                              '          (TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) * A.PERCENTUAL/100                       '+
                              '        ELSE                                                                                  '+
                              '           A.VALOR                                                                            '+
                              '        END VALOR,                                                                            '+
                              '          CASE WHEN NVL(A.PERCENTUAL,0) = 0 THEN                                              '+
                              '               CASE WHEN (TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) / A.VALOR  = 1 THEN       '+
                              '                   100                                                                        '+
                              '                 ELSE                                                                         '+
                              '                    (((TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) / A.VALOR )*100)-100         '+
                              '                 END                                                                          '+
                              '          ELSE                                                                                '+
                              '            A.PERCENTUAL                                                                      '+
                              '          END PERCENTUAL                                                                      '+
                              '  FROM TITMMOVRATCCU A                                                                        '+
                              '  INNER JOIN TITMMOV TT ON A.CODCOLIGADA = TT.CODCOLIGADA AND                                 '+
                              '                           A.IDMOV = TT.IDMOV AND                                             '+
                              '                           A.NSEQITMMOV = TT.NSEQITMMOV                                       '+
                              '  INNER JOIN TMOV T ON T.CODCOLIGADA = TT.CODCOLIGADA AND                                     '+
                              '                       T.IDMOV = TT.IDMOV                                                     '+
                              '  INNER JOIN FCFO FC ON FC.CODCOLIGADA = T.CODCOLCFO AND                                      '+
                              '                        FC.CODCFO = T.CODCFO                                                  '+
                              '  INNER JOIN TPRODUTO PD ON PD.CODCOLPRD = TT.CODCOLIGADA AND                                 '+
                              '                            PD.IDPRD = TT.IDPRD                                               '+
                              '  INNER JOIN GCCUSTO G ON G.CODCOLIGADA = A.CODCOLIGADA AND                                   '+
                              '                          G.CODCCUSTO = A.CODCCUSTO                                           '+
                              '  WHERE TT.CODCOLIGADA =:CODCOLIGADA AND                                                      '+
                              '        TT.IDPRD =:IDPRD AND                                                                  '+
                              '        TT.IDMOV =:IDMOV                                                                      '+
                              '  ) X                                                                                         '+
                              '                                                                                              '+
                              '  UNION ALL                                                                                   '+
                              '                                                                                              '+
                              '  SELECT X.*, to_char(X.VALOR, ''FM999G999G999D90'') VALORSTRING,                             '+
                              '              to_char(X.PERCENTUAL, ''FM999G999G999D90'') PERCENTUALSTRING                    '+
                              '  FROM(                                                                                       '+
                              '    SELECT                                                                                    '+
                              '          T.CODCFO, FC.NOMEFANTASIA, T.DATAEMISSAO,                                           '+
                              '          PD.CODIGOPRD, PD.DESCRICAO, TT.QUANTIDADEORIGINAL QUANTIDADE,                       '+
                              '          to_char(TT.PRECOUNITARIO, ''FM999G999G999D90'') PRECOUNITARIO, TT.CODUND, T.CODTMV, '+
                              '          TT.CODCOLIGADA, 0 SELECIONADA,                                                      '+
                              '          TT.IDMOV, TT.NSEQITMMOV, A.CODCCUSTO, G.NOME,                                       '+
                              '          to_char(TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL,''FM999G999G999D90'') PRECOTOTAL,  '+
                              '          CASE WHEN NVL(A.VALOR, 0) = 0 THEN                                                  '+
                              '            (TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) * A.PERCENTUAL/100                     '+
                              '          ELSE                                                                                '+
                              '             A.VALOR                                                                          '+
                              '          END VALOR,                                                                          '+
                              '          CASE WHEN NVL(A.PERCENTUAL,0) = 0 THEN                                              '+
                              '               CASE WHEN (TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) / A.VALOR  = 1 THEN       '+
                              '                   100                                                                        '+
                              '                 ELSE                                                                         '+
                              '                    (((TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) / A.VALOR )*100)-100         '+
                              '                 END                                                                          '+
                              '          ELSE                                                                                '+
                              '            A.PERCENTUAL                                                                      '+
                              '          END PERCENTUAL                                                                      '+
                              '    FROM TITMMOVRATCCU A                                                                      '+
                              '    INNER JOIN TITMMOV TT ON A.CODCOLIGADA = TT.CODCOLIGADA AND                               '+
                              '                             A.IDMOV = TT.IDMOV AND                                           '+
                              '                             A.NSEQITMMOV = TT.NSEQITMMOV                                     '+
                              '    INNER JOIN TMOV T ON T.CODCOLIGADA = TT.CODCOLIGADA AND                                   '+
                              '                         T.IDMOV = TT.IDMOV                                                   '+
                              '    INNER JOIN FCFO FC ON FC.CODCOLIGADA = T.CODCOLCFO AND                                    '+
                              '                          FC.CODCFO = T.CODCFO                                                '+
                              '    INNER JOIN TPRODUTO PD ON PD.CODCOLPRD = TT.CODCOLIGADA AND                               '+
                              '                              PD.IDPRD = TT.IDPRD                                             '+
                              '    INNER JOIN GCCUSTO G ON G.CODCOLIGADA = A.CODCOLIGADA AND                                 '+
                              '                            G.CODCCUSTO = A.CODCCUSTO                                         '+
                              '    WHERE TT.CODCOLIGADA IN ('+ Empresa +') AND                                               '+
                              '          T.CODTMV IN ('+ Mov +') AND T.STATUS <> ''C'' AND                                   '+
                              '          TT.IDPRD =:IDPRD AND                                                                '+
                              '          TT.IDMOV <> :IDMOV AND                                                              '+
                              '          T.DATAEMISSAO <= :DATAEMISSAO                                                       '+
                              SQLcodccusto +
                              '    ORDER BY 3 DESC, 12                                                                       '+
                              '  ) X                                                                                         ';

  sqlHistItem.ParamByName('IDPRD').AsInteger := idprd;
  sqlHistItem.ParamByName('IDMOV').AsInteger := idmov;
  sqlHistItem.ParamByName('CODCOLIGADA').AsInteger := coligada;
  sqlHistItem.ParamByName('DATAEMISSAO').AsDateTime := DataEmissao;
  cdsHistItem.PacketRecords := registros;
  cdsHistItem.Open;
end;

procedure TdmAprovacao.AtualizaLanc(DataIni, DataFim: TDateTime; Emp,
  TipoDoc: String);
var
  Empresa, sql, filtro : String;
begin
  Empresa := StringReplace(Emp, ';', ',', [rfReplaceAll, rfIgnoreCase]);

  sql := ' SELECT FL.CODCOLIGADA , FL.CODTDO , FL.CODFILIAL ,                                   '+
         '    FL.IDLAN , FL.NUMERODOCUMENTO , to_char(FL.VALORORIGINAL, ''FM999G999G999D90'') VALORORIGINAL, '+
         '    FL.DATAEMISSAO , FL.DATAVENCIMENTO , FL.HISTORICO ,                               '+
         '    FL.CODTB1FLX , PF.DESCRICAO , FC.CODCFO , FC.NOME,                                '+
         '    FL.CHAPA, ( SELECT P.NOME FROM PPESSOA P                                          '+
         '                WHERE P.CODIGO = FL.CHAPA) FUNCIONARIO,                               '+
         '    CASE WHEN FLPL.REPROVADO IS NOT NULL THEN 2                                       '+
         '     ELSE                                                                             '+
         '       CASE WHEN (FL.NUMBLOQUEIOS = 0 AND FL.LIBAUTORIZADA = 1) THEN 1 ELSE 0 END     '+
         '     END STATUS ,                                                                     '+
         ' to_char((FL.VALORORIGINAL + FL.VALORMULTA + FL.VALORJUROS) - FL.VALORDESCONTO, ''FM999G999G999D90'') VALORLIQUIDO,  '+
         ' to_char(FL.VALORDESCONTO, ''FM999G999G999D90'') VALORDESCONTO, FL.RECCREATEDBY                                                    '+
         '  FROM FLAN FL                                                                        '+
         ' LEFT OUTER JOIN FLANCOMPL FLPL ON FL.CODCOLIGADA = FLPL.CODCOLIGADA                  '+
         ' AND FL.IDLAN = FLPL.IDLAN                                                            '+
         ' , FTB1 PF , FCFO FC                                                                  '+
         '  WHERE FL.CODTB1FLX = PF.CODTB1FLX AND  FL.CODCOLIGADA = PF.CODCOLIGADA AND          '+
         '        FL.CODCFO = FC.CODCFO AND FL.CODCOLCFO = FC.CODCOLIGADA AND                   '+
         '        FL.CODCOLIGADA IN ('+ Empresa +') AND                                         '+
         '        FL.CODTDO IN ('+ TipoDoc +') AND                                              '+
         '        FL.DATAVENCIMENTO >=:DATAINI AND                                              '+
         '        FL.DATAVENCIMENTO <=:DATAFIM AND                                              '+
         '        FL.PAGREC = 2 AND                                                             '+
         '        FL.STATUSLAN = 0 AND                                                          '+
         '        FL.CODAPLICACAO IN (''F'', ''P'')                                             ';


  //opções de filtro
  case frmVisaoAprovacao.cxFiltro.ItemIndex of
    0: filtro := '2';
    1: filtro := '0';
    2: filtro := '1';
    3: filtro := '0, 1, 2';
  end;

  cdsLanc.Close;
  sqlLanc.CommandText := 'SELECT X.* FROM ('+ sql +') X WHERE X.STATUS IN('+ filtro+')';
  sqlLanc.ParamByName('DATAINI').AsDateTime := DataIni;
  sqlLanc.ParamByName('DATAFIM').AsDateTime := DataFim;
  cdsLanc.Open;

  cdsCClanc.Close;
  sqlCClanc.ParamByName( 'IDLAN' ).AsInteger       := cdsLancIDLAN.AsInteger;
  sqlCClanc.ParamByName( 'CODCOLIGADA' ).AsInteger := cdsLancCODCOLIGADA.AsInteger;
  cdsCClanc.Open;

end;

procedure TdmAprovacao.AtualizaMov(DataIni, DataFim: TDateTime; Mov,
  Emp: String);
var
  Empresa, sql, filtro : String;
begin
  Empresa := StringReplace(Emp, ';', ',', [rfReplaceAll, rfIgnoreCase]);

  sql := ' SELECT TM.CODTMV , TTMV.NOME , TM.NUMEROMOV ,                            '+
         ' TM.DATAEMISSAO , to_char(TM.VALORBRUTO, ''FM999G999G999D90'') VALORBRUTO , TM.IDMOV, '+
         ' to_char(TM.VALORLIQUIDO, ''FM999G999G999D90'') VALORLIQUIDO , TM.CODCFO , FC.NOME CLIENTE, '+
         ' TM.CODCPG , PG.NOME CONDPAGTO, TM.CODCOLIGADA,                           '+
         '       CASE WHEN TMPL.REPROVADO IS NOT NULL THEN 2                        '+
         '         ELSE                                                             '+
         '            CASE WHEN ( SELECT NVL(X.IDMOV, 0)                            '+
         '                        FROM TMOVAPROVA X                                 '+
         '                        WHERE X.CODCOLIGADA = TM.CODCOLIGADA AND          '+
         '                              X.IDMOV = TM.IDMOV) > 0 THEN 1 ELSE 0 END   '+
         '       END STATUS, TM.CODFILIAL, TM.RECCREATEDBY                          '+
         ' FROM TMOV TM , FCFO FC , TCPG PG , TTMV, TMOVCOMPL TMPL                  '+
         ' WHERE TM.CODCFO = FC.CODCFO AND TM.CODCOLCFO = FC.CODCOLIGADA AND        '+
         '       TM.CODCPG = PG.CODCPG AND TM.CODCOLIGADA = PG.CODCOLIGADA AND      '+
         '       TM.CODTMV = TTMV.CODTMV AND TM.CODCOLIGADA = TTMV.CODCOLIGADA AND  '+
         '       TM.CODCOLIGADA = TMPL.CODCOLIGADA AND TM.IDMOV = TMPL.IDMOV AND    '+
         '       TM.CODTMV IN ('+ Mov +') AND                     '+
         '       TM.CODCOLIGADA IN ('+ Empresa +') AND                              '+
         '       TM.DATAEMISSAO >= :DATAINI AND                                     '+
         '       TM.DATAEMISSAO <=:DATAFIM AND                                      '+
         '       TM.STATUS <> ''C''                                                 '+
         ' ORDER BY TM.DATAEMISSAO  DESC                                            ';


  //opções de filtro
  case frmVisaoAprovacao.cxFiltro.ItemIndex of
    0: filtro := '2';
    1: filtro := '0';
    2: filtro := '1';
    3: filtro := '0, 1, 2';
  end;

  cdsMov.Close;
  sqlMov.CommandText := 'SELECT X.* FROM ('+ sql +') X WHERE X.STATUS IN('+ filtro+')';
  sqlMov.ParamByName('DATAINI').AsDateTime := DataIni;
  sqlMov.ParamByName('DATAFIM').AsDateTime := DataFim;
  cdsMov.Open;

  cdsItens.Close;
  sqlItens.ParamByName( 'IDMOV' ).AsInteger       := cdsMovIDMOV.AsInteger;
  sqlItens.ParamByName( 'CODCOLIGADA' ).AsInteger := cdsMovCODCOLIGADA.AsInteger;
  cdsItens.Open;

  cdsCentroCusto.Close;
  sqlCentroCusto.ParamByName( 'IDMOV' ).AsInteger       := cdsMovIDMOV.AsInteger;
  sqlCentroCusto.ParamByName( 'CODCOLIGADA' ).AsInteger := cdsMovCODCOLIGADA.AsInteger;
  cdsCentroCusto.Open;
end;

procedure TdmAprovacao.cdsHistItemAfterScroll(DataSet: TDataSet);
begin
  cdsCentroCustoItem.Close;
  sqlCentroCustoItem.ParamByName( 'IDMOV' ).AsInteger       := cdsHistItemIDMOV.AsInteger;
  sqlCentroCustoItem.ParamByName( 'CODCOLIGADA' ).AsInteger := cdsHistItemCODCOLIGADA.AsInteger;
  sqlCentroCustoItem.ParamByName( 'NSEQITMMOV' ).AsInteger  := cdsHistItemNSEQITMMOV.AsInteger;
  cdsCentroCustoItem.Open;
end;

function TdmAprovacao.TipoDocAtualizar: String;
var
  Valor : String;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT regexp_substr(info, separador, 1, LEVEL) info     '+
                           ' FROM ( SELECT MOVLIBERADOS info, ''[^;]+'' separador     '+
                           '        FROM CRMPARAMETROS                                '+
                           '        WHERE CODCOLIGADA =' + IntToStr(fGetColigada)+ ') '+
                           ' CONNECT BY regexp_substr(info, separador, 1, LEVEL) IS NOT NULL ';
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      sqlAux1.First;
      while not sqlAux1.Eof do
      begin
        if valor = '' then
          valor := QuotedStr(sqlAux1.FieldByName('INFO').AsString)
        else
          valor := valor + ',' + QuotedStr(sqlAux1.FieldByName('INFO').AsString);

        sqlAux1.Next;
      end;
    end;
  end;

  if valor <> '' then
    result := valor
  else
    result := '';
end;

end.
