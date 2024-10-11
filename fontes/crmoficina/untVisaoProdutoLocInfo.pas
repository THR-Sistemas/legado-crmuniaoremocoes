unit untVisaoProdutoLocInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls;

type
  TfrmVisaoProdutoLocInfo = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDPRD: TcxGridDBColumn;
    cxGrid1DBTableView1IDPRDLOCINFO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1CODLOC: TcxGridDBColumn;
    cxGrid1DBTableView1Nome: TcxGridDBColumn;
    cxGrid1DBTableView1SALDOFISICO2: TcxGridDBColumn;
    cxGrid1DBTableView1SALDFISMIN: TcxGridDBColumn;
    cxGrid1DBTableView1SALDOFISMAX: TcxGridDBColumn;
    cxGrid1DBTableView1PONTOREPOSICAO: TcxGridDBColumn;
    cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1NomeFilial: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pRefresh; override;
    procedure pNovo; override;
    procedure pEditar; override;
  end;

var
  frmVisaoProdutoLocInfo: TfrmVisaoProdutoLocInfo;

implementation

{$R *.dfm}

uses udmProdutoLocInfo, untFuncoes, untPrincipal;

{ TfrmBaseVisaoProdutoLocInfo }

procedure TfrmVisaoProdutoLocInfo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmVisaoProdutoLocInfo := nil;
  dmProdutoLocInfo.Free;
end;

procedure TfrmVisaoProdutoLocInfo.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmProdutoLocInfo, dmProdutoLocInfo);
  cdsPad := dmProdutoLocInfo.cdsPrdLocInfo;
  SqlPad := dmProdutoLocInfo.sqlPrdLocInfo;
  Tabela := 'TPRDLOCINFO';
end;

procedure TfrmVisaoProdutoLocInfo.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnAdicionar.Visible := false;
  btnEditar.Visible := false;
  btnExcluir.Visible := false;
  btnFiltrar.Visible := false;
end;

procedure TfrmVisaoProdutoLocInfo.pEditar;
begin
  inherited;
  // desabilitado
end;

procedure TfrmVisaoProdutoLocInfo.pNovo;
begin
  inherited;
  // desabilitado
end;

procedure TfrmVisaoProdutoLocInfo.pRefresh;
var
  idPrd,idPrdLocInfo :Integer;
begin
  inherited;
  idPrd := -1;
  idPrdLocInfo := -1;
  with dmProdutoLocInfo do
  begin
    if Active then
    begin
      idPrd := cdsPrdLocInfo.FieldByName('IDPRD').AsInteger;
      idPrdLocInfo := cdsPrdLocInfo.FieldByName('IDPRDLOCINFO').AsInteger;
    end;

    cdsPrdLocInfo.Close;
    sqlPrdLocInfo.Params[0].AsInteger := fGetColigada;
    cdsPrdLocInfo.Open;

    if (idPrd > -1) and (idPrdLocInfo > -1) then
      cdsPrdLocInfo.Locate('IDPRD;IDPRDLOCINFO', VarArrayOf([idPrd,idPrdLocInfo]), []);
  end;
  pRegistros;
end;

procedure TfrmVisaoProdutoLocInfo.pSetaDireitos;
begin
  inherited;
  panel1.Enabled := frmprincipal.A00605.Enabled;
end;

end.
