unit udmTipoCompartimento;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmTipoCompartimento = class(TDataModule)
    dspTipoCompartimento: TDataSetProvider;
    cdsTipoCompartimento: TClientDataSet;
    sqlTipoCompartimento: TSQLDataSet;
    dtsTipoCompartimento: TDataSource;
    sqlTipoCompartimentoCODCOLIGADA: TFMTBCDField;
    sqlTipoCompartimentoIDCRMTIPOCOMPARTIMENTO: TFMTBCDField;
    sqlTipoCompartimentoDESCRICAO: TWideStringField;
    sqlTipoCompartimentoATIVO: TWideStringField;
    sqlTipoCompartimentoDATACRIACAO: TSQLTimeStampField;
    sqlTipoCompartimentoUSUARIOCRIACAO: TWideStringField;
    sqlTipoCompartimentoDATAALTERACAO: TSQLTimeStampField;
    sqlTipoCompartimentoUSUARIOALTERACAO: TWideStringField;
    cdsTipoCompartimentoCODCOLIGADA: TFMTBCDField;
    cdsTipoCompartimentoIDCRMTIPOCOMPARTIMENTO: TFMTBCDField;
    cdsTipoCompartimentoDESCRICAO: TWideStringField;
    cdsTipoCompartimentoATIVO: TWideStringField;
    cdsTipoCompartimentoDATACRIACAO: TSQLTimeStampField;
    cdsTipoCompartimentoUSUARIOCRIACAO: TWideStringField;
    cdsTipoCompartimentoDATAALTERACAO: TSQLTimeStampField;
    cdsTipoCompartimentoUSUARIOALTERACAO: TWideStringField;
    procedure cdsTipoCompartimentoBeforePost(DataSet: TDataSet);
    procedure cdsTipoCompartimentoAfterInsert(DataSet: TDataSet);
    procedure dtsTipoCompartimentoStateChange(Sender: TObject);
    procedure cdsTipoCompartimentoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipoCompartimento: TdmTipoCompartimento;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadTipoCompartimento;

{$R *.dfm}

procedure TdmTipoCompartimento.cdsTipoCompartimentoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadTipoCompartimento <> NIl then
    frmCadTipoCompartimento.pRefresh;
end;

procedure TdmTipoCompartimento.cdsTipoCompartimentoAfterInsert(DataSet: TDataSet);
begin
  cdsTipoCompartimentoCODCOLIGADA.Value := fGetColigada;
  cdsTipoCompartimentoATIVO.Value := 'S';
  cdsTipoCompartimentoDATACRIACAO.AsDateTime := Now;
  cdsTipoCompartimentoUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmTipoCompartimento.cdsTipoCompartimentoBeforePost(DataSet: TDataSet);
begin
  if (cdsTipoCompartimento.FieldByName('IDCRMTIPOCOMPARTIMENTO').IsNull) then
    cdsTipoCompartimento.FieldByName('IDCRMTIPOCOMPARTIMENTO').AsInteger := GeraCodigo('IDCRMTIPOCOMPARTIMENTO');

  cdsTipoCompartimentoDATAALTERACAO.AsDateTime := Now;
  cdsTipoCompartimentoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmTipoCompartimento.dtsTipoCompartimentoStateChange(Sender: TObject);
begin
  if dtsTipoCompartimento.State = dsEdit then
    if (frmCadTipoCompartimento <> nil) then
      frmCadTipoCompartimento.PageControl1.ActivePageIndex := 1;
end;

end.
