unit untVisaoCombustivel;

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
  TfrmVisaoCombustivel = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMCOMBUSTIVEL: TcxGridDBColumn;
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
  frmVisaoCombustivel: TfrmVisaoCombustivel;

implementation

{$R *.dfm}

uses udmCombustivel, untCadCombustivel, untFuncoes, untPrincipal;

procedure TfrmVisaoCombustivel.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadCombustivel <> nil then
    frmCadCombustivel.Close;

  frmVisaoCombustivel := nil;
  FreeAndNil(dmCombustivel);
end;

procedure TfrmVisaoCombustivel.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmCombustivel, dmCombustivel);
  cdsPad := dmCombustivel.cdsCombustivel;
  sqlPad := dmCombustivel.sqlCombustivel;
  Tabela := 'CRMCOMBUSTIVEL';
end;

procedure TfrmVisaoCombustivel.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmCombustivel.cdsCombustivel.Open;
end;

procedure TfrmVisaoCombustivel.pAbrirTela;
begin
  if frmCadCombustivel <> nil then
    frmCadCombustivel.Show
  else
  begin
    Application.CreateForm(TfrmCadCombustivel, frmCadCombustivel);
    frmCadCombustivel.Show;
  end;
end;

procedure TfrmVisaoCombustivel.pEditar;
begin
  inherited;

  if (dmCombustivel.cdsCombustivel.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmCombustivel.cdsCombustivel.State <> dsBrowse then
    frmCadCombustivel.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoCombustivel.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmCombustivel.cdsCombustivel do
  begin
    Try
      txt := ' DELETE FROM CRMCOMBUSTIVEL ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMCOMBUSTIVEL = ' + dmCombustivel.cdsCombustivelIDCRMCOMBUSTIVEL.AsString;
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

procedure TfrmVisaoCombustivel.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoCombustivel.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmCombustivel.cdsCombustivel do
  begin
    if Active then
      chv := FieldByName('IDCRMCOMBUSTIVEL').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMCOMBUSTIVEL', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoCombustivel.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01702.Enabled;
  btnEditar.Enabled := frmprincipal.A01703.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actCombustivel.Enabled;
  btnExcluir.Enabled := frmprincipal.A01704.Enabled;
  Panel1.Enabled := frmprincipal.A01701.Enabled;
end;

end.
