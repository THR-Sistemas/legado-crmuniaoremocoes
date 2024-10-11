unit untVisaoTipoCompartimento;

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
  TfrmVisaoTipoCompartimento = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMTIPOCOMPARTIMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1ATIVO: TcxGridDBColumn;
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
  frmVisaoTipoCompartimento: TfrmVisaoTipoCompartimento;

implementation

{$R *.dfm}

uses udmTipoCompartimento, untCadTipoCompartimento, untFuncoes, untPrincipal;

procedure TfrmVisaoTipoCompartimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadTipoCompartimento <> nil then
    frmCadTipoCompartimento.Close;

  frmVisaoTipoCompartimento := nil;
  FreeAndNil(dmTipoCompartimento);
end;

procedure TfrmVisaoTipoCompartimento.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmTipoCompartimento, dmTipoCompartimento);
  cdsPad := dmTipoCompartimento.cdsTipoCompartimento;
  sqlPad := dmTipoCompartimento.sqlTipoCompartimento;
  Tabela := 'CRMTIPOCOMPARTIMENTO';
end;

procedure TfrmVisaoTipoCompartimento.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmTipoCompartimento.cdsTipoCompartimento.Open;
end;

procedure TfrmVisaoTipoCompartimento.pAbrirTela;
begin
  if frmCadTipoCompartimento <> nil then
    frmCadTipoCompartimento.Show
  else
  begin
    Application.CreateForm(TfrmCadTipoCompartimento, frmCadTipoCompartimento);
    frmCadTipoCompartimento.Show;
  end;
end;

procedure TfrmVisaoTipoCompartimento.pEditar;
begin
  inherited;

  if (dmTipoCompartimento.cdsTipoCompartimento.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmTipoCompartimento.cdsTipoCompartimento.State <> dsBrowse then
    frmCadTipoCompartimento.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoTipoCompartimento.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmTipoCompartimento.cdsTipoCompartimento do
  begin
    Try
      txt := ' DELETE FROM CRMTIPOCOMPARTIMENTO ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMTIPOCOMPARTIMENTO = ' + dmTipoCompartimento.cdsTipoCompartimentoIDCRMTIPOCOMPARTIMENTO.AsString;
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

procedure TfrmVisaoTipoCompartimento.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoTipoCompartimento.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmTipoCompartimento.cdsTipoCompartimento do
  begin
    if Active then
      chv := FieldByName('IDCRMTIPOCOMPARTIMENTO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMTIPOCOMPARTIMENTO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoTipoCompartimento.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01402.Enabled;
  btnEditar.Enabled := frmprincipal.A01403.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoCompartimento.Enabled;
  btnExcluir.Enabled := frmprincipal.A01404.Enabled;
  Panel1.Enabled := frmprincipal.A01401.Enabled;
end;

end.
