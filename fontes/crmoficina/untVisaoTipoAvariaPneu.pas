unit untVisaoTipoAvariaPneu;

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
  TfrmVisaoTipoAvariaPneu = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMAVARIAPNEU: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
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
  frmVisaoTipoAvariaPneu: TfrmVisaoTipoAvariaPneu;

implementation

{$R *.dfm}

uses udmTipoAvariaPneu, untCadTipoAvariaPneu, untFuncoes, untPrincipal;

procedure TfrmVisaoTipoAvariaPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadTipoAvariaPneu <> nil then
    frmCadTipoAvariaPneu.Close;

  frmVisaoTipoAvariaPneu := nil;
  FreeAndNil(dmTipoAvariaPneu);
end;

procedure TfrmVisaoTipoAvariaPneu.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmTipoAvariaPneu, dmTipoAvariaPneu);
  cdsPad := dmTipoAvariaPneu.cdsTipoAvariaPneu;
  sqlPad := dmTipoAvariaPneu.sqlTipoAvariaPneu;
  Tabela := 'CRMAVARIAPNEU';
end;

procedure TfrmVisaoTipoAvariaPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmTipoAvariaPneu.cdsTipoAvariaPneu.Open;
end;

procedure TfrmVisaoTipoAvariaPneu.pAbrirTela;
begin
  if frmCadTipoAvariaPneu <> nil then
    frmCadTipoAvariaPneu.Show
  else
  begin
    Application.CreateForm(TfrmCadTipoAvariaPneu, frmCadTipoAvariaPneu);
    frmCadTipoAvariaPneu.Show;
  end;
end;

procedure TfrmVisaoTipoAvariaPneu.pEditar;
begin
  inherited;

  if (dmTipoAvariaPneu.cdsTipoAvariaPneu.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmTipoAvariaPneu.cdsTipoAvariaPneu.State <> dsBrowse then
    frmCadTipoAvariaPneu.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoTipoAvariaPneu.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmTipoAvariaPneu.cdsTipoAvariaPneu do
  begin
    Try
      txt := ' DELETE FROM CRMAVARIAPNEU ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMAVARIAPNEU = ' + dmTipoAvariaPneu.cdsTipoAvariaPneuIDCRMAVARIAPNEU.AsString;
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
    //Delete;
    //if ApplyUpdates(0) > 0 then
    //  raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;

procedure TfrmVisaoTipoAvariaPneu.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoTipoAvariaPneu.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmTipoAvariaPneu.cdsTipoAvariaPneu do
  begin
    if Active then
      chv := FieldByName('IDCRMAVARIAPNEU').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMAVARIAPNEU', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoTipoAvariaPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02302.Enabled;
  btnEditar.Enabled := frmprincipal.A02303.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoAvariaPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A02304.Enabled;
  Panel1.Enabled := frmprincipal.A02301.Enabled;
end;

end.
