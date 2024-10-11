unit untVisaoDimensaoPneu;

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
  TfrmVisaoDimensaoPneu = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMDIMENSAOPNEU: TcxGridDBColumn;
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
  frmVisaoDimensaoPneu: TfrmVisaoDimensaoPneu;

implementation

{$R *.dfm}

uses udmDimensaoPneu, untCadDimensaoPneu, untFuncoes, untPrincipal;

procedure TfrmVisaoDimensaoPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadDimensaoPneu <> nil then
    frmCadDimensaoPneu.Close;

  frmVisaoDimensaoPneu := nil;
  FreeAndNil(dmDimensaoPneu);
end;

procedure TfrmVisaoDimensaoPneu.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmDimensaoPneu, dmDimensaoPneu);
  cdsPad := dmDimensaoPneu.cdsDimensaoPneu;
  sqlPad := dmDimensaoPneu.sqlDimensaoPneu;
  Tabela := 'CRMDIMENSAOPNEU';
end;

procedure TfrmVisaoDimensaoPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmDimensaoPneu.cdsDimensaoPneu.Open;
end;

procedure TfrmVisaoDimensaoPneu.pAbrirTela;
begin
  if frmCadDimensaoPneu <> nil then
    frmCadDimensaoPneu.Show
  else
  begin
    Application.CreateForm(TfrmCadDimensaoPneu, frmCadDimensaoPneu);
    frmCadDimensaoPneu.Show;
  end;
end;

procedure TfrmVisaoDimensaoPneu.pEditar;
begin
  inherited;

  if (dmDimensaoPneu.cdsDimensaoPneu.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmDimensaoPneu.cdsDimensaoPneu.State <> dsBrowse then
    frmCadDimensaoPneu.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoDimensaoPneu.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmDimensaoPneu.cdsDimensaoPneu do
  begin
    Try
      txt := ' DELETE FROM CRMDIMENSAOPNEU ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMDIMENSAOPNEU = ' + dmDimensaoPneu.cdsDimensaoPneuIDCRMDIMENSAOPNEU.AsString;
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

procedure TfrmVisaoDimensaoPneu.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoDimensaoPneu.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmDimensaoPneu.cdsDimensaoPneu do
  begin
    if Active then
      chv := FieldByName('IDCRMDIMENSAOPNEU').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMDIMENSAOPNEU', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoDimensaoPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02102.Enabled;
  btnEditar.Enabled := frmprincipal.A02103.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actDimensaoPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A02104.Enabled;
  Panel1.Enabled := frmprincipal.A02101.Enabled;
end;

end.
