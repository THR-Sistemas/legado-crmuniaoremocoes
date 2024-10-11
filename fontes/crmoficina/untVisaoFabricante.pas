unit untVisaoFabricante;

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
  TfrmVisaoFabricante = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1CODFAB: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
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
  frmVisaoFabricante: TfrmVisaoFabricante;

implementation

{$R *.dfm}

uses udmFabricante, untCadFabricante, untFuncoes, untPrincipal;

procedure TfrmVisaoFabricante.btnExcluirClick(Sender: TObject);
begin
  VerificaRelacionamentoExclusao('CRMOBJETO', ['CODCOLIGADA', 'CODFAB'], [dmFabricante.cdsFabricanteCODCOLIGADA.AsString, dmFabricante.cdsFabricanteCODFAB.AsString], [False, True]);

  inherited;
end;

procedure TfrmVisaoFabricante.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadFabricante <> nil then
    frmCadFabricante.Close;

  frmVisaoFabricante := nil;
  FreeAndNil(dmFabricante);
end;

procedure TfrmVisaoFabricante.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmFabricante, dmFabricante);
  cdsPad := dmFabricante.cdsFabricante;
  sqlPad := dmFabricante.sqlFabricante;
  Tabela := 'TFAB';
end;

procedure TfrmVisaoFabricante.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmFabricante.cdsFabricante.Open;
end;

procedure TfrmVisaoFabricante.pAbrirTela;
begin
  if frmCadFabricante <> nil then
    frmCadFabricante.Show
  else
  begin
    Application.CreateForm(TfrmCadFabricante, frmCadFabricante);
    frmCadFabricante.Show;
  end;
end;

procedure TfrmVisaoFabricante.pEditar;
begin
  inherited;

  if (dmFabricante.cdsFabricante.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmFabricante.cdsFabricante.State <> dsBrowse then
    frmCadFabricante.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoFabricante.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmFabricante.cdsFabricante do
  begin
    Try
      txt := ' DELETE FROM TFAB ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND CODFAB = ' + QuotedStr(dmFabricante.cdsFabricanteCODFAB.AsString);
      //
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
    //Delete;
    //if ApplyUpdates(0) > 0 then
    //  raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;

procedure TfrmVisaoFabricante.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoFabricante.pRefresh;
var
  chv :String;
begin
  inherited;

  chv := '';

  with dmFabricante.cdsFabricante do
  begin
    if Active then
      chv := FieldByName('CODFAB').AsString;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv <> '') then
      Locate('CODFAB', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoFabricante.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01502.Enabled;
  btnEditar.Enabled := frmprincipal.A01503.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actFabricante.Enabled;
  btnExcluir.Enabled := frmprincipal.A01504.Enabled;
  Panel1.Enabled := frmprincipal.A01501.Enabled;
end;

end.
