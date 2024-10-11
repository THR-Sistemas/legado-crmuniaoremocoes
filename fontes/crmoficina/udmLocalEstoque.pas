unit udmLocalEstoque;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmLocalEstoque = class(TDataModule)
    dspLocalEstoque: TDataSetProvider;
    cdsLocalEstoque: TClientDataSet;
    sqlLocalEstoque: TSQLDataSet;
    dtsLocalEstoque: TDataSource;
    dspFilial: TDataSetProvider;
    cdsFilial: TClientDataSet;
    sqlFilial: TSQLDataSet;
    dtsFilial: TDataSource;
    cdsLocalEstoqueCODFILIAL: TFMTBCDField;
    cdsLocalEstoqueCODLOC: TWideStringField;
    cdsLocalEstoqueNOME: TWideStringField;
    cdsLocalEstoqueNIVELESTOQUE: TFMTBCDField;
    cdsLocalEstoqueCODCOLIGADA: TFMTBCDField;
    sqlFilialCODFILIAL: TFMTBCDField;
    sqlFilialNOMEFANTASIA: TWideStringField;
    cdsFilialCODFILIAL: TFMTBCDField;
    cdsFilialNOMEFANTASIA: TWideStringField;
    sqlLocalEstoqueCODFILIAL: TFMTBCDField;
    sqlLocalEstoqueCODLOC: TWideStringField;
    sqlLocalEstoqueNOME: TWideStringField;
    sqlLocalEstoqueNIVELESTOQUE: TFMTBCDField;
    sqlLocalEstoqueCODCOLIGADA: TFMTBCDField;
    sqlLocalEstoqueINATIVO: TFMTBCDField;
    cdsLocalEstoqueINATIVO: TFMTBCDField;
    procedure cdsLocalEstoqueBeforePost(DataSet: TDataSet);
    procedure cdsLocalEstoqueAfterInsert(DataSet: TDataSet);
    procedure dtsLocalEstoqueStateChange(Sender: TObject);
    procedure cdsLocalEstoqueAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmLocalEstoque: TdmLocalEstoque;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadLocalEstoque;

{$R *.dfm}

procedure TdmLocalEstoque.cdsLocalEstoqueAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadLocalEstoque <> NIl then
    frmCadLocalEstoque.pRefresh;
end;

procedure TdmLocalEstoque.cdsLocalEstoqueAfterInsert(DataSet: TDataSet);
begin
  cdsLocalEstoqueCODCOLIGADA.Value := fGetColigada;
  cdsLocalEstoqueINATIVO.Value := 0;
end;

procedure TdmLocalEstoque.cdsLocalEstoqueBeforePost(DataSet: TDataSet);
begin
//  if (cdsLocalEstoque.FieldByName('IDCRMLOCALESTOQUE').IsNull) then
//    cdsLocalEstoque.FieldByName('IDCRMLOCALESTOQUE').AsInteger := GeraCodigo('IDCRMLOCALESTOQUE','C');

end;

procedure TdmLocalEstoque.DataModuleCreate(Sender: TObject);
begin
  cdsFilial.Close;
  sqlFilial.Params[0].AsInteger := fGetColigada;
  cdsFilial.Open;
end;

procedure TdmLocalEstoque.dtsLocalEstoqueStateChange(Sender: TObject);
begin
  if dtsLocalEstoque.State = dsEdit then
    if (frmCadLocalEstoque <> nil) then
      frmCadLocalEstoque.PageControl1.ActivePageIndex := 1;
end;

end.
