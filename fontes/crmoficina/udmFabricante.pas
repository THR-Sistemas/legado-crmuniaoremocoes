unit udmFabricante;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider, Forms, Messages, Windows;

type
  TdmFabricante = class(TDataModule)
    dspFabricante: TDataSetProvider;
    cdsFabricante: TClientDataSet;
    sqlFabricante: TSQLDataSet;
    dtsFabricante: TDataSource;
    sqlFabricanteCODCOLIGADA: TFMTBCDField;
    sqlFabricanteCODFAB: TWideStringField;
    sqlFabricanteNOME: TWideStringField;
    cdsFabricanteCODCOLIGADA: TFMTBCDField;
    cdsFabricanteCODFAB: TWideStringField;
    cdsFabricanteNOME: TWideStringField;
    procedure cdsFabricanteBeforePost(DataSet: TDataSet);
    procedure cdsFabricanteAfterInsert(DataSet: TDataSet);
    procedure dtsFabricanteStateChange(Sender: TObject);
    procedure cdsFabricanteAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmFabricante: TdmFabricante;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadFabricante;

{$R *.dfm}

procedure TdmFabricante.cdsFabricanteAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadFabricante <> NIl then
    frmCadFabricante.pRefresh;
end;

procedure TdmFabricante.cdsFabricanteAfterInsert(DataSet: TDataSet);
begin
  cdsFabricanteCODCOLIGADA.Value := fGetColigada;
end;

procedure TdmFabricante.cdsFabricanteBeforePost(DataSet: TDataSet);
begin
//  if (cdsFabricante.FieldByName('IDCRMFABRICANTE').IsNull) then
//    cdsFabricante.FieldByName('IDCRMFABRICANTE').AsInteger := GeraCodigo('IDCRMFABRICANTE');
end;

procedure TdmFabricante.dtsFabricanteStateChange(Sender: TObject);
begin
  if dtsFabricante.State = dsEdit then
    if (frmCadFabricante <> nil) then
      frmCadFabricante.PageControl1.ActivePageIndex := 1;
end;

end.
