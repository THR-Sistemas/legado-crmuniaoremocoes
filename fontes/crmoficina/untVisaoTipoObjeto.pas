unit untVisaoTipoObjeto;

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
  TfrmVisaoTipoObjeto = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMTIPOOBJETO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1ATIVO: TcxGridDBColumn;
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
  frmVisaoTipoObjeto: TfrmVisaoTipoObjeto;

implementation

{$R *.dfm}

uses udmTipoObjeto, untCadTipoObjeto, untFuncoes, untPrincipal;

procedure TfrmVisaoTipoObjeto.btnExcluirClick(Sender: TObject);
begin
  VerificaRelacionamentoExclusao('CRMOBJETO', ['IDCRMTIPOOBJETO'], [dmTipoObjeto.cdsTipoObjetoIDCRMTIPOOBJETO.AsString], [False]);
  VerificaRelacionamentoExclusao('CRMPLANOMANUTENCAO', ['IDCRMTIPOOBJETO'], [dmTipoObjeto.cdsTipoObjetoIDCRMTIPOOBJETO.AsString], [False]);

  inherited;
end;

procedure TfrmVisaoTipoObjeto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadTipoObjeto <> nil then
    frmCadTipoObjeto.Close;

  frmVisaoTipoObjeto := nil;
  FreeAndNil(dmTipoObjeto);
end;

procedure TfrmVisaoTipoObjeto.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmTipoObjeto, dmTipoObjeto);
  cdsPad := dmTipoObjeto.cdsTipoObjeto;
  sqlPad := dmTipoObjeto.sqlTipoObjeto;
  Tabela := 'CRMTIPOOBJETO';
end;

procedure TfrmVisaoTipoObjeto.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmTipoObjeto.cdsTipoObjeto.Open;
end;

procedure TfrmVisaoTipoObjeto.pAbrirTela;
begin
  if frmCadTipoObjeto <> nil then
    frmCadTipoObjeto.Show
  else
  begin
    Application.CreateForm(TfrmCadTipoObjeto, frmCadTipoObjeto);
    frmCadTipoObjeto.Show;
  end;
end;

procedure TfrmVisaoTipoObjeto.pEditar;
begin
  inherited;

  if (dmTipoObjeto.cdsTipoObjeto.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmTipoObjeto.cdsTipoObjeto.State <> dsBrowse then
    frmCadTipoObjeto.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoTipoObjeto.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmTipoObjeto.cdsTipoObjeto do
  begin
    Try
      txt := ' DELETE FROM CRMTIPOOBJETO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMTIPOOBJETO = ' + dmTipoObjeto.cdsTipoObjetoIDCRMTIPOOBJETO.AsString;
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

procedure TfrmVisaoTipoObjeto.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoTipoObjeto.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmTipoObjeto.cdsTipoObjeto do
  begin
    if Active then
      chv := FieldByName('IDCRMTIPOOBJETO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMTIPOOBJETO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoTipoObjeto.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A00702.Enabled;
  btnEditar.Enabled := frmprincipal.A00703.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoObjeto.Enabled;
  btnExcluir.Enabled := frmprincipal.A00704.Enabled;
  Panel1.Enabled := frmprincipal.A00701.Enabled;
end;

end.
