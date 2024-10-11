unit untVisaoMotivo;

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
  TfrmVisaoMotivo = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDCRMMOTIVO: TcxGridDBColumn;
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
  frmVisaoMotivo: TfrmVisaoMotivo;

implementation

{$R *.dfm}

uses udmMotivo, untCadMotivo, untFuncoes, untPrincipal;

procedure TfrmVisaoMotivo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadMotivo <> nil then
    frmCadMotivo.Close;

  frmVisaoMotivo := nil;
  FreeAndNil(dmMotivo);
end;

procedure TfrmVisaoMotivo.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmMotivo, dmMotivo);
  cdsPad := dmMotivo.cdsMotivo;
  sqlPad := dmMotivo.sqlMotivo;
  Tabela := 'CRMMOTIVO';
end;

procedure TfrmVisaoMotivo.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmMotivo.cdsMotivo.Open;
end;

procedure TfrmVisaoMotivo.pAbrirTela;
begin
  if frmCadMotivo <> nil then
    frmCadMotivo.Show
  else
  begin
    Application.CreateForm(TfrmCadMotivo, frmCadMotivo);
    frmCadMotivo.Show;
  end;
end;

procedure TfrmVisaoMotivo.pEditar;
begin
  inherited;

  if (dmMotivo.cdsMotivo.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmMotivo.cdsMotivo.State <> dsBrowse then
    frmCadMotivo.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoMotivo.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmMotivo.cdsMotivo do
  begin
    Try
      txt := ' DELETE FROM CRMMOTIVO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMMOTIVO = ' + dmMotivo.cdsMotivoIDCRMMOTIVO.AsString;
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

procedure TfrmVisaoMotivo.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoMotivo.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmMotivo.cdsMotivo do
  begin
    if Active then
      chv := FieldByName('IDCRMMOTIVO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMMOTIVO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoMotivo.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02802.Enabled;
  btnEditar.Enabled := frmprincipal.A02803.Enabled;
  btnExcluir.Enabled := frmprincipal.A02804.Enabled;
  Panel1.Enabled := frmprincipal.A02801.Enabled;
end;

end.
