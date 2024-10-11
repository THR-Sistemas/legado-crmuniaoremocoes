unit udmSaldoEstoqueProduto;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmSaldoEstoqueProduto = class(TDataModule)
    dspProduto: TDataSetProvider;
    cdsProduto: TClientDataSet;
    sqlProduto: TSQLDataSet;
    dtsProduto: TDataSource;
    dspSaldo: TDataSetProvider;
    cdsSaldo: TClientDataSet;
    sqlSaldo: TSQLDataSet;
    dtsSaldo: TDataSource;
    sqlProdutoCODIGOPRD: TWideStringField;
    sqlProdutoDESCRICAO: TWideStringField;
    sqlProdutoIDPRD: TFMTBCDField;
    sqlProdutoCODCOLPRD: TFMTBCDField;
    cdsProdutoCODIGOPRD: TWideStringField;
    cdsProdutoDESCRICAO: TWideStringField;
    cdsProdutoIDPRD: TFMTBCDField;
    cdsProdutoCODCOLPRD: TFMTBCDField;
    sqlSaldoSALDOFISICO2: TFMTBCDField;
    sqlSaldoNOME: TWideStringField;
    sqlSaldoCODLOC: TWideStringField;
    cdsSaldoSALDOFISICO2: TFMTBCDField;
    cdsSaldoNOME: TWideStringField;
    cdsSaldoCODLOC: TWideStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmSaldoEstoqueProduto: TdmSaldoEstoqueProduto;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
