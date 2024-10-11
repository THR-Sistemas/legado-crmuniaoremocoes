unit untVisaoTipoPneu;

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
  TfrmVisaoTipoPneu = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMTIPOPNEU: TcxGridDBColumn;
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
  frmVisaoTipoPneu: TfrmVisaoTipoPneu;

implementation

{$R *.dfm}

uses udmTipoPneu, untCadTipoPneu, untFuncoes, untPrincipal;

procedure TfrmVisaoTipoPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadTipoPneu <> nil then
    frmCadTipoPneu.Close;

  frmVisaoTipoPneu := nil;
  FreeAndNil(dmTipoPneu);
end;

procedure TfrmVisaoTipoPneu.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmTipoPneu, dmTipoPneu);
  cdsPad := dmTipoPneu.cdsTipoPneu;
  sqlPad := dmTipoPneu.sqlTipoPneu;
  Tabela := 'CRMTIPOPNEU';
end;

procedure TfrmVisaoTipoPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmTipoPneu.cdsTipoPneu.Open;
end;

procedure TfrmVisaoTipoPneu.pAbrirTela;
begin
  if frmCadTipoPneu <> nil then
    frmCadTipoPneu.Show
  else
  begin
    Application.CreateForm(TfrmCadTipoPneu, frmCadTipoPneu);
    frmCadTipoPneu.Show;
  end;
end;

procedure TfrmVisaoTipoPneu.pEditar;
begin
  inherited;

  if (dmTipoPneu.cdsTipoPneu.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmTipoPneu.cdsTipoPneu.State <> dsBrowse then
    frmCadTipoPneu.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoTipoPneu.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmTipoPneu.cdsTipoPneu do
  begin
    Try
      txt := ' DELETE FROM CRMTIPOPNEU ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMTIPOPNEU = ' + dmTipoPneu.cdsTipoPneuIDCRMTIPOPNEU.AsString;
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

procedure TfrmVisaoTipoPneu.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoTipoPneu.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmTipoPneu.cdsTipoPneu do
  begin
    if Active then
      chv := FieldByName('IDCRMTIPOPNEU').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMTIPOPNEU', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoTipoPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01902.Enabled;
  btnEditar.Enabled := frmprincipal.A01903.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A01904.Enabled;
  Panel1.Enabled := frmprincipal.A01901.Enabled;
end;

end.
