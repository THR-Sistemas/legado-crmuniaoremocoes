unit udmTipoObjeto;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmTipoObjeto = class(TDataModule)
    dspTipoObjeto: TDataSetProvider;
    cdsTipoObjeto: TClientDataSet;
    sqlTipoObjeto: TSQLDataSet;
    dtsTipoObjeto: TDataSource;
    sqlTipoObjetoCODCOLIGADA: TFMTBCDField;
    sqlTipoObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    sqlTipoObjetoDESCRICAO: TWideStringField;
    sqlTipoObjetoATIVO: TWideStringField;
    sqlTipoObjetoDATACRIACAO: TSQLTimeStampField;
    sqlTipoObjetoUSUARIOCRIACAO: TWideStringField;
    sqlTipoObjetoDATAALTERACAO: TSQLTimeStampField;
    sqlTipoObjetoUSUARIOALTERACAO: TWideStringField;
    cdsTipoObjetoCODCOLIGADA: TFMTBCDField;
    cdsTipoObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    cdsTipoObjetoDESCRICAO: TWideStringField;
    cdsTipoObjetoATIVO: TWideStringField;
    cdsTipoObjetoDATACRIACAO: TSQLTimeStampField;
    cdsTipoObjetoUSUARIOCRIACAO: TWideStringField;
    cdsTipoObjetoDATAALTERACAO: TSQLTimeStampField;
    cdsTipoObjetoUSUARIOALTERACAO: TWideStringField;
    procedure cdsTipoObjetoBeforePost(DataSet: TDataSet);
    procedure cdsTipoObjetoAfterInsert(DataSet: TDataSet);
    procedure dtsTipoObjetoStateChange(Sender: TObject);
    procedure cdsTipoObjetoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipoObjeto: TdmTipoObjeto;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadTipoObjeto;

{$R *.dfm}

procedure TdmTipoObjeto.cdsTipoObjetoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadTipoObjeto <> NIl then
    frmCadTipoObjeto.pRefresh;
end;

procedure TdmTipoObjeto.cdsTipoObjetoAfterInsert(DataSet: TDataSet);
begin
  cdsTipoObjetoCODCOLIGADA.Value := 0;
  cdsTipoObjetoATIVO.Value := 'S';
  cdsTipoObjetoDATACRIACAO.AsDateTime := Now;
  cdsTipoObjetoUSUARIOCRIACAO.Value := fGetNomeUsuario;
  cdsTipoObjeto.FieldByName('IDCRMTIPOOBJETO').AsInteger := GeraCodigo('IDCRMTIPOOBJETO');
end;

procedure TdmTipoObjeto.cdsTipoObjetoBeforePost(DataSet: TDataSet);
begin
  cdsTipoObjetoDATAALTERACAO.AsDateTime := Now;
  cdsTipoObjetoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmTipoObjeto.dtsTipoObjetoStateChange(Sender: TObject);
begin
  if dtsTipoObjeto.State = dsEdit then
    if (frmCadTipoObjeto <> nil) then
      frmCadTipoObjeto.PageControl1.ActivePageIndex := 1;
end;

end.
