unit udmOleo;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmOleo = class(TDataModule)
    dspOleo: TDataSetProvider;
    cdsOleo: TClientDataSet;
    sqlOleo: TSQLDataSet;
    dtsOleo: TDataSource;
    cdsOleoCODCOLIGADA: TIntegerField;
    cdsOleoIDCRMOLEO: TIntegerField;
    cdsOleoCODUND: TStringField;
    cdsOleoDESCRICAO: TStringField;
    cdsOleoPRATELEIRA: TStringField;
    cdsOleoSECAO: TStringField;
    cdsOleoESTOQUEMINIMO: TFMTBCDField;
    cdsOleoESTOQUEMAXIMO: TFMTBCDField;
    cdsOleoATIVO: TStringField;
    cdsOleoDATACRIACAO: TSQLTimeStampField;
    cdsOleoUSUARIOCRIACAO: TStringField;
    cdsOleoDATAALTERACAO: TSQLTimeStampField;
    cdsOleoUSUARIOALTERACAO: TStringField;
    sqlOleoCODCOLIGADA: TIntegerField;
    sqlOleoIDCRMOLEO: TIntegerField;
    sqlOleoCODUND: TStringField;
    sqlOleoDESCRICAO: TStringField;
    sqlOleoPRATELEIRA: TStringField;
    sqlOleoSECAO: TStringField;
    sqlOleoESTOQUEMINIMO: TFMTBCDField;
    sqlOleoESTOQUEMAXIMO: TFMTBCDField;
    sqlOleoATIVO: TStringField;
    sqlOleoDATACRIACAO: TSQLTimeStampField;
    sqlOleoUSUARIOCRIACAO: TStringField;
    sqlOleoDATAALTERACAO: TSQLTimeStampField;
    sqlOleoUSUARIOALTERACAO: TStringField;
    dspUND: TDataSetProvider;
    cdsUND: TClientDataSet;
    sqlUND: TSQLDataSet;
    dtsUND: TDataSource;
    cdsUNDCODUND: TStringField;
    cdsUNDDESCRICAO: TStringField;
    sqlUNDCODUND: TStringField;
    sqlUNDDESCRICAO: TStringField;
    procedure cdsOleoBeforePost(DataSet: TDataSet);
    procedure cdsOleoAfterInsert(DataSet: TDataSet);
    procedure dtsOleoStateChange(Sender: TObject);
    procedure cdsOleoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmOleo: TdmOleo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadOleo;

{$R *.dfm}

procedure TdmOleo.cdsOleoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadOleo <> NIl then
    frmCadOleo.pRefresh;
end;

procedure TdmOleo.cdsOleoAfterInsert(DataSet: TDataSet);
begin
  cdsOleoCODCOLIGADA.Value := fGetColigada;
  cdsOleoATIVO.Value := 'S';
  cdsOleoDATACRIACAO.AsDateTime := Now;
  cdsOleoUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmOleo.cdsOleoBeforePost(DataSet: TDataSet);
begin
  if (cdsOleo.FieldByName('IDCRMOLEO').IsNull) then
    cdsOleo.FieldByName('IDCRMOLEO').AsInteger := GeraCodigo('IDCRMOLEO');

  cdsOleoDATAALTERACAO.AsDateTime := Now;
  cdsOleoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmOleo.DataModuleCreate(Sender: TObject);
begin
  cdsUND.Close;
  cdsUND.Open;
end;

procedure TdmOleo.dtsOleoStateChange(Sender: TObject);
begin
  if dtsOleo.State = dsEdit then
    if (frmCadOleo <> nil) then
      frmCadOleo.PageControl1.ActivePageIndex := 1;
end;

end.
