unit untVisaoDesenhoPneu;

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
  TfrmVisaoDesenhoPneu = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMDESENHOPNEU: TcxGridDBColumn;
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
  frmVisaoDesenhoPneu: TfrmVisaoDesenhoPneu;

implementation

{$R *.dfm}

uses udmDesenhoPneu, untCadDesenhoPneu, untFuncoes, untPrincipal;

procedure TfrmVisaoDesenhoPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadDesenhoPneu <> nil then
    frmCadDesenhoPneu.Close;

  frmVisaoDesenhoPneu := nil;
  FreeAndNil(dmDesenhoPneu);
end;

procedure TfrmVisaoDesenhoPneu.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmDesenhoPneu, dmDesenhoPneu);
  cdsPad := dmDesenhoPneu.cdsDesenhoPneu;
  sqlPad := dmDesenhoPneu.sqlDesenhoPneu;
  Tabela := 'CRMDESENHOPNEU';
end;

procedure TfrmVisaoDesenhoPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmDesenhoPneu.cdsDesenhoPneu.Open;
end;

procedure TfrmVisaoDesenhoPneu.pAbrirTela;
begin
  if frmCadDesenhoPneu <> nil then
    frmCadDesenhoPneu.Show
  else
  begin
    Application.CreateForm(TfrmCadDesenhoPneu, frmCadDesenhoPneu);
    frmCadDesenhoPneu.Show;
  end;
end;

procedure TfrmVisaoDesenhoPneu.pEditar;
begin
  inherited;

  if (dmDesenhoPneu.cdsDesenhoPneu.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmDesenhoPneu.cdsDesenhoPneu.State <> dsBrowse then
    frmCadDesenhoPneu.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoDesenhoPneu.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmDesenhoPneu.cdsDesenhoPneu do
  begin
    Try
      txt := ' DELETE FROM CRMDESENHOPNEU ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMDESENHOPNEU = ' + dmDesenhoPneu.cdsDesenhoPneuIDCRMDESENHOPNEU.AsString;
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

procedure TfrmVisaoDesenhoPneu.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoDesenhoPneu.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmDesenhoPneu.cdsDesenhoPneu do
  begin
    if Active then
      chv := FieldByName('IDCRMDESENHOPNEU').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMDESENHOPNEU', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoDesenhoPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02202.Enabled;
  btnEditar.Enabled := frmprincipal.A02203.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actDesenhoPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A02204.Enabled;
  Panel1.Enabled := frmprincipal.A02201.Enabled;
end;

end.
