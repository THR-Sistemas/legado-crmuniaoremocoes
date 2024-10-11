unit udmMarcaPneu;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmMarcaPneu = class(TDataModule)
    dspMarcaPneu: TDataSetProvider;
    cdsMarcaPneu: TClientDataSet;
    sqlMarcaPneu: TSQLDataSet;
    dtsMarcaPneu: TDataSource;
    sqlMarcaPneuCODCOLIGADA: TFMTBCDField;
    sqlMarcaPneuIDCRMMARCAPNEU: TFMTBCDField;
    sqlMarcaPneuDESCRICAO: TWideStringField;
    sqlMarcaPneuDATACRIACAO: TSQLTimeStampField;
    sqlMarcaPneuUSUARIOCRIACAO: TWideStringField;
    sqlMarcaPneuDATAALTERACAO: TSQLTimeStampField;
    sqlMarcaPneuUSUARIOALTERACAO: TWideStringField;
    cdsMarcaPneuCODCOLIGADA: TFMTBCDField;
    cdsMarcaPneuIDCRMMARCAPNEU: TFMTBCDField;
    cdsMarcaPneuDESCRICAO: TWideStringField;
    cdsMarcaPneuDATACRIACAO: TSQLTimeStampField;
    cdsMarcaPneuUSUARIOCRIACAO: TWideStringField;
    cdsMarcaPneuDATAALTERACAO: TSQLTimeStampField;
    cdsMarcaPneuUSUARIOALTERACAO: TWideStringField;
    sqlModeloPneu: TSQLDataSet;
    sqlModeloPneuCODCOLIGADA: TFMTBCDField;
    sqlModeloPneuIDCRMMARCAPNEU: TFMTBCDField;
    sqlModeloPneuIDCRMMODELOPNEU: TFMTBCDField;
    sqlModeloPneuDESCRICAO: TWideStringField;
    sqlModeloPneuDATACRIACAO: TSQLTimeStampField;
    sqlModeloPneuUSUARIOCRIACAO: TWideStringField;
    sqlModeloPneuDATAALTERACAO: TSQLTimeStampField;
    sqlModeloPneuUSUARIOALTERACAO: TWideStringField;
    dspModeloPneu: TDataSetProvider;
    cdsModeloPneu: TClientDataSet;
    cdsModeloPneuCODCOLIGADA: TFMTBCDField;
    cdsModeloPneuIDCRMMARCAPNEU: TFMTBCDField;
    cdsModeloPneuIDCRMMODELOPNEU: TFMTBCDField;
    cdsModeloPneuDESCRICAO: TWideStringField;
    cdsModeloPneuDATACRIACAO: TSQLTimeStampField;
    cdsModeloPneuUSUARIOCRIACAO: TWideStringField;
    cdsModeloPneuDATAALTERACAO: TSQLTimeStampField;
    cdsModeloPneuUSUARIOALTERACAO: TWideStringField;
    dtsModeloPneu: TDataSource;
    procedure cdsMarcaPneuBeforePost(DataSet: TDataSet);
    procedure cdsMarcaPneuAfterInsert(DataSet: TDataSet);
    procedure dtsMarcaPneuStateChange(Sender: TObject);
    procedure cdsMarcaPneuAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsModeloPneuAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsModeloPneuAfterInsert(DataSet: TDataSet);
    procedure cdsModeloPneuBeforePost(DataSet: TDataSet);
    procedure dtsMarcaPneuDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMarcaPneu: TdmMarcaPneu;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadMarcaPneu;

{$R *.dfm}

procedure TdmMarcaPneu.cdsMarcaPneuAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadMarcaPneu <> NIl then
    frmCadMarcaPneu.pRefresh;
end;

procedure TdmMarcaPneu.cdsMarcaPneuAfterInsert(DataSet: TDataSet);
begin
  cdsMarcaPneuCODCOLIGADA.Value := 0;
  cdsMarcaPneuDATACRIACAO.AsDateTime := Now;
  cdsMarcaPneuUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmMarcaPneu.cdsMarcaPneuBeforePost(DataSet: TDataSet);
begin
  if (cdsMarcaPneu.FieldByName('IDCRMMARCAPNEU').IsNull) then
    cdsMarcaPneu.FieldByName('IDCRMMARCAPNEU').AsInteger := GeraCodigo('IDCRMMARCAPNEU');

  cdsMarcaPneuDATAALTERACAO.AsDateTime := Now;
  cdsMarcaPneuUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmMarcaPneu.cdsModeloPneuAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadMarcaPneu <> NIl then
    frmCadMarcaPneu.pRefresh;
end;

procedure TdmMarcaPneu.cdsModeloPneuAfterInsert(DataSet: TDataSet);
begin
  cdsModeloPneuCODCOLIGADA.AsInteger := cdsMarcaPneuCODCOLIGADA.AsInteger;
  cdsModeloPneuIDCRMMARCAPNEU.AsInteger := cdsMarcaPneuIDCRMMARCAPNEU.AsInteger;
  cdsModeloPneuDATACRIACAO.AsDateTime := now;
  cdsModeloPneuUSUARIOCRIACAO.AsString := fGetNomeUsuario;
end;

procedure TdmMarcaPneu.cdsModeloPneuBeforePost(DataSet: TDataSet);
begin
  if (cdsModeloPneu.FieldByName('IDCRMMODELOPNEU').IsNull) then
    cdsModeloPneu.FieldByName('IDCRMMODELOPNEU').AsInteger := GeraCodigo('IDCRMMODELOPNEU');

  cdsModeloPneuDATAALTERACAO.AsDateTime := Now;
  cdsModeloPneuUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmMarcaPneu.dtsMarcaPneuDataChange(Sender: TObject; Field: TField);
begin
  cdsModeloPneu.Close;
  sqlModeloPneu.Params[0].AsInteger := cdsMarcaPneuCODCOLIGADA.AsInteger;
  sqlModeloPneu.Params[1].AsInteger := cdsMarcaPneuIDCRMMARCAPNEU.AsInteger;
  cdsModeloPneu.Open;
end;

procedure TdmMarcaPneu.dtsMarcaPneuStateChange(Sender: TObject);
begin
  if dtsMarcaPneu.State = dsEdit then
    if (frmCadMarcaPneu <> nil) then
      frmCadMarcaPneu.PageControl1.ActivePageIndex := 1;
end;

end.
