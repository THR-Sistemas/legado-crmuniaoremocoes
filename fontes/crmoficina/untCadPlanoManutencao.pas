unit untCadPlanoManutencao;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, JvExComCtrls,
  JvDBTreeView,
  Grids, DBGrids, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinscxPCPainter, Vcl.Mask, cxPCdxBarPopupMenu, cxPC,
  cxImageComboBox, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxNavigator;

type
  TfrmCadPlanoManutencao = class(TfrmBaseCad)
    PageControl2: TPageControl;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label3: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
    dbcAtivo: TDBCheckBox;
    lcbTipoObjeto: TDBLookupComboBox;
    lcbModeloObjeto: TDBLookupComboBox;
    TabSheet2: TTabSheet;
    Label4: TLabel;
    dbObservacao: TDBEdit;
    Label5: TLabel;
    dbLimite: TDBEdit;
    Label8: TLabel;
    dbTolerancia: TDBEdit;
    btInserir: TJvXPButton;
    btEditar: TJvXPButton;
    btExcluir: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    Label12: TLabel;
    lcbFilial: TDBLookupComboBox;
    Label10: TLabel;
    dbedt_codund: TDBEdit;
    dbedtcodund_DESCRICAO: TDBEdit;
    cxGrid1DBTableView1CODUND: TcxGridDBColumn;
    cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1TIPOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure PageControl2Change(Sender: TObject);
    procedure btInserirClick(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
    procedure dbedt_codundExit(Sender: TObject);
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
    // --
    Function fValidaCampos: boolean; override;
    Function pGravar: boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadPlanoManutencao: TfrmCadPlanoManutencao;

implementation

{$R *.dfm}

uses untPrincipal, udmPlanoManutencao, udmPrincipal, untFuncoes,
  untCadPlanoManutencaoProduto, untVisaoPlanoManutencao;

{ TfrmCadPlanoManutencao }

procedure TfrmCadPlanoManutencao.btEditarClick(Sender: TObject);
begin
  inherited;

  if (dmPlanoManutencao.cdsPlanoProduto.IsEmpty) then
    Exit;

  if frmCadPlanoManutencaoProduto <> nil then
    frmCadPlanoManutencaoProduto.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadPlanoManutencaoProduto, frmCadPlanoManutencaoProduto);
    frmCadPlanoManutencaoProduto.ShowModal;
  end;

  if dmPlanoManutencao.cdsPlanoProduto.State <> dsBrowse then
    dmPlanoManutencao.cdsPlanoProduto.Cancel;
end;

procedure TfrmCadPlanoManutencao.btExcluirClick(Sender: TObject);
var
  txt :string;
begin
  inherited;

  if (dmPlanoManutencao.cdsPlanoProduto.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmPlanoManutencao.cdsPlanoProduto do
  begin
    try
      txt := ' DELETE FROM CRMPLANOMANUTENCAOPRODUTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMPLANOMANUTENCAOPRODUTO = ' + dmPlanoManutencao.cdsPlanoProdutoIDCRMPLANOMANUTENCAOPRODUTO.AsString;
      pExec(txt);

      dmPlanoManutencao.dtsPlanoManutencaoDataChange(Nil, Nil);
    except
    end;
  end;
end;

procedure TfrmCadPlanoManutencao.btInserirClick(Sender: TObject);
begin
  inherited;

  if dmPlanoManutencao.cdsPlanoManutencao.State <> dsBrowse then
    btnConfirmarClick(Nil);

  dmPlanoManutencao.cdsPlanoProduto.Insert;

  if frmCadPlanoManutencaoProduto <> nil then
    frmCadPlanoManutencaoProduto.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadPlanoManutencaoProduto, frmCadPlanoManutencaoProduto);
    frmCadPlanoManutencaoProduto.ShowModal;
  end;
end;

procedure TfrmCadPlanoManutencao.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  PageControl2.ActivePageIndex := 0;
  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadPlanoManutencao.btnEditarClick(Sender: TObject);
