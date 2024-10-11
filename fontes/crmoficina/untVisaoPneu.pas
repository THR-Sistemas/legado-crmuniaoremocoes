unit untVisaoPneu;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  Vcl.ExtCtrls, cxImageComboBox, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxNavigator;

type
  TfrmVisaoPneu = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMPNEU: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROFOGO: TcxGridDBColumn;
    cxGrid1DBTableView1SERIE: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROVIDAS: TcxGridDBColumn;
    cxGrid1DBTableView1KMACUMULADA: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOMARCA: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOTIPO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAODIMENSAO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAODESENHO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOSTATUS: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Procedure pAbrirTela;
  end;

var
  frmVisaoPneu: TfrmVisaoPneu;

implementation

{$R *.dfm}

uses udmPneu, untCadPneu, untFuncoes, untPrincipal;

procedure TfrmVisaoPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadPneu <> nil then
    frmCadPneu.Close;

  frmVisaoPneu := nil;
  FreeAndNil(dmPneu);
end;

procedure TfrmVisaoPneu.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmPneu, dmPneu);
  cdsPad := dmPneu.cdsPneu;
  sqlPad := dmPneu.sqlPneu;
  Tabela := 'CRMPNEU';
end;

procedure TfrmVisaoPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmPneu.cdsPneu.Open;
end;

procedure TfrmVisaoPneu.pAbrirTela;
begin
  if frmCadPneu <> nil then
    frmCadPneu.Show
  else
  begin
    Application.CreateForm(TfrmCadPneu, frmCadPneu);
    frmCadPneu.Show;
  end;
end;

procedure TfrmVisaoPneu.pEditar;
begin
  inherited;

  if (dmPneu.cdsPneu.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmPneu.cdsPneu.State <> dsBrowse then
    frmCadPneu.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoPneu.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmPneu.cdsPneu do
  begin
    Try
      txt := ' DELETE FROM CRMPNEU ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMPNEU = ' + dmPneu.cdsPneuIDCRMPNEU.AsString;
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
    //Delete;
    //if ApplyUpdates(0) > 0 then
    //  raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;

procedure TfrmVisaoPneu.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoPneu.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmPneu.cdsPneu do
  begin
    if Active then
      chv := FieldByName('IDCRMPNEU').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMPNEU', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02402.Enabled;
  btnEditar.Enabled := frmprincipal.A02403.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A02404.Enabled;
  Panel1.Enabled := frmprincipal.A02401.Enabled;
end;

end.
