unit udmDimensaoPneu;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmDimensaoPneu = class(TDataModule)
    dspDimensaoPneu: TDataSetProvider;
    cdsDimensaoPneu: TClientDataSet;
    sqlDimensaoPneu: TSQLDataSet;
    dtsDimensaoPneu: TDataSource;
    sqlDimensaoPneuCODCOLIGADA: TFMTBCDField;
    sqlDimensaoPneuIDCRMDIMENSAOPNEU: TFMTBCDField;
    sqlDimensaoPneuDESCRICAO: TWideStringField;
    sqlDimensaoPneuDATACRIACAO: TSQLTimeStampField;
    sqlDimensaoPneuUSUARIOCRIACAO: TWideStringField;
    sqlDimensaoPneuDATAALTERACAO: TSQLTimeStampField;
    sqlDimensaoPneuUSUARIOALTERACAO: TWideStringField;
    cdsDimensaoPneuCODCOLIGADA: TFMTBCDField;
    cdsDimensaoPneuIDCRMDIMENSAOPNEU: TFMTBCDField;
    cdsDimensaoPneuDESCRICAO: TWideStringField;
    cdsDimensaoPneuDATACRIACAO: TSQLTimeStampField;
    cdsDimensaoPneuUSUARIOCRIACAO: TWideStringField;
    cdsDimensaoPneuDATAALTERACAO: TSQLTimeStampField;
    cdsDimensaoPneuUSUARIOALTERACAO: TWideStringField;
    procedure cdsDimensaoPneuBeforePost(DataSet: TDataSet);
    procedure cdsDimensaoPneuAfterInsert(DataSet: TDataSet);
    procedure dtsDimensaoPneuStateChange(Sender: TObject);
    procedure cdsDimensaoPneuAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDimensaoPneu: TdmDimensaoPneu;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadDimensaoPneu;

{$R *.dfm}

procedure TdmDimensaoPneu.cdsDimensaoPneuAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadDimensaoPneu <> NIl then
    frmCadDimensaoPneu.pRefresh;
end;

procedure TdmDimensaoPneu.cdsDimensaoPneuAfterInsert(DataSet: TDataSet);
begin
  cdsDimensaoPneuCODCOLIGADA.Value := 0;
  cdsDimensaoPneuDATACRIACAO.AsDateTime := Now;
  cdsDimensaoPneuUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmDimensaoPneu.cdsDimensaoPneuBeforePost(DataSet: TDataSet);
begin
  if (cdsDimensaoPneu.FieldByName('IDCRMDIMENSAOPNEU').IsNull) then
    cdsDimensaoPneu.FieldByName('IDCRMDIMENSAOPNEU').AsInteger := GeraCodigo('IDCRMDIMENSAOPNEU');

  cdsDimensaoPneuDATAALTERACAO.AsDateTime := Now;
  cdsDimensaoPneuUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmDimensaoPneu.dtsDimensaoPneuStateChange(Sender: TObject);
begin
  if dtsDimensaoPneu.State = dsEdit then
    if (frmCadDimensaoPneu <> nil) then
      frmCadDimensaoPneu.PageControl1.ActivePageIndex := 1;
end;

end.
