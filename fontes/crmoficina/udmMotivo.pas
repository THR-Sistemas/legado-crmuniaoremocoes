unit udmMotivo;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmMotivo = class(TDataModule)
    dspMotivo: TDataSetProvider;
    cdsMotivo: TClientDataSet;
    sqlMotivo: TSQLDataSet;
    dtsMotivo: TDataSource;
    sqlMotivoCODCOLIGADA: TFMTBCDField;
    sqlMotivoIDCRMMOTIVO: TFMTBCDField;
    sqlMotivoDESCRICAO: TWideStringField;
    cdsMotivoCODCOLIGADA: TFMTBCDField;
    cdsMotivoIDCRMMOTIVO: TFMTBCDField;
    cdsMotivoDESCRICAO: TWideStringField;
    procedure cdsMotivoAfterInsert(DataSet: TDataSet);
    procedure dtsMotivoStateChange(Sender: TObject);
    procedure cdsMotivoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMotivo: TdmMotivo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadMotivo;

{$R *.dfm}

procedure TdmMotivo.cdsMotivoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadMotivo <> NIl then
    frmCadMotivo.pRefresh;
end;

procedure TdmMotivo.cdsMotivoAfterInsert(DataSet: TDataSet);
begin
  cdsMotivoCODCOLIGADA.Value := fGetColigada;
  cdsMotivo.FieldByName('IDCRMMOTIVO').AsInteger := GeraCodigo('IDCRMMOTIVO');
end;

procedure TdmMotivo.dtsMotivoStateChange(Sender: TObject);
begin
  if dtsMotivo.State = dsEdit then
    if (frmCadMotivo <> nil) then
      frmCadMotivo.PageControl1.ActivePageIndex := 1;
end;

end.
