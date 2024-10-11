unit untVisaoCoeficiente;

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
  TfrmVisaoCoeficiente = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMCOEFICIENTE: TcxGridDBColumn;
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
  frmVisaoCoeficiente: TfrmVisaoCoeficiente;

implementation

{$R *.dfm}

uses udmCoeficiente, untCadCoeficiente, untFuncoes, untPrincipal;

procedure TfrmVisaoCoeficiente.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadCoeficiente <> nil then
    frmCadCoeficiente.Close;

  frmVisaoCoeficiente := nil;
  FreeAndNil(dmCoeficiente);
end;

procedure TfrmVisaoCoeficiente.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmCoeficiente, dmCoeficiente);
  cdsPad := dmCoeficiente.cdsCoeficiente;
  sqlPad := dmCoeficiente.sqlCoeficiente;
  Tabela := 'CRMCOEFICIENTE';
end;

procedure TfrmVisaoCoeficiente.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmCoeficiente.cdsCoeficiente.Open;
end;

procedure TfrmVisaoCoeficiente.pAbrirTela;
begin
  if frmCadCoeficiente <> nil then
    frmCadCoeficiente.Show
  else
  begin
    Application.CreateForm(TfrmCadCoeficiente, frmCadCoeficiente);
    frmCadCoeficiente.Show;
  end;
end;

procedure TfrmVisaoCoeficiente.pEditar;
begin
  inherited;

  if (dmCoeficiente.cdsCoeficiente.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmCoeficiente.cdsCoeficiente.State <> dsBrowse then
    frmCadCoeficiente.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoCoeficiente.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmCoeficiente.cdsCoeficiente do
  begin
    Try
      txt := '  DELETE FROM CRMCOEFICIENTE ' +
             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  AND IDCRMCOEFICIENTE = ' + QuotedStr(dmCoeficiente.cdsCoeficienteIDCRMCOEFICIENTE.AsString);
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

procedure TfrmVisaoCoeficiente.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoCoeficiente.pRefresh;
var
  chv :String;
begin
  inherited;

  chv := '';

  with dmCoeficiente.cdsCoeficiente do
  begin
    if Active then
      chv := FieldByName('IDCRMCOEFICIENTE').AsString;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv <> '') then
      Locate('IDCRMCOEFICIENTE', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoCoeficiente.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A10602.Enabled;
  btnEditar.Enabled := frmprincipal.A10603.Enabled;
  btnExcluir.Enabled := frmprincipal.A10604.Enabled;
  Panel1.Enabled := frmprincipal.A10601.Enabled;
end;

end.
