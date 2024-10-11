unit untVisaoTipoDespesa;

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
  TfrmVisaoTipoDespesa = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDCRMTIPODESPESA: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1CODTB1FLX: TcxGridDBColumn;
    cxGrid1DBTableView1PLANOFINANCEIRO: TcxGridDBColumn;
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
  frmVisaoTipoDespesa: TfrmVisaoTipoDespesa;

implementation

{$R *.dfm}

uses udmTipoDespesa, untFuncoes, untPrincipal, untCadTipoDespesa;

procedure TfrmVisaoTipoDespesa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadTipoDespesa <> nil then
    frmCadTipoDespesa.Close;

  frmVisaoTipoDespesa := nil;
  FreeAndNil(dmTipoDespesa);
end;

procedure TfrmVisaoTipoDespesa.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmTipoDespesa, dmTipoDespesa);
  cdsPad := dmTipoDespesa.cdsTipoDespesa;
  sqlPad := dmTipoDespesa.sqlTipoDespesa;
  Tabela := 'CRMTIPODESPESA';
end;

procedure TfrmVisaoTipoDespesa.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmTipoDespesa.cdsTipoDespesa.Open;
end;

procedure TfrmVisaoTipoDespesa.pAbrirTela;
begin
  if frmCadTipoDespesa <> nil then
    frmCadTipoDespesa.Show
  else
  begin
    Application.CreateForm(TfrmCadTipoDespesa, frmCadTipoDespesa);
    frmCadTipoDespesa.Show;
  end;
end;

procedure TfrmVisaoTipoDespesa.pEditar;
begin
  inherited;

  if (dmTipoDespesa.cdsTipoDespesa.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmTipoDespesa.cdsTipoDespesa.State <> dsBrowse then
    frmCadTipoDespesa.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoTipoDespesa.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmTipoDespesa.cdsTipoDespesa do
  begin
    Try
      txt := ' DELETE FROM CRMTIPODESPESA ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMTIPODESPESA = ' + dmTipoDespesa.cdsTipoDespesaIDCRMTIPODESPESA.AsString;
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

procedure TfrmVisaoTipoDespesa.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoTipoDespesa.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmTipoDespesa.cdsTipoDespesa do
  begin
    if Active then
      chv := FieldByName('IDCRMTIPODESPESA').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMTIPODESPESA', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoTipoDespesa.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A03002.Enabled;
  btnEditar.Enabled := frmprincipal.A03003.Enabled;
  btnExcluir.Enabled := frmprincipal.A03004.Enabled;
  Panel1.Enabled := frmprincipal.A03001.Enabled;
end;

end.
