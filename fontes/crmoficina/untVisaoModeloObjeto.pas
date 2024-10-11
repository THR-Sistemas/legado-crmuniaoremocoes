unit untVisaoModeloObjeto;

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
  TfrmVisaoModeloObjeto = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMMODELOOBJETO: TcxGridDBColumn;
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
  frmVisaoModeloObjeto: TfrmVisaoModeloObjeto;

implementation

{$R *.dfm}

uses udmModeloObjeto, untCadModeloObjeto, untFuncoes, untPrincipal;

procedure TfrmVisaoModeloObjeto.btnExcluirClick(Sender: TObject);
begin
  VerificaRelacionamentoExclusao('CRMOBJETO', ['IDCRMMODELOOBJETO'], [dmModeloObjeto.cdsModeloObjetoIDCRMMODELOOBJETO.AsString], [False]);
  VerificaRelacionamentoExclusao('CRMPLANOMANUTENCAO', ['IDCRMMODELOOBJETO'], [dmModeloObjeto.cdsModeloObjetoIDCRMMODELOOBJETO.AsString], [False]);

  inherited;
end;

procedure TfrmVisaoModeloObjeto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadModeloObjeto <> nil then
    frmCadModeloObjeto.Close;

  frmVisaoModeloObjeto := nil;
  FreeAndNil(dmModeloObjeto);
end;

procedure TfrmVisaoModeloObjeto.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmModeloObjeto, dmModeloObjeto);
  cdsPad := dmModeloObjeto.cdsModeloObjeto;
  sqlPad := dmModeloObjeto.sqlModeloObjeto;
  Tabela := 'CRMMODELOOBJETO';
end;

procedure TfrmVisaoModeloObjeto.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmModeloObjeto.cdsModeloObjeto.Open;
end;

procedure TfrmVisaoModeloObjeto.pAbrirTela;
begin
  if frmCadModeloObjeto <> nil then
    frmCadModeloObjeto.Show
  else
  begin
    Application.CreateForm(TfrmCadModeloObjeto, frmCadModeloObjeto);
    frmCadModeloObjeto.Show;
  end;
end;

procedure TfrmVisaoModeloObjeto.pEditar;
begin
  inherited;

  if (dmModeloObjeto.cdsModeloObjeto.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmModeloObjeto.cdsModeloObjeto.State <> dsBrowse then
    frmCadModeloObjeto.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoModeloObjeto.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmModeloObjeto.cdsModeloObjeto do
  begin
    Try
      txt := ' DELETE FROM CRMMODELOOBJETO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMMODELOOBJETO = ' + dmModeloObjeto.cdsModeloObjetoIDCRMMODELOOBJETO.AsString;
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

procedure TfrmVisaoModeloObjeto.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoModeloObjeto.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmModeloObjeto.cdsModeloObjeto do
  begin
    if Active then
      chv := FieldByName('IDCRMMODELOOBJETO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMMODELOOBJETO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoModeloObjeto.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01202.Enabled;
  btnEditar.Enabled := frmprincipal.A01203.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actModeloObjeto.Enabled;
  btnExcluir.Enabled := frmprincipal.A01204.Enabled;
  Panel1.Enabled := frmprincipal.A01201.Enabled;
end;

end.
