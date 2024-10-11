unit udmCoeficiente;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider, Forms, Messages, Windows;

type
  TdmCoeficiente = class(TDataModule)
    dspCoeficiente: TDataSetProvider;
    cdsCoeficiente: TClientDataSet;
    sqlCoeficiente: TSQLDataSet;
    dtsCoeficiente: TDataSource;
    sqlModeloObjeto: TSQLDataSet;
    dspModeloObjeto: TDataSetProvider;
    cdsModeloObjeto: TClientDataSet;
    dtsModeloObjeto: TDataSource;
    sqlModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    sqlModeloObjetoDESCRICAO: TWideStringField;
    cdsModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    cdsModeloObjetoDESCRICAO: TWideStringField;
    sqlCoeficienteItens: TSQLDataSet;
    sqlCoeficienteCODCOLIGADA: TFMTBCDField;
    sqlCoeficienteIDCRMCOEFICIENTE: TFMTBCDField;
    sqlCoeficienteIDCRMMODELOOBJETO: TFMTBCDField;
    sqlCoeficienteDESCRICAO: TWideStringField;
    cdsCoeficienteCODCOLIGADA: TFMTBCDField;
    cdsCoeficienteIDCRMCOEFICIENTE: TFMTBCDField;
    cdsCoeficienteIDCRMMODELOOBJETO: TFMTBCDField;
    cdsCoeficienteDESCRICAO: TWideStringField;
    sqlCoeficienteItensCODCOLIGADA: TFMTBCDField;
    sqlCoeficienteItensIDCRMCOEFICIENTEITEM: TFMTBCDField;
    sqlCoeficienteItensIDCRMCOEFICIENTE: TFMTBCDField;
    sqlCoeficienteItensANO: TFMTBCDField;
    sqlCoeficienteItensKMINICIAL: TFMTBCDField;
    sqlCoeficienteItensKMFINAL: TFMTBCDField;
    sqlCoeficienteItensCOEFICIENTE: TFMTBCDField;
    dspCoeficienteItens: TDataSetProvider;
    cdsCoeficienteItens: TClientDataSet;
    cdsCoeficienteItensCODCOLIGADA: TFMTBCDField;
    cdsCoeficienteItensIDCRMCOEFICIENTEITEM: TFMTBCDField;
    cdsCoeficienteItensIDCRMCOEFICIENTE: TFMTBCDField;
    cdsCoeficienteItensANO: TFMTBCDField;
    cdsCoeficienteItensKMINICIAL: TFMTBCDField;
    cdsCoeficienteItensKMFINAL: TFMTBCDField;
    cdsCoeficienteItensCOEFICIENTE: TFMTBCDField;
    dtsCoeficienteItens: TDataSource;
    procedure cdsCoeficienteBeforePost(DataSet: TDataSet);
    procedure cdsCoeficienteAfterInsert(DataSet: TDataSet);
    procedure dtsCoeficienteStateChange(Sender: TObject);
    procedure cdsCoeficienteAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure DataModuleCreate(Sender: TObject);
    procedure dspCoeficienteGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure dtsCoeficienteDataChange(Sender: TObject; Field: TField);
    procedure cdsCoeficienteItensAfterInsert(DataSet: TDataSet);
    procedure cdsCoeficienteItensBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmCoeficiente: TdmCoeficiente;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadCoeficiente;

{$R *.dfm}

procedure TdmCoeficiente.cdsCoeficienteAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadCoeficiente <> NIl then
    frmCadCoeficiente.pRefresh;
end;

procedure TdmCoeficiente.cdsCoeficienteAfterInsert(DataSet: TDataSet);
begin
  cdsCoeficienteCODCOLIGADA.Value := fGetColigada;
end;

procedure TdmCoeficiente.cdsCoeficienteBeforePost(DataSet: TDataSet);
begin
  if (cdsCoeficiente.FieldByName('IDCRMCOEFICIENTE').IsNull) then
    cdsCoeficiente.FieldByName('IDCRMCOEFICIENTE').AsInteger := GeraCodigo('IDCRMCOEFICIENTE');
end;

procedure TdmCoeficiente.cdsCoeficienteItensAfterInsert(DataSet: TDataSet);
begin
  cdsCoeficienteItensCODCOLIGADA.AsInteger := cdsCoeficienteCODCOLIGADA.AsInteger;
  cdsCoeficienteItensIDCRMCOEFICIENTE.AsInteger :=   cdsCoeficienteIDCRMCOEFICIENTE.AsInteger
end;

procedure TdmCoeficiente.cdsCoeficienteItensBeforePost(DataSet: TDataSet);
begin
  if (cdsCoeficienteItens.FieldByName('IDCRMCOEFICIENTEITEM').IsNull) then
    cdsCoeficienteItens.FieldByName('IDCRMCOEFICIENTEITEM').AsInteger := GeraCodigo('IDCRMCOEFICIENTEITEM');
end;

procedure TdmCoeficiente.DataModuleCreate(Sender: TObject);
begin
  cdsModeloObjeto.Close;
  sqlModeloObjeto.Params[0].AsInteger := fGetColigada;
  cdsModeloObjeto.Open;
end;

procedure TdmCoeficiente.dspCoeficienteGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMCOEFICIENTE';
end;

procedure TdmCoeficiente.dtsCoeficienteDataChange(Sender: TObject;
  Field: TField);
begin
  cdsCoeficienteItens.Close;
  sqlCoeficienteItens.Params[0].AsInteger := cdsCoeficienteCODCOLIGADA.AsInteger;
  sqlCoeficienteItens.Params[1].AsInteger := cdsCoeficienteIDCRMCOEFICIENTE.AsInteger;
  cdsCoeficienteItens.Open;
end;

procedure TdmCoeficiente.dtsCoeficienteStateChange(Sender: TObject);
begin
  if dtsCoeficiente.State = dsEdit then
    if (frmCadCoeficiente <> nil) then
      frmCadCoeficiente.PageControl1.ActivePageIndex := 1;
end;

end.
