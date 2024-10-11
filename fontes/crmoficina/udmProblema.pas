unit udmProblema;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmProblema = class(TDataModule)
    dspProblema: TDataSetProvider;
    cdsProblema: TClientDataSet;
    sqlProblema: TSQLDataSet;
    dtsProblema: TDataSource;
    sqlProblemaCODCOLIGADA: TFMTBCDField;
    sqlProblemaIDCRMPROBLEMA: TFMTBCDField;
    sqlProblemaDESCRICAO: TWideStringField;
    sqlProblemaDATACRIACAO: TSQLTimeStampField;
    sqlProblemaUSUARIOCRIACAO: TWideStringField;
    sqlProblemaDATAALTERACAO: TSQLTimeStampField;
    sqlProblemaUSUARIOALTERACAO: TWideStringField;
    cdsProblemaCODCOLIGADA: TFMTBCDField;
    cdsProblemaIDCRMPROBLEMA: TFMTBCDField;
    cdsProblemaDESCRICAO: TWideStringField;
    cdsProblemaDATACRIACAO: TSQLTimeStampField;
    cdsProblemaUSUARIOCRIACAO: TWideStringField;
    cdsProblemaDATAALTERACAO: TSQLTimeStampField;
    cdsProblemaUSUARIOALTERACAO: TWideStringField;
    procedure cdsProblemaBeforePost(DataSet: TDataSet);
    procedure cdsProblemaAfterInsert(DataSet: TDataSet);
    procedure dtsProblemaStateChange(Sender: TObject);
    procedure cdsProblemaAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmProblema: TdmProblema;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadProblema;

{$R *.dfm}

procedure TdmProblema.cdsProblemaAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadProblema <> NIl then
    frmCadProblema.pRefresh;
end;

procedure TdmProblema.cdsProblemaAfterInsert(DataSet: TDataSet);
begin
  cdsProblemaCODCOLIGADA.Value := 0;
  cdsProblemaDATACRIACAO.AsDateTime := Now;
  cdsProblemaUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmProblema.cdsProblemaBeforePost(DataSet: TDataSet);
begin
  if (cdsProblema.FieldByName('IDCRMPROBLEMA').IsNull) then
    cdsProblema.FieldByName('IDCRMPROBLEMA').AsInteger := GeraCodigo('IDCRMPROBLEMA');

  cdsProblemaDATAALTERACAO.AsDateTime := Now;
  cdsProblemaUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmProblema.dtsProblemaStateChange(Sender: TObject);
begin
  if dtsProblema.State = dsEdit then
    if (frmCadProblema <> nil) then
      frmCadProblema.PageControl1.ActivePageIndex := 1;
end;

end.
