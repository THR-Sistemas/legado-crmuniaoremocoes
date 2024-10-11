unit untVisaoSaldoEstoqueProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls;

type
  TfrmVisaoSaldoEstoqueProduto = class(TForm)
    Panel2: TPanel;
    Label4: TLabel;
    pnlTrabalho: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    Panel1: TPanel;
    Label32: TLabel;
    dbedt_CODIGOPRD: TDBEdit;
    dbedt_DESCRICAO: TDBEdit;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    btnCancelar: TJvXPButton;
    btnConfirmar: TJvXPButton;
    procedure CarregaItem(Coligada: Integer; IdPrd: Integer);
    procedure CarregaSaldo(Coligada: Integer; Filial: Integer; IdPrd: Integer; Local: String);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    p_Coligada, p_Filial, p_IdPrd: Integer;
    p_LocalEstoque: String;
  end;

var
  frmVisaoSaldoEstoqueProduto: TfrmVisaoSaldoEstoqueProduto;

implementation

{$R *.dfm}

uses udmSaldoEstoqueProduto, untCadOrdemServicoProduto, udmOrdemServico;

{ TfrmVisaoSaldoEstoqueProduto }

procedure TfrmVisaoSaldoEstoqueProduto.btnCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmVisaoSaldoEstoqueProduto.btnConfirmarClick(Sender: TObject);
begin
  if frmCadOrdemServicoProduto <> Nil then
  begin
    dmOrdemServico.cdsOSProdutoCODLOC.AsString := dmSaldoEstoqueProduto.cdsSaldoCODLOC.AsString;
    frmCadOrdemServicoProduto.dbedt_CODLOCExit(frmCadOrdemServicoProduto.dbedt_CODLOC);
    btnCancelarClick(Nil);
  end;
end;

procedure TfrmVisaoSaldoEstoqueProduto.CarregaItem(Coligada, IdPrd: Integer);
begin
  with dmSaldoEstoqueProduto do
  begin
    cdsProduto.Close;
    sqlProduto.Params[0].AsInteger := p_Coligada;
    sqlProduto.Params[1].AsInteger := p_IdPrd;
    cdsProduto.Open;
  end;
end;

procedure TfrmVisaoSaldoEstoqueProduto.CarregaSaldo(Coligada, Filial,
  IdPrd: Integer; Local: String);
begin
  with dmSaldoEstoqueProduto do
  begin
    cdsSaldo.Close;
    sqlSaldo.CommandText := ' SELECT A.SALDOFISICO2, ' +
                            '        UPPER(B.NOME) NOME, ' +
                            '        A.CODLOC ' +
                            '   FROM TPRDLOC A, TLOC B ' +
                            '  WHERE A.CODCOLIGADA = ' + IntToStr(p_Coligada) +
                            '    AND B.CODFILIAL = ' + IntToStr(p_Filial) +
                            '    AND A.IDPRD = ' + IntToStr(p_IdPrd) +
                            '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                            '    AND A.CODLOC = B.CODLOC ' +
                            '    AND A.CODFILIAL = B.CODFILIAL ';

    if Trim(p_LocalEstoque) <> '' then
      sqlSaldo.CommandText := sqlSaldo.CommandText + '    AND A.CODLOC = ' + QuotedStr(p_LocalEstoque);

    sqlSaldo.CommandText := sqlSaldo.CommandText + ' ORDER BY A.SALDOFISICO2 DESC ';
    cdsSaldo.Open;
  end;
end;

procedure TfrmVisaoSaldoEstoqueProduto.cxGrid1DBTableView1DblClick(
  Sender: TObject);
begin
  btnConfirmarClick(Nil);
end;

procedure TfrmVisaoSaldoEstoqueProduto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmVisaoSaldoEstoqueProduto := Nil;
  Action := caFree;

  FreeAndNil(dmSaldoEstoqueProduto);
end;

procedure TfrmVisaoSaldoEstoqueProduto.FormCreate(Sender: TObject);
begin
  Application.CreateForm(TdmSaldoEstoqueProduto, dmSaldoEstoqueProduto);
end;

procedure TfrmVisaoSaldoEstoqueProduto.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    btnCancelarClick(Nil)
end;

procedure TfrmVisaoSaldoEstoqueProduto.FormShow(Sender: TObject);
begin
  CarregaItem(p_Coligada, p_IdPrd);
  CarregaSaldo(p_Coligada, p_Filial, p_IdPrd, p_LocalEstoque);
end;

end.


