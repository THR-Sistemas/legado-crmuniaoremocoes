unit udmTipoRecapagem;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmTipoRecapagem = class(TDataModule)
    dspTipoRecapagem: TDataSetProvider;
    cdsTipoRecapagem: TClientDataSet;
    sqlTipoRecapagem: TSQLDataSet;
    dtsTipoRecapagem: TDataSource;
    cdsTipoRecapagemCODCOLIGADA: TFMTBCDField;
    cdsTipoRecapagemIDTIPORECAPAGEM: TFMTBCDField;
    cdsTipoRecapagemDESCRICAO: TWideStringField;
    cdsTipoRecapagemDATACRIACAO: TSQLTimeStampField;
    cdsTipoRecapagemUSUARIOCRIACAO: TWideStringField;
    cdsTipoRecapagemDATAALTERACAO: TSQLTimeStampField;
    cdsTipoRecapagemUSUARIOALTERACAO: TWideStringField;
    sqlTipoRecapagemCODCOLIGADA: TFMTBCDField;
    sqlTipoRecapagemIDTIPORECAPAGEM: TFMTBCDField;
    sqlTipoRecapagemDESCRICAO: TWideStringField;
    sqlTipoRecapagemDATACRIACAO: TSQLTimeStampField;
    sqlTipoRecapagemUSUARIOCRIACAO: TWideStringField;
    sqlTipoRecapagemDATAALTERACAO: TSQLTimeStampField;
    sqlTipoRecapagemUSUARIOALTERACAO: TWideStringField;
    procedure cdsTipoRecapagemBeforePost(DataSet: TDataSet);
    procedure cdsTipoRecapagemAfterInsert(DataSet: TDataSet);
    procedure dtsTipoRecapagemStateChange(Sender: TObject);
    procedure cdsTipoRecapagemAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipoRecapagem: TdmTipoRecapagem;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadTipoRecapagem;

{$R *.dfm}

procedure TdmTipoRecapagem.cdsTipoRecapagemAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadTipoRecapagem <> NIl then
    frmCadTipoRecapagem.pRefresh;
end;

procedure TdmTipoRecapagem.cdsTipoRecapagemAfterInsert(DataSet: TDataSet);
begin
  cdsTipoRecapagemCODCOLIGADA.Value := 0;
  cdsTipoRecapagemDATACRIACAO.AsDateTime := Now;
  cdsTipoRecapagemUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmTipoRecapagem.cdsTipoRecapagemBeforePost(DataSet: TDataSet);
begin
  if (cdsTipoRecapagem.FieldByName('IDTIPORECAPAGEM').IsNull) then
    cdsTipoRecapagem.FieldByName('IDTIPORECAPAGEM').AsInteger := GeraCodigo('IDTIPORECAPAGEM');

  cdsTipoRecapagemDATAALTERACAO.AsDateTime := Now;
  cdsTipoRecapagemUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmTipoRecapagem.dtsTipoRecapagemStateChange(Sender: TObject);
begin
  if dtsTipoRecapagem.State = dsEdit then
    if (frmCadTipoRecapagem <> nil) then
      frmCadTipoRecapagem.PageControl1.ActivePageIndex := 1;
end;

end.
