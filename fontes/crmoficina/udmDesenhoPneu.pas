unit udmDesenhoPneu;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmDesenhoPneu = class(TDataModule)
    dspDesenhoPneu: TDataSetProvider;
    cdsDesenhoPneu: TClientDataSet;
    sqlDesenhoPneu: TSQLDataSet;
    dtsDesenhoPneu: TDataSource;
    sqlDesenhoPneuCODCOLIGADA: TFMTBCDField;
    sqlDesenhoPneuIDCRMDESENHOPNEU: TFMTBCDField;
    sqlDesenhoPneuDESCRICAO: TWideStringField;
    sqlDesenhoPneuDATACRIACAO: TSQLTimeStampField;
    sqlDesenhoPneuUSUARIOCRIACAO: TWideStringField;
    sqlDesenhoPneuDATAALTERACAO: TSQLTimeStampField;
    sqlDesenhoPneuUSUARIOALTERACAO: TWideStringField;
    cdsDesenhoPneuCODCOLIGADA: TFMTBCDField;
    cdsDesenhoPneuIDCRMDESENHOPNEU: TFMTBCDField;
    cdsDesenhoPneuDESCRICAO: TWideStringField;
    cdsDesenhoPneuDATACRIACAO: TSQLTimeStampField;
    cdsDesenhoPneuUSUARIOCRIACAO: TWideStringField;
    cdsDesenhoPneuDATAALTERACAO: TSQLTimeStampField;
    cdsDesenhoPneuUSUARIOALTERACAO: TWideStringField;
    procedure cdsDesenhoPneuBeforePost(DataSet: TDataSet);
    procedure cdsDesenhoPneuAfterInsert(DataSet: TDataSet);
    procedure dtsDesenhoPneuStateChange(Sender: TObject);
    procedure cdsDesenhoPneuAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDesenhoPneu: TdmDesenhoPneu;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadDesenhoPneu;

{$R *.dfm}

procedure TdmDesenhoPneu.cdsDesenhoPneuAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadDesenhoPneu <> NIl then
    frmCadDesenhoPneu.pRefresh;
end;

procedure TdmDesenhoPneu.cdsDesenhoPneuAfterInsert(DataSet: TDataSet);
begin
  cdsDesenhoPneuCODCOLIGADA.Value := 0;
  cdsDesenhoPneuDATACRIACAO.AsDateTime := Now;
  cdsDesenhoPneuUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmDesenhoPneu.cdsDesenhoPneuBeforePost(DataSet: TDataSet);
begin
  if (cdsDesenhoPneu.FieldByName('IDCRMDESENHOPNEU').IsNull) then
    cdsDesenhoPneu.FieldByName('IDCRMDESENHOPNEU').AsInteger := GeraCodigo('IDCRMDESENHOPNEU');

  cdsDesenhoPneuDATAALTERACAO.AsDateTime := Now;
  cdsDesenhoPneuUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmDesenhoPneu.dtsDesenhoPneuStateChange(Sender: TObject);
begin
  if dtsDesenhoPneu.State = dsEdit then
    if (frmCadDesenhoPneu <> nil) then
      frmCadDesenhoPneu.PageControl1.ActivePageIndex := 1;
end;

end.
