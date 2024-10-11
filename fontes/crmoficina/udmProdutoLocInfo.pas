unit udmProdutoLocInfo;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.Provider, Datasnap.DBClient, Dialogs;

type
  TdmProdutoLocInfo = class(TDataModule)
    sqlPrdLocInfo: TSQLDataSet;
    dspPrdLocInfo: TDataSetProvider;
    cdsPrdLocInfo: TClientDataSet;
    dtsPrdLocInfo: TDataSource;
    sqlPrdLocInfoIDPRD: TFMTBCDField;
    sqlPrdLocInfoIDPRDLOCINFO: TFMTBCDField;
    sqlPrdLocInfoNOMEFANTASIA: TWideStringField;
    sqlPrdLocInfoCODLOC: TWideStringField;
    sqlPrdLocInfoNOME: TWideStringField;
    sqlPrdLocInfoCODFILIAL: TFMTBCDField;
    sqlPrdLocInfoNOMEFILIAL: TWideStringField;
    sqlPrdLocInfoSALDOFISICO2: TFMTBCDField;
    sqlPrdLocInfoSALDFISMIN: TFMTBCDField;
    sqlPrdLocInfoSALDOFISMAX: TFMTBCDField;
    sqlPrdLocInfoPONTOREPOSICAO: TFMTBCDField;
    cdsPrdLocInfoIDPRD: TFMTBCDField;
    cdsPrdLocInfoIDPRDLOCINFO: TFMTBCDField;
    cdsPrdLocInfoNOMEFANTASIA: TWideStringField;
    cdsPrdLocInfoCODLOC: TWideStringField;
    cdsPrdLocInfoNOME: TWideStringField;
    cdsPrdLocInfoCODFILIAL: TFMTBCDField;
    cdsPrdLocInfoNOMEFILIAL: TWideStringField;
    cdsPrdLocInfoSALDOFISICO2: TFMTBCDField;
    cdsPrdLocInfoSALDFISMIN: TFMTBCDField;
    cdsPrdLocInfoSALDOFISMAX: TFMTBCDField;
    cdsPrdLocInfoPONTOREPOSICAO: TFMTBCDField;
    procedure dspPrdLocInfoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsPrdLocInfoReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure substituiSQL_OS(CodColigada,CodFilial,IdOS:integer);
  end;

var
  dmProdutoLocInfo: TdmProdutoLocInfo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal;

{$R *.dfm}

procedure TdmProdutoLocInfo.substituiSQL_OS(CodColigada,CodFilial,IdOS:integer);
begin


  sqlPrdLocInfo.CommandText := ' SELECT     TPRDLOCINFO.IDPRD, ' +
                               '            TPRDLOCINFO.IDPRDLOCINFO, ' +
                               '            TPRODUTO.NOMEFANTASIA, ' +
                               '            TPRDLOCINFO.CODLOC, ' +
                               '            TLOC.NOME, ' +
                               '            TPRDLOCINFO.CODFILIAL, ' +
                               '            GFILIAL.NOME NOMEFILIAL, ' +
                               '            NVL(TPRDLOC.SALDOFISICO2,0) SALDOFISICO2, ' +
                               '            NVL(TPRDLOCINFO.SALDFISMIN,0) SALDFISMIN, ' +
                               '            NVL(TPRDLOCINFO.SALDOFISMAX,0) SALDOFISMAX, ' +
                               '            NVL(TPRDLOCINFO.PONTOREPOSICAO,0) PONTOREPOSICAO ' +
                               ' FROM TPRDLOCINFO ' +
                               ' INNER JOIN TLOC ON TLOC.CODCOLIGADA = TPRDLOCINFO.CODCOLIGADA ' +
                               ' AND TLOC.CODFILIAL = TPRDLOCINFO.CODFILIAL AND TLOC.CODLOC = TPRDLOCINFO.CODLOC ' +
                               ' INNER JOIN TPRODUTO ON TPRODUTO.IDPRD = TPRDLOCINFO.IDPRD ' +
                               ' LEFT  OUTER JOIN TPRDLOC ON TPRDLOC.IDPRD = TPRODUTO.IDPRD AND TPRDLOC.CODLOC = TLOC.CODLOC AND TPRDLOC.CODFILIAL = TLOC.CODFILIAL ' +
                               '                         AND TPRDLOC.CODCOLIGADA = TLOC.CODCOLIGADA ' +
                               ' LEFT OUTER JOIN GFILIAL on GFILIAL.CODCOLIGADA = TPRDLOCINFO.CODCOLIGADA and GFILIAL.CODFILIAL = TPRDLOCINFO.CODFILIAL ' +
                               ' WHERE TPRDLOCINFO.CODCOLIGADA =  '+IntToStr(CodColigada) + ' AND TPRDLOCINFO.CODFILIAL = ' + IntToStr(CodFilial) + '' +
                               '    AND ( ' +
                               '         NVL(TPRDLOC.SALDOFISICO2,0) <= TPRDLOCINFO.SALDFISMIN OR ' +
                               '         NVL(TPRDLOC.SALDOFISICO2,0) <= TPRDLOCINFO.PONTOREPOSICAO ' +
                               '       ) ' +

                               ' AND (TPRDLOCINFO.IDPRD IN (SELECT A.IDPRD ' +
                               '                            FROM CRMORDEMSERVICOPRODUTO A, TPRD B, TUND C, CRMORDEMSERVICO D, TLOC E ' +
                               '                            WHERE A.CODCOLIGADA = ' +IntToStr(CodColigada) + '' +
                               '                              AND A.IDCRMORDEMSERVICO = ' + IntToStr(IdOS) + '' +
                               '                              AND ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) ' +
                               '                              AND A.IDPRD = B.IDPRD ' +
                               '                              AND A.CODUND = C.CODUND ' +
                               '                              AND A.CODCOLIGADA = D.CODCOLIGADA ' +
                               '                              AND A.IDCRMORDEMSERVICO = D.IDCRMORDEMSERVICO ' +
                               '                              AND A.CODCOLIGADA = E.CODCOLIGADA ' +
                               '                              AND A.CODLOC = E.CODLOC ' +
                               '                              AND D.CODFILIAL = E.CODFILIAL)) ';
end;

procedure TdmProdutoLocInfo.cdsPrdLocInfoReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmProdutoLocInfo.dspPrdLocInfoGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'TPRDLOCINFO';
end;

end.
