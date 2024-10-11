unit udmTipoDespesa;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmTipoDespesa = class(TDataModule)
    dspTipoDespesa: TDataSetProvider;
    cdsTipoDespesa: TClientDataSet;
    sqlTipoDespesa: TSQLDataSet;
    dtsTipoDespesa: TDataSource;
    sqlTipoDespesaCODCOLIGADA: TFMTBCDField;
    sqlTipoDespesaIDCRMTIPODESPESA: TFMTBCDField;
    sqlTipoDespesaDESCRICAO: TWideStringField;
    sqlTipoDespesaCODTB1FLX: TWideStringField;
    cdsTipoDespesaCODCOLIGADA: TFMTBCDField;
    cdsTipoDespesaIDCRMTIPODESPESA: TFMTBCDField;
    cdsTipoDespesaDESCRICAO: TWideStringField;
    cdsTipoDespesaCODTB1FLX: TWideStringField;
    sqlTipoDespesaPLANOFINANCEIRO: TWideStringField;
    cdsTipoDespesaPLANOFINANCEIRO: TWideStringField;
    sqlTipoDespesaCODTBORCAMENTO: TWideStringField;
    sqlTipoDespesaCODCOLTBORCAMENTO: TFMTBCDField;
    sqlTipoDespesaNATFINANCEIRA: TWideStringField;
    cdsTipoDespesaCODTBORCAMENTO: TWideStringField;
    cdsTipoDespesaCODCOLTBORCAMENTO: TFMTBCDField;
    cdsTipoDespesaNATFINANCEIRA: TWideStringField;
    procedure cdsTipoDespesaAfterInsert(DataSet: TDataSet);
    procedure dtsTipoDespesaStateChange(Sender: TObject);
    procedure cdsTipoDespesaAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipoDespesa: TdmTipoDespesa;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadTipoDespesa;

{$R *.dfm}

procedure TdmTipoDespesa.cdsTipoDespesaAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadTipoDespesa <> NIl then
    frmCadTipoDespesa.pRefresh;
end;

procedure TdmTipoDespesa.cdsTipoDespesaAfterInsert(DataSet: TDataSet);
begin
  cdsTipoDespesaCODCOLIGADA.Value := fGetColigada;
  cdsTipoDespesa.FieldByName('IDCRMTIPODESPESA').AsInteger := GeraCodigo('IDCRMTIPODESPESA');
end;

procedure TdmTipoDespesa.dtsTipoDespesaStateChange(Sender: TObject);
begin
  if dtsTipoDespesa.State = dsEdit then
    if (frmCadTipoDespesa <> nil) then
      frmCadTipoDespesa.PageControl1.ActivePageIndex := 1;
end;

end.
