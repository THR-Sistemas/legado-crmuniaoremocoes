unit udmIndicadorUso;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.Provider, Datasnap.DBClient;

type
  TdmIndicadorUso = class(TDataModule)
    sqlIndicadorUso: TSQLDataSet;
    dspIndicadorUso: TDataSetProvider;
    cdsIndicadorUso: TClientDataSet;
    dtsIndicadorUso: TDataSource;
    sqlIndicadorUsoIDCRMINDICADORUSO: TFMTBCDField;
    sqlIndicadorUsoCODCOLIGADA: TFMTBCDField;
    sqlIndicadorUsoDESCRICAO: TWideStringField;
    sqlIndicadorUsoCODUND: TWideStringField;
    sqlIndicadorUsoUSUARIOCRIACAO: TWideStringField;
    sqlIndicadorUsoDATACRIACAO: TSQLTimeStampField;
    sqlIndicadorUsoUSUARIOALTERACAO: TWideStringField;
    sqlIndicadorUsoDATAALTERACAO: TSQLTimeStampField;
    sqlIndicadorUsoDESCRICAOUNIDADE: TWideStringField;
    cdsIndicadorUsoIDCRMINDICADORUSO: TFMTBCDField;
    cdsIndicadorUsoCODCOLIGADA: TFMTBCDField;
    cdsIndicadorUsoDESCRICAO: TWideStringField;
    cdsIndicadorUsoCODUND: TWideStringField;
    cdsIndicadorUsoUSUARIOCRIACAO: TWideStringField;
    cdsIndicadorUsoDATACRIACAO: TSQLTimeStampField;
    cdsIndicadorUsoUSUARIOALTERACAO: TWideStringField;
    cdsIndicadorUsoDATAALTERACAO: TSQLTimeStampField;
    cdsIndicadorUsoDESCRICAOUNIDADE: TWideStringField;
    procedure dtsIndicadorUsoStateChange(Sender: TObject);
    procedure cdsIndicadorUsoAfterInsert(DataSet: TDataSet);
    procedure cdsIndicadorUsoBeforePost(DataSet: TDataSet);
    procedure cdsIndicadorUsoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmIndicadorUso: TdmIndicadorUso;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal, untCadIndicadorUso, untFuncoes;

{$R *.dfm}

procedure TdmIndicadorUso.cdsIndicadorUsoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadIndicadorUso <> Nil then
    frmCadIndicadorUso.pRefresh;
end;

procedure TdmIndicadorUso.cdsIndicadorUsoAfterInsert(DataSet: TDataSet);
begin
  cdsIndicadorUsoCODCOLIGADA.Value := fGetColigada;
  cdsIndicadorUsoDATACRIACAO.AsDateTime := Now;
  cdsIndicadorUsoUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmIndicadorUso.cdsIndicadorUsoBeforePost(DataSet: TDataSet);
begin
  if (cdsIndicadorUso.FieldByName('IDCRMINDICADORUSO').IsNull) then
    cdsIndicadorUso.FieldByName('IDCRMINDICADORUSO').AsInteger := GeraCodigo('IDCRMINDICADORUSO',cdsIndicadorUsoCODCOLIGADA.AsInteger);

  cdsIndicadorUsoDATAALTERACAO.AsDateTime := Now;
  cdsIndicadorUsoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmIndicadorUso.dtsIndicadorUsoStateChange(Sender: TObject);
begin
  if dtsIndicadorUso.State = dsEdit then
    if (frmCadIndicadorUso <> nil) then
      frmCadIndicadorUso.PageControl1.ActivePageIndex := 1;
end;

end.
