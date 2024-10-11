unit udmCombustivel;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmCombustivel = class(TDataModule)
    dspCombustivel: TDataSetProvider;
    cdsCombustivel: TClientDataSet;
    sqlCombustivel: TSQLDataSet;
    dtsCombustivel: TDataSource;
    sqlCombustivelCODCOLIGADA: TFMTBCDField;
    sqlCombustivelIDCRMCOMBUSTIVEL: TFMTBCDField;
    sqlCombustivelDESCRICAO: TWideStringField;
    sqlCombustivelCODUND: TWideStringField;
    sqlCombustivelDATACRIACAO: TSQLTimeStampField;
    sqlCombustivelUSUARIOCRIACAO: TWideStringField;
    sqlCombustivelDATAALTERACAO: TSQLTimeStampField;
    sqlCombustivelUSUARIOALTERACAO: TWideStringField;
    sqlCombustivelIDPRD: TFMTBCDField;
    sqlCombustivelDESCRICAOUNIDADE: TWideStringField;
    sqlCombustivelCODIGOPRD: TWideStringField;
    sqlCombustivelDESCRICAOPRODUTO: TWideStringField;
    cdsCombustivelCODCOLIGADA: TFMTBCDField;
    cdsCombustivelIDCRMCOMBUSTIVEL: TFMTBCDField;
    cdsCombustivelDESCRICAO: TWideStringField;
    cdsCombustivelCODUND: TWideStringField;
    cdsCombustivelDATACRIACAO: TSQLTimeStampField;
    cdsCombustivelUSUARIOCRIACAO: TWideStringField;
    cdsCombustivelDATAALTERACAO: TSQLTimeStampField;
    cdsCombustivelUSUARIOALTERACAO: TWideStringField;
    cdsCombustivelIDPRD: TFMTBCDField;
    cdsCombustivelDESCRICAOUNIDADE: TWideStringField;
    cdsCombustivelCODIGOPRD: TWideStringField;
    cdsCombustivelDESCRICAOPRODUTO: TWideStringField;
    procedure cdsCombustivelBeforePost(DataSet: TDataSet);
    procedure cdsCombustivelAfterInsert(DataSet: TDataSet);
    procedure dtsCombustivelStateChange(Sender: TObject);
    procedure cdsCombustivelAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure dtsCombustivelDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure buscaUnidade;
    procedure apagaIdProduto;
  end;

var
  dmCombustivel: TdmCombustivel;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadCombustivel;

{$R *.dfm}

procedure TdmCombustivel.apagaIdProduto;
var
  qry: TSQLQuery;
begin
  CriaQuery(qry);
  try
    qry.SQL.Add(' UPDATE CRMCOMBUSTIVEL SET IDPRD = NULL ');
    qry.SQL.Add(' WHERE IDCRMCOMBUSTIVEL = :IDCRMCOMBUSTIVEL ');
    qry.SQL.Add('   AND ((CODCOLIGADA = :CODCOLIGADA) OR (CODCOLIGADA = 0)) ');
    qry.ParamByName('IDCRMCOMBUSTIVEL').AsInteger := cdsCombustivelIDCRMCOMBUSTIVEL.AsInteger;
    qry.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    qry.ExecSQL(false);
    cdsCombustivel.Close;
    sqlCombustivel.Params[0].AsInteger := fGetColigada;
    cdsCombustivel.Open;
    cdsCombustivel.Edit;
  finally
    qry.Close;
    qry.Free;
  end;
end;

procedure TdmCombustivel.buscaUnidade;
var
  qry:TSQLQuery;
begin
  CriaQuery(qry);
  try
    qry.SQL.Add(' SELECT NVL(A.IDPRD,0) IDPRD,                      ');
    qry.SQL.Add('        NVL(B.CODUNDCONTROLE,'''') CODUNDCONTROLE, ');
    qry.SQL.Add('        NVL(C.DESCRICAO,'''') DESCRICAOUNIDADE     ');
    qry.SQL.Add(' FROM TPRODUTO A                                      ');
    qry.SQL.Add(' INNER JOIN TPRODUTODEF B ON B.IDPRD = A.IDPRD        ');
    qry.SQL.Add(' INNER JOIN TUND C ON C.CODUND = B.CODUNDCONTROLE     ');
    qry.SQL.Add(' WHERE A.CODCOLPRD = :CODCOLIGADA                     ');
    qry.SQL.Add('   AND A.CODIGOPRD = :CODIGOPRD                               ');
    qry.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    qry.ParamByName('CODIGOPRD').AsString := cdsCombustivelCODIGOPRD.AsString;
    qry.Open;
    if qry.FieldByName('CODUNDCONTROLE').AsString <> '' then
    begin
      if not (cdsCombustivel.State in [dsInsert, dsEdit]) then cdsCombustivel.Edit;
      if cdsCombustivelDESCRICAO.AsString = '' then cdsCombustivelDESCRICAO.AsString := cdsCombustivelDESCRICAOPRODUTO.AsString;
      if not cdsCombustivelCODUND.ReadOnly then
      begin
        cdsCombustivelCODUND.AsString := qry.FieldByName('CODUNDCONTROLE').AsString;
        cdsCombustivelDESCRICAOUNIDADE.AsString := qry.FieldByName('DESCRICAOUNIDADE').AsString;
      end;
    end;
  finally
    qry.Close;
    qry.Free;
  end;
end;

procedure TdmCombustivel.cdsCombustivelAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadCombustivel <> NIl then
    frmCadCombustivel.pRefresh;
end;

procedure TdmCombustivel.cdsCombustivelAfterInsert(DataSet: TDataSet);
begin
  cdsCombustivelCODCOLIGADA.Value := 0;
  cdsCombustivelDATACRIACAO.AsDateTime := Now;
  cdsCombustivelUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmCombustivel.cdsCombustivelBeforePost(DataSet: TDataSet);
begin
  if (cdsCombustivel.FieldByName('IDCRMCOMBUSTIVEL').IsNull) then
    cdsCombustivel.FieldByName('IDCRMCOMBUSTIVEL').AsInteger := GeraCodigo('IDCRMCOMBUSTIVEL');

  cdsCombustivelDATAALTERACAO.AsDateTime := Now;
  cdsCombustivelUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmCombustivel.dtsCombustivelDataChange(Sender: TObject;
  Field: TField);
begin
  if not (frmCadCombustivel = nil) then
  begin
    dtsCombustivel.OnDataChange := nil;
    try
      if cdsCombustivelCODIGOPRD.AsString <> '' then
      begin
        frmCadCombustivel.dbedt_codund.ReadOnly := true;
        frmCadCombustivel.dbedtcodund_DESCRICAOUNIDADE.ReadOnly := true;
      end
      else
      begin
        frmCadCombustivel.dbedt_codund.ReadOnly := false;
        frmCadCombustivel.dbedtcodund_DESCRICAOUNIDADE.ReadOnly := false;
      end;
    finally
      dtsCombustivel.OnDataChange :=  dtsCombustivelDataChange;
    end;
  end;
end;

procedure TdmCombustivel.dtsCombustivelStateChange(Sender: TObject);
begin
  if dtsCombustivel.State = dsEdit then
    if (frmCadCombustivel <> nil) then
      frmCadCombustivel.PageControl1.ActivePageIndex := 1;
end;

end.
