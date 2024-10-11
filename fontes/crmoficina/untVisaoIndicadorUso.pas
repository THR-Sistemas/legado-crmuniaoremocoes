unit untVisaoIndicadorUso;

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
  TfrmVisaoIndicadorUso = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMINDICADORUSO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1CODUND: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    procedure pSetaDireitos; override;
    procedure pAbrirTela;

  end;

var
  frmVisaoIndicadorUso: TfrmVisaoIndicadorUso;

implementation

{$R *.dfm}

uses udmIndicadorUso, untCadIndicadorUso, untFuncoes, untPrincipal;

procedure TfrmVisaoIndicadorUso.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadIndicadorUso <> nil then
    frmCadIndicadorUso.Close;

  frmVisaoIndicadorUso := nil;
  FreeAndNil(dmIndicadorUso);
end;

procedure TfrmVisaoIndicadorUso.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmIndicadorUso, dmIndicadorUso);
  cdsPad := dmIndicadorUso.cdsIndicadorUso;
  sqlPad := dmIndicadorUso.sqlIndicadorUso;
  Tabela := 'CRMINDICADORUSO';
end;

procedure TfrmVisaoIndicadorUso.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
  dmIndicadorUso.cdsIndicadorUso.Open;
end;

procedure TfrmVisaoIndicadorUso.pAbrirTela;
begin
  if frmCadIndicadorUso <> nil then
    frmCadIndicadorUso.Show
  else
  begin
    Application.CreateForm(TfrmCadIndicadorUso, frmCadIndicadorUso);
    frmCadIndicadorUso.Show;
  end;
end;

procedure TfrmVisaoIndicadorUso.pEditar;
begin
  inherited;

  if (dmIndicadorUso.cdsIndicadorUso.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmIndicadorUso.cdsIndicadorUso.State <> dsBrowse then
    frmCadIndicadorUso.btnCancelarClick(self);
end;

procedure TfrmVisaoIndicadorUso.pExcluir;
var
  txt:string;
begin
  inherited;

  with dmIndicadorUso.cdsIndicadorUso do
  begin
    Try
      txt := ' DELETE FROM CRMINDICADORUSO ' +
             '  WHERE IDCRMINDICADORUSO = ' + IntToStr(dmIndicadorUso.cdsIndicadorUsoIDCRMINDICADORUSO.AsInteger) +
             '    AND CODCOLIGADA = ' + IntToStr(dmIndicadorUso.cdsIndicadorUsoCODCOLIGADA.AsInteger);

      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

procedure TfrmVisaoIndicadorUso.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoIndicadorUso.pRefresh;
var
  chv:integer;
begin
  inherited;
  chv := -1;

  with dmIndicadorUso.cdsIndicadorUso do
  begin
    if Active then
      chv := FieldByName('IDCRMINDICADORUSO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMINDICADORUSO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoIndicadorUso.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A026.Enabled;
  btnEditar.Enabled := frmprincipal.A026.Enabled;
  btnExcluir.Enabled := frmprincipal.A026.Enabled;
  Panel1.Enabled := frmprincipal.A026.Enabled;
end;

end.
