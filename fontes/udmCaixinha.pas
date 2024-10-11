unit udmCaixinha;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider, fmx.Dialogs;

type
  TdmCaixinha = class(TDataModule)
    sqlCaixinha: TSQLDataSet;
    dspCaixinha: TDataSetProvider;
    cdsCaixinha: TClientDataSet;
    dtsCaixinha: TDataSource;
    sqlCaixinhaItens: TSQLDataSet;
    dspCaixinhaItens: TDataSetProvider;
    cdsCaixinhaItens: TClientDataSet;
    dtsCaixinhaItens: TDataSource;
    sqlCaixinhaCODCOLIGADA: TFMTBCDField;
    sqlCaixinhaIDCRMCAIXA: TFMTBCDField;
    sqlCaixinhaCODFILIAL: TFMTBCDField;
    sqlCaixinhaCODVEN: TWideStringField;
    sqlCaixinhaCODCXA: TWideStringField;
    sqlCaixinhaMOTIVO: TWideStringField;
    sqlCaixinhaOBSERVACAO: TBlobField;
    sqlCaixinhaDATAEMISSAO: TSQLTimeStampField;
    sqlCaixinhaSTATUS: TWideStringField;
    sqlCaixinhaUSUARIOCRIACAO: TWideStringField;
    sqlCaixinhaDATACRIACAO: TSQLTimeStampField;
    sqlCaixinhaUSUARIOALTERACAO: TWideStringField;
    sqlCaixinhaDATAALTERACAO: TSQLTimeStampField;
    sqlCaixinhaNOMEFILIAL: TWideStringField;
    sqlCaixinhaNOMEVENDEDOR: TWideStringField;
    sqlCaixinhaNOMECODCXA: TWideStringField;
    cdsCaixinhaCODCOLIGADA: TFMTBCDField;
    cdsCaixinhaIDCRMCAIXA: TFMTBCDField;
    cdsCaixinhaCODFILIAL: TFMTBCDField;
    cdsCaixinhaCODVEN: TWideStringField;
    cdsCaixinhaCODCXA: TWideStringField;
    cdsCaixinhaMOTIVO: TWideStringField;
    cdsCaixinhaOBSERVACAO: TBlobField;
    cdsCaixinhaDATAEMISSAO: TSQLTimeStampField;
    cdsCaixinhaSTATUS: TWideStringField;
    cdsCaixinhaUSUARIOCRIACAO: TWideStringField;
    cdsCaixinhaDATACRIACAO: TSQLTimeStampField;
    cdsCaixinhaUSUARIOALTERACAO: TWideStringField;
    cdsCaixinhaDATAALTERACAO: TSQLTimeStampField;
    cdsCaixinhaNOMEFILIAL: TWideStringField;
    cdsCaixinhaNOMEVENDEDOR: TWideStringField;
    cdsCaixinhaNOMECODCXA: TWideStringField;
    sqlCaixinhaNOMECOLIGADA: TWideStringField;
    cdsCaixinhaNOMECOLIGADA: TWideStringField;
    sqlCaixinhaSALDOINSTANTANEO: TFMTBCDField;
    cdsCaixinhaSALDOINSTANTANEO: TFMTBCDField;
    sqlCaixinhaItensCODCOLIGADA: TFMTBCDField;
    sqlCaixinhaItensIDCRMCAIXA: TFMTBCDField;
    sqlCaixinhaItensIDCRMITEM: TFMTBCDField;
    sqlCaixinhaItensIDPRD: TFMTBCDField;
    sqlCaixinhaItensHISTORICOITEM: TWideStringField;
    sqlCaixinhaItensDATAITEM: TSQLTimeStampField;
    sqlCaixinhaItensCODCCUSTO: TWideStringField;
    sqlCaixinhaItensPRECOUNITARIO: TFMTBCDField;
    sqlCaixinhaItensCODIGOPRD: TWideStringField;
    sqlCaixinhaItensNOMEFANTASIA: TWideStringField;
    sqlCaixinhaItensCENTROCUSTO: TWideStringField;
    cdsCaixinhaItensCODCOLIGADA: TFMTBCDField;
    cdsCaixinhaItensIDCRMCAIXA: TFMTBCDField;
    cdsCaixinhaItensIDCRMITEM: TFMTBCDField;
    cdsCaixinhaItensIDPRD: TFMTBCDField;
    cdsCaixinhaItensHISTORICOITEM: TWideStringField;
    cdsCaixinhaItensDATAITEM: TSQLTimeStampField;
    cdsCaixinhaItensCODCCUSTO: TWideStringField;
    cdsCaixinhaItensPRECOUNITARIO: TFMTBCDField;
    cdsCaixinhaItensCODIGOPRD: TWideStringField;
    cdsCaixinhaItensNOMEFANTASIA: TWideStringField;
    cdsCaixinhaItensCENTROCUSTO: TWideStringField;
    sqlTotal: TSQLQuery;
    sqlTotalVALORLIQUIDO: TFMTBCDField;
    dtsTotal: TDataSource;
    sqlCaixinhaSTATUSDESC: TWideStringField;
    cdsCaixinhaSTATUSDESC: TWideStringField;
    procedure cdsCaixinhaAfterInsert(DataSet: TDataSet);
    procedure cdsCaixinhaReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsCaixinhaItensNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    function GeraSeq: Integer;
  public
    { Public declarations }
    procedure pTotal;
  end;

