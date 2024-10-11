unit udmTipoPneu;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmTipoPneu = class(TDataModule)
    dspTipoPneu: TDataSetProvider;
    cdsTipoPneu: TClientDataSet;
    sqlTipoPneu: TSQLDataSet;
    dtsTipoPneu: TDataSource;
    sqlTipoPneuCODCOLIGADA: TFMTBCDField;
    sqlTipoPneuIDCRMTIPOPNEU: TFMTBCDField;
    sqlTipoPneuDESCRICAO: TWideStringField;
    sqlTipoPneuDATACRIACAO: TSQLTimeStampField;
    sqlTipoPneuUSUARIOCRIACAO: TWideStringField;
    sqlTipoPneuDATAALTERACAO: TSQLTimeStampField;
    sqlTipoPneuUSUARIOALTERACAO: TWideStringField;
    cdsTipoPneuCODCOLIGADA: TFMTBCDField;
    cdsTipoPneuIDCRMTIPOPNEU: TFMTBCDField;
    cdsTipoPneuDESCRICAO: TWideStringField;
    cdsTipoPneuDATACRIACAO: TSQLTimeStampField;
    cdsTipoPneuUSUARIOCRIACAO: TWideStringField;
    cdsTipoPneuDATAALTERACAO: TSQLTimeStampField;
    cdsTipoPneuUSUARIOALTERACAO: TWideStringField;
    procedure cdsTipoPneuBeforePost(DataSet: TDataSet);
    procedure cdsTipoPneuAfterInsert(DataSet: TDataSet);
    procedure dtsTipoPneuStateChange(Sender: TObject);
    procedure cdsTipoPneuAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipoPneu: TdmTipoPneu;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadTipoPneu;

{$R *.dfm}

procedure TdmTipoPneu.cdsTipoPneuAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadTipoPneu <> NIl then
    frmCadTipoPneu.pRefresh;
end;

procedure TdmTipoPneu.cdsTipoPneuAfterInsert(DataSet: TDataSet);
begin
  cdsTipoPneuCODCOLIGADA.Value := 0;
  cdsTipoPneuDATACRIACAO.AsDateTime := Now;
  cdsTipoPneuUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmTipoPneu.cdsTipoPneuBeforePost(DataSet: TDataSet);
begin
  if (cdsTipoPneu.FieldByName('IDCRMTIPOPNEU').IsNull) then
    cdsTipoPneu.FieldByName('IDCRMTIPOPNEU').AsInteger := GeraCodigo('IDCRMTIPOPNEU');

  cdsTipoPneuDATAALTERACAO.AsDateTime := Now;
  cdsTipoPneuUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmTipoPneu.dtsTipoPneuStateChange(Sender: TObject);
begin
  if dtsTipoPneu.State = dsEdit then
    if (frmCadTipoPneu <> nil) then
      frmCadTipoPneu.PageControl1.ActivePageIndex := 1;
end;

end.
