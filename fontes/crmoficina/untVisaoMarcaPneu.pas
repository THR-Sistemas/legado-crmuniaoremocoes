unit untVisaoMarcaPneu;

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
  TfrmVisaoMarcaPneu = class(TfrmBaseVisao)
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1IDCRMMARCAPNEU: TcxGridDBColumn;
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
  frmVisaoMarcaPneu: TfrmVisaoMarcaPneu;

implementation

{$R *.dfm}

uses udmMarcaPneu, untCadMarcaPneu, untFuncoes, untPrincipal;

procedure TfrmVisaoMarcaPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadMarcaPneu <> nil then
    frmCadMarcaPneu.Close;

  frmVisaoMarcaPneu := nil;
  FreeAndNil(dmMarcaPneu);
end;

procedure TfrmVisaoMarcaPneu.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmMarcaPneu, dmMarcaPneu);
  cdsPad := dmMarcaPneu.cdsMarcaPneu;
  sqlPad := dmMarcaPneu.sqlMarcaPneu;
  Tabela := 'CRMMARCAPNEU';
end;

procedure TfrmVisaoMarcaPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmMarcaPneu.cdsMarcaPneu.Open;
end;

procedure TfrmVisaoMarcaPneu.pAbrirTela;
begin
  if frmCadMarcaPneu <> nil then
    frmCadMarcaPneu.Show
  else
  begin
    Application.CreateForm(TfrmCadMarcaPneu, frmCadMarcaPneu);
    frmCadMarcaPneu.Show;
  end;
end;

procedure TfrmVisaoMarcaPneu.pEditar;
begin
  inherited;

  if (dmMarcaPneu.cdsMarcaPneu.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmMarcaPneu.cdsMarcaPneu.State <> dsBrowse then
    frmCadMarcaPneu.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoMarcaPneu.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmMarcaPneu.cdsMarcaPneu do
  begin
    Try
      txt := ' DELETE FROM CRMMARCAPNEU ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMMARCAPNEU = ' + dmMarcaPneu.cdsMarcaPneuIDCRMMARCAPNEU.AsString;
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

procedure TfrmVisaoMarcaPneu.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoMarcaPneu.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmMarcaPneu.cdsMarcaPneu do
  begin
    if Active then
      chv := FieldByName('IDCRMMARCAPNEU').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMMARCAPNEU', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoMarcaPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01802.Enabled;
  btnEditar.Enabled := frmprincipal.A01803.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actMarcaPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A01804.Enabled;
  Panel1.Enabled := frmprincipal.A01801.Enabled;
end;

end.
