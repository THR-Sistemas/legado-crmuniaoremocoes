unit udmTipoAvariaPneu;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmTipoAvariaPneu = class(TDataModule)
    dspTipoAvariaPneu: TDataSetProvider;
    cdsTipoAvariaPneu: TClientDataSet;
    sqlTipoAvariaPneu: TSQLDataSet;
    dtsTipoAvariaPneu: TDataSource;
    cdsTipoAvariaPneuCODCOLIGADA: TFMTBCDField;
    cdsTipoAvariaPneuIDCRMAVARIAPNEU: TFMTBCDField;
    cdsTipoAvariaPneuDESCRICAO: TWideStringField;
    cdsTipoAvariaPneuDATACRIACAO: TSQLTimeStampField;
    cdsTipoAvariaPneuUSUARIOCRIACAO: TWideStringField;
    cdsTipoAvariaPneuDATAALTERACAO: TSQLTimeStampField;
    cdsTipoAvariaPneuUSUARIOALTERACAO: TWideStringField;
    procedure cdsTipoAvariaPneuBeforePost(DataSet: TDataSet);
    procedure cdsTipoAvariaPneuAfterInsert(DataSet: TDataSet);
    procedure dtsTipoAvariaPneuStateChange(Sender: TObject);
    procedure cdsTipoAvariaPneuAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipoAvariaPneu: TdmTipoAvariaPneu;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadTipoAvariaPneu;

{$R *.dfm}

procedure TdmTipoAvariaPneu.cdsTipoAvariaPneuAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadTipoAvariaPneu <> NIl then
    frmCadTipoAvariaPneu.pRefresh;
end;

procedure TdmTipoAvariaPneu.cdsTipoAvariaPneuAfterInsert(DataSet: TDataSet);
begin
  cdsTipoAvariaPneuCODCOLIGADA.Value := 0;
  cdsTipoAvariaPneuDATACRIACAO.AsDateTime := Now;
  cdsTipoAvariaPneuUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmTipoAvariaPneu.cdsTipoAvariaPneuBeforePost(DataSet: TDataSet);
begin
  if (cdsTipoAvariaPneu.FieldByName('IDCRMAVARIAPNEU').IsNull) then
    cdsTipoAvariaPneu.FieldByName('IDCRMAVARIAPNEU').AsInteger := GeraCodigo('IDCRMAVARIAPNEU');

  cdsTipoAvariaPneuDATAALTERACAO.AsDateTime := Now;
  cdsTipoAvariaPneuUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmTipoAvariaPneu.dtsTipoAvariaPneuStateChange(Sender: TObject);
begin
  if dtsTipoAvariaPneu.State = dsEdit then
    if (frmCadTipoAvariaPneu <> nil) then
      frmCadTipoAvariaPneu.PageControl1.ActivePageIndex := 1;
end;

end.
