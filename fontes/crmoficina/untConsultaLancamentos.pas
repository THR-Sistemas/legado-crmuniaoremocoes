unit untConsultaLancamentos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, cxGraphics, cxControls,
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
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ExtCtrls, JvExExtCtrls,
  JvSplitter, Vcl.StdCtrls, Vcl.ComCtrls, dxGDIPlusClasses, JvExControls,
  JvXPCore, JvXPButtons;

type
  TfrmConsultaLancamentos = class(TfrmBase)
    pfundo: TPanel;
    Label1: TLabel;
    pFinanceiro: TPanel;
    pFolha: TPanel;
    Label2: TLabel;
    JvSplitter1: TJvSplitter;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGrid1DBTableView1DATAINTEGRACAO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOINTEGRACAO: TcxGridDBColumn;
    cxGrid1DBTableView1NUMERODOCUMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAVENCIMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORORIGINAL: TcxGridDBColumn;
    Panel1: TPanel;
    btSair: TJvXPButton;
    cxGridDBTableView1VALORORIGINAL: TcxGridDBColumn;
    cxGridDBTableView1NROPARCELAS: TcxGridDBColumn;
    cxGridDBTableView1DTEMPRESTIMO: TcxGridDBColumn;
    cxGridDBTableView1NOME: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConsultaLancamentos: TfrmConsultaLancamentos;

implementation

uses udmOrdemServico;

{$R *.dfm}

procedure TfrmConsultaLancamentos.btSairClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmConsultaLancamentos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmConsultaLancamentos := nil;
  Action := caFree;
end;

end.
