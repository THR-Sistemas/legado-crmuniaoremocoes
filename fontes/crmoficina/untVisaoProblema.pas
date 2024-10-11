unit untVisaoProblema;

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
  TfrmVisaoProblema = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMPROBLEMA: TcxGridDBColumn;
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
  frmVisaoProblema: TfrmVisaoProblema;

implementation

{$R *.dfm}

uses udmProblema, untCadProblema, untFuncoes, untPrincipal;

procedure TfrmVisaoProblema.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadProblema <> nil then
    frmCadProblema.Close;

  frmVisaoProblema := nil;
  FreeAndNil(dmProblema);
end;

procedure TfrmVisaoProblema.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmProblema, dmProblema);
  cdsPad := dmProblema.cdsProblema;
  sqlPad := dmProblema.sqlProblema;
  Tabela := 'CRMPROBLEMA';
end;

procedure TfrmVisaoProblema.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmProblema.cdsProblema.Open;
end;

procedure TfrmVisaoProblema.pAbrirTela;
begin
  if frmCadProblema <> nil then
    frmCadProblema.Show
  else
  begin
    Application.CreateForm(TfrmCadProblema, frmCadProblema);
    frmCadProblema.Show;
  end;
end;

procedure TfrmVisaoProblema.pEditar;
begin
  inherited;

  if (dmProblema.cdsProblema.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmProblema.cdsProblema.State <> dsBrowse then
    frmCadProblema.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoProblema.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmProblema.cdsProblema do
  begin
    Try
      txt := ' DELETE FROM CRMPROBLEMA ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMPROBLEMA = ' + dmProblema.cdsProblemaIDCRMPROBLEMA.AsString;
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
    //Delete;
    //if ApplyUpdates(0) > 0 then
    //  raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;

procedure TfrmVisaoProblema.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoProblema.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmProblema.cdsProblema do
  begin
    if Active then
      chv := FieldByName('IDCRMPROBLEMA').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMPROBLEMA', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoProblema.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A00502.Enabled;
  btnEditar.Enabled := frmprincipal.A00503.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actProblema.Enabled;
  btnExcluir.Enabled := frmprincipal.A00504.Enabled;
  Panel1.Enabled := frmprincipal.A00501.Enabled;
end;

end.
