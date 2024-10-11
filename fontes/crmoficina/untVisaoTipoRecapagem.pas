unit untVisaoTipoRecapagem;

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
  TfrmVisaoTipoRecapagem = class(TfrmBaseVisao)
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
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
  frmVisaoTipoRecapagem: TfrmVisaoTipoRecapagem;

implementation

{$R *.dfm}

uses udmTipoRecapagem, untCadTipoRecapagem, untFuncoes, untPrincipal;

procedure TfrmVisaoTipoRecapagem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadTipoRecapagem <> nil then
    frmCadTipoRecapagem.Close;

  frmVisaoTipoRecapagem := nil;
  FreeAndNil(dmTipoRecapagem);
end;

procedure TfrmVisaoTipoRecapagem.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmTipoRecapagem, dmTipoRecapagem);
  cdsPad := dmTipoRecapagem.cdsTipoRecapagem;
  sqlPad := dmTipoRecapagem.sqlTipoRecapagem;
  Tabela := 'CRMTIPORECAPAGEM';
end;

procedure TfrmVisaoTipoRecapagem.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmTipoRecapagem.cdsTipoRecapagem.Open;
end;

procedure TfrmVisaoTipoRecapagem.pAbrirTela;
begin
  if frmCadTipoRecapagem <> nil then
    frmCadTipoRecapagem.Show
  else
  begin
    Application.CreateForm(TfrmCadTipoRecapagem, frmCadTipoRecapagem);
    frmCadTipoRecapagem.Show;
  end;
end;

procedure TfrmVisaoTipoRecapagem.pEditar;
begin
  inherited;

  if (dmTipoRecapagem.cdsTipoRecapagem.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmTipoRecapagem.cdsTipoRecapagem.State <> dsBrowse then
    frmCadTipoRecapagem.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoTipoRecapagem.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmTipoRecapagem.cdsTipoRecapagem do
  begin
    Try
      txt := ' DELETE FROM CRMTIPORECAPAGEM ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDTIPORECAPAGEM = ' + dmTipoRecapagem.cdsTipoRecapagemIDTIPORECAPAGEM.AsString;
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
    //Delete;
    //if ApplyUpdates(0) > 0 then
    //  raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;

procedure TfrmVisaoTipoRecapagem.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoTipoRecapagem.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmTipoRecapagem.cdsTipoRecapagem do
  begin
    if Active then
      chv := FieldByName('IDTIPORECAPAGEM').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDTIPORECAPAGEM', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoTipoRecapagem.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A03102.Enabled;
  btnEditar.Enabled := frmprincipal.A03103.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoAvariaPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A03104.Enabled;
  Panel1.Enabled := frmprincipal.A03101.Enabled;
end;

end.