var
  dmCaixinha: TdmCaixinha;

implementation

uses udmPrincipal, untFuncoes;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmCaixinha.cdsCaixinhaAfterInsert(DataSet: TDataSet);
begin
  cdsCaixinhaCODCOLIGADA.AsInteger := fGetColigada;
  cdsCaixinhaDATAEMISSAO.AsDateTime := date;
  cdsCaixinhaUSUARIOCRIACAO.AsString := fGetNomeUsuario;
  cdsCaixinhaDATACRIACAO.AsDateTime := date;
  cdsCaixinhaUSUARIOALTERACAO.AsString := fGetNomeUsuario;
  cdsCaixinhaDATAALTERACAO.AsDateTime := date;
  cdsCaixinhaSTATUS.AsString := 'A';
  cdsCaixinhaSTATUSDESC.AsString := 'Pendente';
  cdsCaixinhaIDCRMCAIXA.AsInteger := GeraCodigo('IDCRMCAIXA', fGetColigada);
end;

procedure TdmCaixinha.cdsCaixinhaItensNewRecord(DataSet: TDataSet);
begin
  cdsCaixinhaItensCODCOLIGADA.AsInteger := cdsCaixinhaCODCOLIGADA.AsInteger;
  cdsCaixinhaItensIDCRMCAIXA.AsInteger := cdsCaixinhaIDCRMCAIXA.AsInteger;
  cdsCaixinhaItensIDCRMITEM.AsInteger := GeraSeq;
  cdsCaixinhaItensDATAITEM.AsDateTime := date;
end;

procedure TdmCaixinha.cdsCaixinhaReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

function TdmCaixinha.GeraSeq: Integer;
var
  Max : Integer;
  NSEQ :Integer;
  qAux :TSQLQuery;
begin
  CriaQuery(qAux);
  QAux.SQL.Clear;
  QAux.SQL.Add( ' SELECT NVL(MAX(IDCRMITEM),0) + 1 ULTIMO FROM CRMCAIXAITEM ');
  QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada)                );
  QAux.SQL.Add( ' AND IDCRMCAIXA = ' + cdsCaixinhaIDCRMCAIXA.AsString           );
  QAux.Open;

  Result := QAux.FieldByName('ULTIMO').AsInteger;
  FreeAndNil(qAux);
end;


procedure TdmCaixinha.pTotal;
begin
  with dmCaixinha do
  begin
    sqlTotal.Close;
    sqlTotal.Params[0].AsInteger := cdsCaixinhaCODCOLIGADA.AsInteger;
    sqlTotal.Params[1].AsInteger := cdsCaixinhaIDCRMCAIXA.AsInteger;
    sqlTotal.Open;
  end;
end;

end.
