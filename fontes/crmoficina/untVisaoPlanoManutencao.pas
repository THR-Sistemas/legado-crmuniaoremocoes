unit untVisaoPlanoManutencao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  Vcl.ExtCtrls, cxImageComboBox, Vcl.ImgList, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxNavigator, Vcl.Menus;

type
  TfrmVisaoPlanoManutencao = class(TfrmBaseVisao)
    ImageList1: TImageList;
    popClonagem: TPopupMenu;
    ClonarPlanoparaoutraFilial1: TMenuItem;
    ClonarPlanoTipoObjeto1: TMenuItem;
    ClonarPlanoModeloObjeto1: TMenuItem;
    cxGrid1DBTableView1IDCRMPLANOMANUTENCAO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1ATIVO: TcxGridDBColumn;
    cxGrid1DBTableView1LIMITEPLANO: TcxGridDBColumn;
    cxGrid1DBTableView1TOLERANCIA: TcxGridDBColumn;
    cxGrid1DBTableView1MODELOBJETO: TcxGridDBColumn;
    cxGrid1DBTableView1TIPOOBJETO: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ClonarPlanoparaoutraFilial1Click(Sender: TObject);
    procedure ClonarPlanoTipoObjeto1Click(Sender: TObject);
    procedure ClonarPlanoModeloObjeto1Click(Sender: TObject);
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
  frmVisaoPlanoManutencao: TfrmVisaoPlanoManutencao;

implementation

{$R *.dfm}

uses udmPlanoManutencao, untCadPlanoManutencao, untFuncoes, untPrincipal,
  untClonagemPlanoManutencao;

procedure TfrmVisaoPlanoManutencao.ClonarPlanoModeloObjeto1Click(
  Sender: TObject);
begin
  Application.CreateForm(tfrmClonagemPlanoManutencao, frmClonagemPlanoManutencao);
  frmClonagemPlanoManutencao.Tipo := 'MODELO';
  frmClonagemPlanoManutencao.ShowModal;

end;

procedure TfrmVisaoPlanoManutencao.ClonarPlanoparaoutraFilial1Click(
  Sender: TObject);
begin
  Application.CreateForm(tfrmClonagemPlanoManutencao, frmClonagemPlanoManutencao);
  frmClonagemPlanoManutencao.Tipo := 'FILIAL';
  frmClonagemPlanoManutencao.ShowModal;

end;

procedure TfrmVisaoPlanoManutencao.ClonarPlanoTipoObjeto1Click(Sender: TObject);
begin
  Application.CreateForm(tfrmClonagemPlanoManutencao, frmClonagemPlanoManutencao);
  frmClonagemPlanoManutencao.Tipo := 'TIPO';
  frmClonagemPlanoManutencao.ShowModal;

end;

procedure TfrmVisaoPlanoManutencao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadPlanoManutencao <> nil then
    frmCadPlanoManutencao.Close;

  frmVisaoPlanoManutencao := nil;
  FreeAndNil(dmPlanoManutencao);
end;

procedure TfrmVisaoPlanoManutencao.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmPlanoManutencao, dmPlanoManutencao);
  cdsPad := dmPlanoManutencao.cdsPlanoManutencao;
  sqlPad := dmPlanoManutencao.sqlPlanoManutencao;
  Tabela := 'CRMPLANOMANUTENCAO';
end;

procedure TfrmVisaoPlanoManutencao.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmPlanoManutencao.cdsPlanoManutencao.Open;
end;

procedure TfrmVisaoPlanoManutencao.pAbrirTela;
begin
  if frmCadPlanoManutencao <> nil then
    frmCadPlanoManutencao.Show
  else
  begin
    Application.CreateForm(TfrmCadPlanoManutencao, frmCadPlanoManutencao);
    frmCadPlanoManutencao.Show;
  end;
end;

procedure TfrmVisaoPlanoManutencao.pEditar;
begin
  inherited;

  if (dmPlanoManutencao.cdsPlanoManutencao.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmPlanoManutencao.cdsPlanoManutencao.State <> dsBrowse then
    frmCadPlanoManutencao.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoPlanoManutencao.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmPlanoManutencao.cdsPlanoManutencao do
  begin
    Try
      txt := ' DELETE FROM CRMPLANOMANUTENCAO ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMPLANOMANUTENCAO = ' + dmPlanoManutencao.cdsPlanoManutencaoIDCRMPLANOMANUTENCAO.AsString;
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

procedure TfrmVisaoPlanoManutencao.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoPlanoManutencao.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmPlanoManutencao.cdsPlanoManutencao do
  begin
    if Active then
      chv := FieldByName('IDCRMPLANOMANUTENCAO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMPLANOMANUTENCAO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoPlanoManutencao.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01602.Enabled;
  btnEditar.Enabled := frmprincipal.A01603.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actPlanoManutencao.Enabled;
  btnExcluir.Enabled := frmprincipal.A01604.Enabled;
  Panel1.Enabled := frmprincipal.A01601.Enabled;
end;

end.
