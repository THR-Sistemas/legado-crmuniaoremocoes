unit udmModeloObjeto;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmModeloObjeto = class(TDataModule)
    dspModeloObjeto: TDataSetProvider;
    cdsModeloObjeto: TClientDataSet;
    sqlModeloObjeto: TSQLDataSet;
    dtsModeloObjeto: TDataSource;
    sqlModeloObjetoCODCOLIGADA: TFMTBCDField;
    sqlModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    sqlModeloObjetoDESCRICAO: TWideStringField;
    sqlModeloObjetoATIVO: TWideStringField;
    sqlModeloObjetoDATACRIACAO: TSQLTimeStampField;
    sqlModeloObjetoUSUARIOCRIACAO: TWideStringField;
    sqlModeloObjetoDATAALTERACAO: TSQLTimeStampField;
    sqlModeloObjetoUSUARIOALTERACAO: TWideStringField;
    sqlModeloObjetoIDCRMEIXO: TFMTBCDField;
    sqlModeloObjetoDESCRICAOEIXO: TWideStringField;
    cdsModeloObjetoCODCOLIGADA: TFMTBCDField;
    cdsModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    cdsModeloObjetoDESCRICAO: TWideStringField;
    cdsModeloObjetoATIVO: TWideStringField;
    cdsModeloObjetoDATACRIACAO: TSQLTimeStampField;
    cdsModeloObjetoUSUARIOCRIACAO: TWideStringField;
    cdsModeloObjetoDATAALTERACAO: TSQLTimeStampField;
    cdsModeloObjetoUSUARIOALTERACAO: TWideStringField;
    cdsModeloObjetoIDCRMEIXO: TFMTBCDField;
    cdsModeloObjetoDESCRICAOEIXO: TWideStringField;
    procedure cdsModeloObjetoBeforePost(DataSet: TDataSet);
    procedure cdsModeloObjetoAfterInsert(DataSet: TDataSet);
    procedure dtsModeloObjetoStateChange(Sender: TObject);
    procedure cdsModeloObjetoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure dspModeloObjetoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmModeloObjeto: TdmModeloObjeto;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadModeloObjeto;

{$R *.dfm}

procedure TdmModeloObjeto.cdsModeloObjetoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadModeloObjeto <> NIl then
    frmCadModeloObjeto.pRefresh;
end;

procedure TdmModeloObjeto.cdsModeloObjetoAfterInsert(DataSet: TDataSet);
begin
  cdsModeloObjetoCODCOLIGADA.Value := 0;
  cdsModeloObjetoATIVO.Value := 'S';
  cdsModeloObjetoDATACRIACAO.AsDateTime := Now;
  cdsModeloObjetoUSUARIOCRIACAO.Value := fGetNomeUsuario;
  if (cdsModeloObjeto.FieldByName('IDCRMMODELOOBJETO').IsNull) then
    cdsModeloObjeto.FieldByName('IDCRMMODELOOBJETO').AsInteger := GeraCodigo('IDCRMMODELOOBJETO');
end;

procedure TdmModeloObjeto.cdsModeloObjetoBeforePost(DataSet: TDataSet);
begin
  cdsModeloObjetoDATAALTERACAO.AsDateTime := Now;
  cdsModeloObjetoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmModeloObjeto.dspModeloObjetoGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMMODELOOBJETO';
end;

procedure TdmModeloObjeto.dtsModeloObjetoStateChange(Sender: TObject);
begin
  if dtsModeloObjeto.State = dsEdit then
    if (frmCadModeloObjeto <> nil) then
      frmCadModeloObjeto.PageControl1.ActivePageIndex := 1;
end;

end.
