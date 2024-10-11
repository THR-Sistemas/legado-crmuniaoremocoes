unit untVisaoFuncao;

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
  TfrmVisaoFuncao = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDCRMFUNCAO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGO: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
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
  frmVisaoFuncao: TfrmVisaoFuncao;

implementation

{$R *.dfm}

uses udmFuncao, untCadFuncao, untFuncoes, untPrincipal;

procedure TfrmVisaoFuncao.btnExcluirClick(Sender: TObject);
begin
  VerificaRelacionamentoExclusao('CRMMAODEOBRA', ['IDCRMFUNCAO'], [dmFuncao.cdsFuncaoIDCRMFUNCAO.AsString], [False]);

  inherited;
end;

procedure TfrmVisaoFuncao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadFuncao <> nil then
    frmCadFuncao.Close;

  frmVisaoFuncao := nil;
  FreeAndNil(dmFuncao);
end;

procedure TfrmVisaoFuncao.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmFuncao, dmFuncao);
  cdsPad := dmFuncao.cdsFuncao;
  sqlPad := dmFuncao.sqlFuncao;
  Tabela := 'CRMFUNCAO';
end;

procedure TfrmVisaoFuncao.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmFuncao.cdsFuncao.Open;
end;

procedure TfrmVisaoFuncao.pAbrirTela;
begin
  if frmCadFuncao <> nil then
    frmCadFuncao.Show
  else
  begin
    Application.CreateForm(TfrmCadFuncao, frmCadFuncao);
    frmCadFuncao.Show;
  end;
end;

procedure TfrmVisaoFuncao.pEditar;
begin
  inherited;

  if (dmFuncao.cdsFuncao.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmFuncao.cdsFuncao.State <> dsBrowse then
    frmCadFuncao.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoFuncao.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmFuncao.cdsFuncao do
  begin
    Try
      txt := ' DELETE FROM CRMFUNCAO ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMFUNCAO = ' + dmFuncao.cdsFuncaoIDCRMFUNCAO.AsString;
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

procedure TfrmVisaoFuncao.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoFuncao.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmFuncao.cdsFuncao do
  begin
    if Active then
      chv := FieldByName('IDCRMFUNCAO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMFUNCAO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoFuncao.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A00902.Enabled;
  btnEditar.Enabled := frmprincipal.A00903.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actFuncao.Enabled;
  btnExcluir.Enabled := frmprincipal.A00904.Enabled;
  Panel1.Enabled := frmprincipal.A00901.Enabled;
end;

end.