begin
  inherited;

  PageControl2.ActivePageIndex := 0;
  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadPlanoManutencao.dbedt_codundExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmPlanoManutencao.cdsPlanoManutencao, 'TUND','CODUND',['CODUND','DESCRICAOUNIDADE'],['CODUND','DESCRICAO'],['Código','Nome'], '', Sender, false, false);

  dbedt_codund.Modified := false;
  dbedtcodund_DESCRICAO.Modified := false;
end;

procedure TfrmCadPlanoManutencao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadPlanoManutencao := nil;
end;

procedure TfrmCadPlanoManutencao.FormCreate(Sender: TObject);
begin
  PageControl2.ActivePageIndex := 0;

  inherited;

  cdsPad := dmPlanoManutencao.cdsPlanoManutencao;
end;

procedure TfrmCadPlanoManutencao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;

  if Key = VK_F4 then
  begin
    PageControl2.ActivePageIndex := 0;
    PageControl2Change(Nil);
  end
  else if Key = VK_F5 then
  begin
    PageControl2.ActivePageIndex := 1;
    PageControl2Change(Nil);
  end;
end;

procedure TfrmCadPlanoManutencao.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmPlanoManutencao.cdsPlanoManutencao.Open;
//  dmPlanoManutencao.cdsPlanoManutencao.Locate('IDCRMPLANOMANUTENCAO',
//  dmPlanoManutencao.cdsPlanoManutencao.FieldByName('IDCRMPLANOMANUTENCAO').AsInteger, []);

  PageControl2.ActivePageIndex := 0;
  dbDESCRICAO.SetFocus;
end;

function TfrmCadPlanoManutencao.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbDESCRICAO.Text) = '' then
    Erro := Erro + 'Descrição' + #13;

  if Trim(lcbTipoObjeto.Text) = '' then
    Erro := Erro + 'Tipo Objeto' + #13;

  if Trim(lcbModeloObjeto.Text) = '' then
    Erro := Erro + 'Modelo Objeto' + #13;

  if Trim(lcbFilial.Text) = '' then
    Erro := Erro + 'Filial' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadPlanoManutencao.PageControl2Change(Sender: TObject);
begin
  inherited;

  if PageControl2.ActivePageIndex = 0 then
    dbDescricao.SetFocus;
//  else if PageControl2.ActivePageIndex = 2 then
//    dbmObs.SetFocus;
end;

procedure TfrmCadPlanoManutencao.pCancelar;
begin
  inherited;

  with dmPlanoManutencao.cdsPlanoManutencao do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadPlanoManutencao.pEditar;
begin
  inherited;

  with dmPlanoManutencao.cdsPlanoManutencao do
    if (FieldByName('IDCRMPLANOMANUTENCAO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadPlanoManutencao.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmPlanoManutencao.cdsPlanoManutencao do
    if (FieldByName('IDCRMPLANOMANUTENCAO').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMPLANOMANUTENCAO ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMPLANOMANUTENCAO = ' + dmPlanoManutencao.cdsPlanoManutencaoIDCRMPLANOMANUTENCAO.AsString;

        pExec(txt);
        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadPlanoManutencao.pGravar: boolean;
begin
  result := false;
  with dmPlanoManutencao.cdsPlanoManutencao do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadPlanoManutencao.pNovo;
begin
  inherited;

  with dmPlanoManutencao.cdsPlanoManutencao do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadPlanoManutencao.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmPlanoManutencao.cdsPlanoManutencao do
  begin
    chv := FieldByName('IDCRMPLANOMANUTENCAO').AsInteger;
    Close;
    Open;
    Locate('IDCRMPLANOMANUTENCAO', chv, []);
  end;
end;

procedure TfrmCadPlanoManutencao.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01602.Enabled;
  btnEditar.Enabled := frmprincipal.A01603.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actPlanoManutencao.Enabled;
  btnExcluir.Enabled := frmprincipal.A01604.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01601.Enabled;
end;

end.
