unit udmEixo;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmEixo = class(TDataModule)
    dspEixo: TDataSetProvider;
    cdsEixo: TClientDataSet;
    sqlEixo: TSQLDataSet;
    dtsEixo: TDataSource;
    sqlEixoCODCOLIGADA: TFMTBCDField;
    sqlEixoIDCRMEIXO: TFMTBCDField;
    sqlEixoDESCRICAO: TWideStringField;
    sqlEixoDATACRIACAO: TSQLTimeStampField;
    sqlEixoUSUARIOCRIACAO: TWideStringField;
    sqlEixoDATAALTERACAO: TSQLTimeStampField;
    sqlEixoUSUARIOALTERACAO: TWideStringField;
    cdsEixoCODCOLIGADA: TFMTBCDField;
    cdsEixoIDCRMEIXO: TFMTBCDField;
    cdsEixoDESCRICAO: TWideStringField;
    cdsEixoDATACRIACAO: TSQLTimeStampField;
    cdsEixoUSUARIOCRIACAO: TWideStringField;
    cdsEixoDATAALTERACAO: TSQLTimeStampField;
    cdsEixoUSUARIOALTERACAO: TWideStringField;
    sqlEixoPosicao: TSQLDataSet;
    dspEixoPosicao: TDataSetProvider;
    cdsEixoPosicao: TClientDataSet;
    dtsEixoPosicao: TDataSource;
    sqlEixoPosicaoIDCRMEIXOPOSICAO: TFMTBCDField;
    sqlEixoPosicaoCODCOLIGADA: TFMTBCDField;
    sqlEixoPosicaoIDCRMEIXO: TFMTBCDField;
    sqlEixoPosicaoPOSICAO: TFMTBCDField;
    sqlEixoPosicaoNOME: TWideStringField;
    cdsEixoPosicaoIDCRMEIXOPOSICAO: TFMTBCDField;
    cdsEixoPosicaoCODCOLIGADA: TFMTBCDField;
    cdsEixoPosicaoIDCRMEIXO: TFMTBCDField;
    cdsEixoPosicaoPOSICAO: TFMTBCDField;
    cdsEixoPosicaoNOME: TWideStringField;
    procedure cdsEixoBeforePost(DataSet: TDataSet);
    procedure cdsEixoAfterInsert(DataSet: TDataSet);
    procedure dtsEixoStateChange(Sender: TObject);
    procedure cdsEixoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsEixoAfterPost(DataSet: TDataSet);
    procedure dtsEixoDataChange(Sender: TObject; Field: TField);
    procedure cdsEixoPosicaoBeforePost(DataSet: TDataSet);
    procedure cdsEixoPosicaoAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmEixo: TdmEixo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadEixo;

{$R *.dfm}

procedure TdmEixo.cdsEixoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadEixo <> NIl then
    frmCadEixo.pRefresh;
end;

procedure TdmEixo.cdsEixoAfterInsert(DataSet: TDataSet);
begin
  cdsEixoCODCOLIGADA.Value := 0;
  cdsEixoDATACRIACAO.AsDateTime := Now;
  cdsEixoUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmEixo.cdsEixoAfterPost(DataSet: TDataSet);
begin
  frmCadEixo.SalvaLayout;
end;

procedure TdmEixo.cdsEixoBeforePost(DataSet: TDataSet);
begin
  if (cdsEixo.FieldByName('IDCRMEIXO').IsNull) then
    cdsEixo.FieldByName('IDCRMEIXO').AsInteger := GeraCodigo('IDCRMEIXO');

  cdsEixoDATAALTERACAO.AsDateTime := Now;
  cdsEixoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmEixo.cdsEixoPosicaoAfterInsert(DataSet: TDataSet);
begin
  cdsEixoPosicaoCODCOLIGADA.AsInteger := cdsEixoCODCOLIGADA.AsInteger;
  cdsEixoPosicaoIDCRMEIXO.AsInteger := cdsEixoIDCRMEIXO.AsInteger;
end;

procedure TdmEixo.cdsEixoPosicaoBeforePost(DataSet: TDataSet);
begin
  if (cdsEixoPosicao.FieldByName('IDCRMEIXOPOSICAO').IsNull) then
    cdsEixoPosicao.FieldByName('IDCRMEIXOPOSICAO').AsInteger := GeraCodigo('IDCRMEIXOPOSICAO');
end;

procedure TdmEixo.dtsEixoDataChange(Sender: TObject; Field: TField);
begin
  cdsEixoPosicao.Close;
  sqlEixoPosicao.Params[0].AsInteger := cdsEixoCODCOLIGADA.AsInteger;
  sqlEixoPosicao.Params[1].AsInteger := cdsEixoIDCRMEIXO.AsInteger;
  cdsEixoPosicao.Open;
end;

procedure TdmEixo.dtsEixoStateChange(Sender: TObject);
begin
  if dtsEixo.State = dsEdit then
    if (frmCadEixo <> nil) then
      frmCadEixo.PageControl1.ActivePageIndex := 1;
end;

end.
