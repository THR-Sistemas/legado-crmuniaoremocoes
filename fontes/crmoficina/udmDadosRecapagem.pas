unit udmDadosRecapagem;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient;

type
  TdmDadosRecapagem = class(TDataModule)
    qryTipoRecapagem: TSQLQuery;
    qryTipoRecapagemIDTIPORECAPAGEM: TFMTBCDField;
    qryTipoRecapagemDESCRICAO: TWideStringField;
    dtsTipoRecapagem: TDataSource;
    cdsDados: TClientDataSet;
    cdsDadosIDTIPORECAPAGEM: TIntegerField;
    dtsDados: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDadosRecapagem: TdmDadosRecapagem;

implementation

uses udmPrincipal;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmDadosRecapagem.DataModuleCreate(Sender: TObject);
begin
  cdsDados.CreateDataSet;
end;

end.
