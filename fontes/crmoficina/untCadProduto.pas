unit untCadProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, Vcl.StdCtrls, Vcl.DBCtrls, Data.db,
  Vcl.ExtCtrls, Vcl.Mask, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore, Data.SqlExpr,
  JvXPButtons, Vcl.ComCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, JvExComCtrls, JvDateTimePicker, JvDBDateTimePicker,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel;

type
  TfrmCadProduto = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    Label3: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label4: TLabel;
    edtId: TDBEdit;
    rdgTipo: TDBRadioGroup;
    chkUltimoNivel: TDBCheckBox;
    chkInativo: TDBCheckBox;
    chkPesavel: TDBCheckBox;
    edtCodigo: TDBEdit;
    edtCodigoAux: TDBEdit;
    edtFantasia: TDBEdit;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    Label10: TLabel;
    edtCodFab: TDBEdit;
    dbedt_codfab: TDBEdit;
    dbedcodfab_nome: TDBEdit;
    GroupBox2: TGroupBox;
    Label31: TLabel;
    Label30: TLabel;
    Label29: TLabel;
    dbedt_codtb1fat: TDBEdit;
    dbedtcodtb1fat_descricao: TDBEdit;
    dbedt_codtb2fat: TDBEdit;
    dbedtcodtb2fat_descricao: TDBEdit;
    dbedt_codtb3fat: TDBEdit;
    dbedtcodtb3fat_descricao: TDBEdit;
    GroupBox3: TGroupBox;
    Bevel1: TBevel;
    Label11: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Bevel3: TBevel;
    Label24: TLabel;
    Label23: TLabel;
    edtReferencia: TDBEdit;
    edtNumero: TDBEdit;
    edtCodigoEx: TDBEdit;
    DBEdit6: TDBEdit;
    GroupBox4: TGroupBox;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Bevel2: TBevel;
    Label16: TLabel;
    dbedt1_codund: TDBEdit;
    dbedtcodund_descricao: TDBEdit;
    dbedt2_codund: TDBEdit;
    dbedtcodundcompra_descricao: TDBEdit;
    dbedt3_codund: TDBEdit;
    dbedtcodundvenda_descricao: TDBEdit;
    GroupBox5: TGroupBox;
    Label25: TLabel;
    Label26: TLabel;
    DBMemo1: TDBMemo;
    DBMemo2: TDBMemo;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    sbCopiar: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    Bevel4: TBevel;
    Label8: TLabel;
    cxGrid1DBTableView1CODLOC: TcxGridDBColumn;
    cxGrid1DBTableView1SALDFISMIN: TcxGridDBColumn;
    cxGrid1DBTableView1SALDOFISMAX: TcxGridDBColumn;
    cxGrid1DBTableView1PONTOREPOSICAO: TcxGridDBColumn;
    tsIntegracao: TTabSheet;
    pIntegracaoFinanceira: TPanel;
    ckIntegracaoFinanceira: TDBCheckBox;
    pGeradorParcela: TPanel;
    Label9: TLabel;
    Bevel5: TBevel;
    Shape1: TShape;
    GroupBox6: TGroupBox;
    GroupBox7: TGroupBox;
    Label27: TLabel;
    edtNumParcelas: TDBEdit;
    btnSimularParcelas: TJvXPButton;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    btnConfirmarParcelas: TJvXPButton;
    btnLimparParcelas: TJvXPButton;
    GroupBox8: TGroupBox;
    dtDataVencimento: TJvDBDateTimePicker;
    cxGrid2DBTableView1IDPARC: TcxGridDBColumn;
    cxGrid2DBTableView1PERCENTUAL: TcxGridDBColumn;
    cxGrid2DBTableView1VENCIMENTO: TcxGridDBColumn;
    Panel3: TPanel;
    pGeradorParcelaFolha: TPanel;
    Bevel6: TBevel;
    Shape2: TShape;
    Label28: TLabel;
    GroupBox9: TGroupBox;
    Label32: TLabel;
    GroupBox10: TGroupBox;
    edtNumParcelasFolha: TDBEdit;
    btnSimularParcelasFolha: TJvXPButton;
    cxGrid3: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    btnConfirmarParcelasFolha: TJvXPButton;
    btnLimparParcelasFolha: TJvXPButton;
    GroupBox11: TGroupBox;
    dtDataVencimentoFolha: TJvDBDateTimePicker;
    cxGridDBTableView1IDPARC: TcxGridDBColumn;
    cxGridDBTableView1PERCENTUAL: TcxGridDBColumn;
    cxGridDBTableView1VENCIMENTO: TcxGridDBColumn;
    tsDadosAdicionais: TTabSheet;
    GroupBox12: TGroupBox;
    dbedt_codinterno: TDBEdit;
    dbedcodinterno_descricao: TDBEdit;
    Label33: TLabel;
    dbedt_codigo: TDBEdit;
    dbedtcodigo_descricao: TDBEdit;
    Label34: TLabel;
    GroupBox13: TGroupBox;
    Label35: TLabel;
    dbedt_codtdo: TDBEdit;
    dbedcodtdo_descricao: TDBEdit;
    Label36: TLabel;
    dbedt_nParcelas: TDBEdit;
    Label37: TLabel;
    GroupBox14: TGroupBox;
    DBCheckBox1: TDBCheckBox;
    ckIntegracaoFolha: TDBCheckBox;
    cxGrid4: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    btnAddFilial: TJvXPButton;
    btnExcluirFilial: TJvXPButton;
    btEditarFilial: TJvXPButton;
    pnlDescontoFilial: TJvCaptionPanel;
    dbedtcodfilial_nomefantasia: TDBEdit;
    dbedt_codfilial: TDBEdit;
    Label38: TLabel;
    dbedt_desconto: TDBEdit;
    Label39: TLabel;
    btnFilialCancelar: TJvXPButton;
    btnFilialConfirmar: TJvXPButton;
    cxGridDBTableView2CODFILIAL: TcxGridDBColumn;
    cxGridDBTableView2DESCONTO: TcxGridDBColumn;
    cxGridDBTableView2NOMEFANTASIA: TcxGridDBColumn;
    procedure dbedt_codfabExit(Sender: TObject);
    procedure dbedt_codtb1fatExit(Sender: TObject);
    procedure dbedt_codtb2fatExit(Sender: TObject);
    procedure dbedt_codtb3fatExit(Sender: TObject);
    procedure dbedt1_codundExit(Sender: TObject);
    procedure dbedt2_codundExit(Sender: TObject);
    procedure dbedt3_codundExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoExit(Sender: TObject);
    procedure sbCopiarClick(Sender: TObject);
    procedure ckIntegracaoFinanceiraClick(Sender: TObject);
    procedure tsIntegracaoShow(Sender: TObject);
    procedure btnLimparParcelasClick(Sender: TObject);
    procedure btnSimularParcelasClick(Sender: TObject);
    procedure btnConfirmarParcelasClick(Sender: TObject);
    procedure ckIntegracaoFolhaClick(Sender: TObject);
    procedure btnSimularParcelasFolhaClick(Sender: TObject);
    procedure btnLimparParcelasFolhaClick(Sender: TObject);
    procedure btnConfirmarParcelasFolhaClick(Sender: TObject);
    procedure dbedt_codinternoExit(Sender: TObject);
    procedure dbedt_codigoExit(Sender: TObject);
    procedure dbedt_codtdoExit(Sender: TObject);
    procedure btnAddFilialClick(Sender: TObject);
    procedure btEditarFilialClick(Sender: TObject);
    procedure btnExcluirFilialClick(Sender: TObject);
    procedure dbedt_codfilialExit(Sender: TObject);
    procedure btnFilialCancelarClick(Sender: TObject);
    procedure btnFilialConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure pSimularParcelas(Tipo : integer);
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    Function fValidaCampos :boolean; override;
    Function pGravar:Boolean; override;
    procedure pCancelar; override;

  end;

var
  frmCadProduto: TfrmCadProduto;

implementation

uses udmProduto, untPrincipal, untFuncoes;

{$R *.dfm}

procedure TfrmCadProduto.btEditarFilialClick(Sender: TObject);
begin
  dmProduto.cdsDescontoFilial.Edit;
  if dbedt_codfilial.CanFocus then
    dbedt_codfilial.SetFocus;
  pnlDescontoFilial.Visible := true;
end;

procedure TfrmCadProduto.btnAddFilialClick(Sender: TObject);
begin
  dmProduto.cdsDescontoFilial.Append;
  pnlDescontoFilial.Visible := true;
  if dbedt_codfilial.CanFocus then
    dbedt_codfilial.SetFocus;
end;

procedure TfrmCadProduto.btnConfirmarParcelasClick(Sender: TObject);
begin
  if not (dmProduto.cdsParcelasFinan.IsEmpty) then
  begin
    if (dmProduto.cdsParcelasFinan.State in [dsEdit, dsInsert]) then
      dmProduto.cdsParcelasFinan.Post;

    dmProduto.cdsParcelasFinan.ApplyUpdates(0);

    Application.MessageBox('Parcelas Salvas com Sucesso!', 'CRM', mb_ok + MB_ICONINFORMATION);
  end;
end;

procedure TfrmCadProduto.btnConfirmarParcelasFolhaClick(Sender: TObject);
begin
  if not (dmProduto.cdsParcelasFolha.IsEmpty) then
  begin
    if (dmProduto.cdsParcelasFolha.State in [dsEdit, dsInsert]) then
      dmProduto.cdsParcelasFolha.Post;

    dmProduto.cdsParcelasFolha.ApplyUpdates(0);

    Application.MessageBox('Parcelas Salvas com Sucesso!', 'CRM', mb_ok + MB_ICONINFORMATION);
  end;
end;

procedure TfrmCadProduto.btnExcluirFilialClick(Sender: TObject);
begin
  with dmProduto do
  begin
    cdsDescontoFilial.Delete;
    cdsDescontoFilial.ApplyUpdates(0);
    cdsDescontoFilial.Close;
    cdsDescontoFilial.Open;
  end;
end;

procedure TfrmCadProduto.btnFilialCancelarClick(Sender: TObject);
begin
  dmProduto.cdsDescontoFilial.Cancel;
  pnlDescontoFilial.Visible := false;
end;

procedure TfrmCadProduto.btnFilialConfirmarClick(Sender: TObject);
begin
  with dmProduto do
  begin
    if cdsDescontoFilialCODFILIAL.AsString = '' then
    begin
      Application.MessageBox('Filial não informada!', 'CRM', mb_ok + MB_ICONERROR);
      exit;
    end;

    if cdsDescontoFilialDESCONTO.AsFloat = 0 then
    begin
      Application.MessageBox('Desconto não informado!', 'CRM', mb_ok + MB_ICONERROR);
      exit;
    end;

    if cdsDescontoFilial.State in [dsEdit, dsInsert] then
      cdsDescontoFilial.Post;

    cdsDescontoFilial.ApplyUpdates(0);

    cdsDescontoFilial.Close;
    cdsDescontoFilial.Open;
  end;
  pnlDescontoFilial.Visible := false;

end;

procedure TfrmCadProduto.btnLimparParcelasClick(Sender: TObject);
begin
  if not (dmProduto.cdsParcelasFinan.IsEmpty) then
  begin
    dmProduto.cdsParcelasFinan.First;
    while not dmProduto.cdsParcelasFinan.Eof do
    begin
      dmProduto.cdsParcelasFinan.Delete;
      dmProduto.cdsParcelasFinan.Next;
    end;
    if not dmProduto.cdsParcelasFinan.IsEmpty then
      dmProduto.cdsParcelasFinan.Delete;

    dmProduto.cdsParcelasFinan.ApplyUpdates(0);

    btnSimularParcelas.Enabled := true;
    edtNumParcelas.Enabled := true;
    dtDataVencimento.Enabled := true;
  end;
end;

procedure TfrmCadProduto.btnLimparParcelasFolhaClick(Sender: TObject);
begin
  if not (dmProduto.cdsParcelasFolha.IsEmpty) then
  begin
    dmProduto.cdsParcelasFolha.First;
    while not dmProduto.cdsParcelasFolha.Eof do
    begin
      dmProduto.cdsParcelasFolha.Delete;
      dmProduto.cdsParcelasFolha.Next;
    end;
    if not dmProduto.cdsParcelasFolha.IsEmpty then
      dmProduto.cdsParcelasFolha.Delete;

    dmProduto.cdsParcelasFolha.ApplyUpdates(0);

    btnSimularParcelasFolha.Enabled := true;
    edtNumParcelasFolha.Enabled := true;
    dtDataVencimentoFolha.Enabled := true;
  end;
end;

procedure TfrmCadProduto.btnSimularParcelasClick(Sender: TObject);
begin
  if dmProduto.cdsPrdCRMPARCFINANCEIRO.AsInteger = 0 then
  begin
    Application.MessageBox('O Número de Parcelas não foi informado!','CRM',mb_ok + MB_ICONWARNING);
    exit;
  end;

  if dmProduto.cdsPrdCRMVENCFINANCEIRO.AsDateTime = 0 then
  begin
    Application.MessageBox('O Primeiro Vencimento não foi informado!','CRM',mb_ok + MB_ICONWARNING);
    exit;
  end;

  pSimularParcelas(1);
end;

procedure TfrmCadProduto.btnSimularParcelasFolhaClick(Sender: TObject);
begin
  if dmProduto.cdsPrdCRMPARCFOLHA.AsInteger = 0 then
  begin
    Application.MessageBox('O Número de Parcelas não foi informado!','CRM',mb_ok + MB_ICONWARNING);
    exit;
  end;

  if dmProduto.cdsPrdCRMVENCFOLHA.AsDateTime = 0 then
  begin
    Application.MessageBox('O Primeiro Vencimento não foi informado!','CRM',mb_ok + MB_ICONWARNING);
    exit;
  end;

  pSimularParcelas(2);
end;

procedure TfrmCadProduto.ckIntegracaoFinanceiraClick(Sender: TObject);
begin
  if ckIntegracaoFinanceira.Checked then
    pGeradorParcela.Enabled := true
  else
  begin
    pGeradorParcela.Enabled := false;
  end;
end;

procedure TfrmCadProduto.ckIntegracaoFolhaClick(Sender: TObject);
begin
  if ckIntegracaoFolha.Checked then
    pGeradorParcelaFolha.Enabled := true
  else
  begin
    pGeradorParcelaFolha.Enabled := false;
  end;
end;

procedure TfrmCadProduto.dbedt1_codundExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsPrdDef, 'TUND','CODUNDCONTROLE',['CODUNDCONTROLE','UNDCONTROLE_NOME'],['CODUND','DESCRICAO'],['Código','Nome'], '', Sender, false, false);

  dbedt1_codund.Modified := false;
  dbedtcodund_descricao.Modified := false;
end;

procedure TfrmCadProduto.dbedt2_codundExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsPrdDef, 'TUND','CODUNDCOMPRA',['CODUNDCOMPRA','UNDCOMPRA_NOME'],['CODUND','DESCRICAO'],['Código','Nome'], '', Sender, false, false);

  dbedt2_codund.Modified := false;
  dbedtcodundcompra_descricao.Modified := false;
end;

procedure TfrmCadProduto.dbedt3_codundExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsPrdDef, 'TUND','CODUNDVENDA',['CODUNDVENDA','UNDVENDA_NOME'],['CODUND','DESCRICAO'],['Código','Nome'], '', Sender, false, false);

  dbedt3_codund.Modified := false;
  dbedtcodundvenda_descricao.Modified := false;
end;

procedure TfrmCadProduto.dbedt_codfabExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsPrdDef, 'TFAB','CODFAB',['CODFAB','NOMEFAB'],['CODFAB','NOME'],['Código','Nome'], '', Sender, false);

  dbedt_codfab.Modified := false;
  dbedcodfab_nome.Modified := false;
end;

procedure TfrmCadProduto.dbedt_codfilialExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsDescontoFilial , 'GFILIAL','CODFILIAL',['CODCOLIGADA','CODFILIAL', 'NOMEFANTASIA'],
    ['CODCOLIGADA', 'CODFILIAL', 'NOMEFANTASIA'],['Cód. Coligada','Cód. Filial', 'Filial'],
    ' ', Sender, false, true);

  dbedt_codfilial.Modified := false;
  dbedtcodfilial_nomefantasia.Modified := false;
end;

procedure TfrmCadProduto.dbedt_codigoExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsPrdCRM, 'PEVENTO','CODIGO',['CODIGO','DESCRICAOEVENTO'],
    ['CODIGO','DESCRICAO'],['Código','Descrição'], ' AND INATIVO = 0', Sender, false);

  dbedt_codigo.Modified := false;
  dbedtcodigo_descricao.Modified := false;
end;

procedure TfrmCadProduto.dbedt_codinternoExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsPrdCRM, 'PCODEMPRT','CODINTERNO',['CODINTERNO','CODINTERNODESC'],
    ['CODINTERNO','DESCRICAO'],['Código','Descrição'], '', Sender, false);

  dbedt_codinterno.Modified := false;
  dbedcodinterno_descricao.Modified := false;
end;

procedure TfrmCadProduto.dbedt_codtb1fatExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsPrdDef, 'TTB1','CODTB1FAT',['CODTB1FAT','NOMETRIBUTACAO'],['CODTB1FAT','DESCRICAO'],['Código','Nome'], '', Sender);

  dbedt_codtb1fat.Modified := false;
  dbedtcodtb1fat_descricao.Modified := false;
end;

procedure TfrmCadProduto.dbedt_codtb2fatExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsPrdDef, 'TTB2','CODTB2FAT',['CODTB2FAT','TIPOPRODUTO'],['CODTB2FAT','DESCRICAO'],['Código','Nome'], '', Sender);

  dbedt_codtb2fat.Modified := false;
  dbedtcodtb2fat_descricao.Modified := false;
end;

procedure TfrmCadProduto.dbedt_codtb3fatExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsPrdDef, 'TTB3','CODTB3FAT',['CODTB3FAT','GRUPOPRODUTOS'],['CODTB3FAT','DESCRICAO'],['Código','Nome'], '', Sender);

  dbedt_codtb3fat.Modified := false;
  dbedtcodtb3fat_descricao.Modified := false;
end;

procedure TfrmCadProduto.dbedt_codtdoExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmProduto.cdsPrdCRM, 'FTDO','CODTDO',['CODTDO','CODTDODESC'],
    ['CODTDO','DESCRICAO'],['Código','Descrição'], ' AND PAGREC = 2', Sender, false);

  dbedt_codtdo.Modified := false;
  dbedcodtdo_descricao.Modified := false;
end;

procedure TfrmCadProduto.edtCodigoExit(Sender: TObject);
begin
  if (edtCodigo.Text <> '') and (dmProduto.cdsPrdDefNUMNOFABRIC.AsString = '') then
  begin
    if not (dmProduto.cdsPrdDef.State in [dsEdit, dsInsert]) then
      dmProduto.cdsPrdDef.Edit;

    dmProduto.cdsPrdDefNUMNOFABRIC.AsString := edtCodigo.Text;
  end;
end;

procedure TfrmCadProduto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadProduto := nil;
end;

procedure TfrmCadProduto.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmProduto.cdsPrd;
end;

procedure TfrmCadProduto.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  if edtCodigo.CanFocus then
    edtCodigo.SetFocus;

  frmCadProduto.PageControl2.ActivePageIndex := 0;

  with dmProduto do
  begin
    cdsPrdDef.Close;
    sqlPrdDef.Params[0].AsInteger := fGetColigada;
    sqlPrdDef.Params[1].AsInteger := cdsPrdIDPRD.AsInteger;
    cdsPrdDef.Open;

    cdsPrdLocInfo.Close;
    sqlPrdLocInfo.Params[0].AsInteger := fGetColigada;
    sqlPrdLocInfo.Params[1].AsInteger := cdsPrdIDPRD.AsInteger;
    cdsPrdLocInfo.Open;

    cdsPrdCRM.Close;
    sqlPrdCRM.ParamByName('CODCOLPRD').AsInteger := cdsPrdCODCOLPRD.AsInteger;
    sqlPrdCRM.ParamByName('IDPRD').AsInteger := cdsPrdIDPRD.AsInteger;
    cdsPrdCRM.Open;

    cdsDescontoFilial.Close;
    sqlDescontoFilial.ParamByName('CODCOLIGADA').AsInteger := cdsPrdCODCOLPRD.AsInteger;
    sqlDescontoFilial.ParamByName('IDPRD').AsInteger := cdsPrdIDPRD.AsInteger;
    cdsDescontoFilial.Open;
  end;

end;

function TfrmCadProduto.fValidaCampos: boolean;
var
  erro :string;
  qryAux : TSQLQuery;
begin
  result := true;
  erro := '';
  if (edtCodigo.Text = '') then
    erro := erro + 'Informar o Código do Produto;'+#13;

  if (edtFantasia.Text = '') then
    erro := erro + 'Informar o Nome Fantasia;'+#13;

  if (edtCodFab.Text = '') then
    erro := erro + 'Informar o Código do Produto no Fabricante;'+#13;

  if (dbedt_codtb2fat.Text = '') then
    erro := erro + 'Informar o Tipo de Produto;'+#13;

  //if (dbedtcodtb2fat_descricao.Text = '') then
    //erro := erro + 'Informar o Tipo de Produto;'+#13;

  if (dbedt_codtb3fat.Text = '') then
    erro := erro + 'Informar o Grupo de Produtos;'+#13;

  //if (dbedtcodtb3fat_descricao.Text = '') then
    //erro := erro + 'Informar o Grupo de Produtos;'+#13;

  if (dbedt1_codund.Text = '') then
    erro := erro + 'Informar a Unidade de Controle;'+#13;

  //if (dbedtcodund_descricao.Text = '') then
    //erro := erro + 'Informar a Unidade de Controle;'+#13;

  if (dbedt2_codund.Text = '') then
    erro := erro + 'Informar a Unidade de Compra;'+#13;

  //if (dbedtcodundcompra_descricao.Text = '') then
    //erro := erro + 'Informar a Unidade de Compra;'+#13;

  if (dbedt3_codund.Text = '') then
    erro := erro + 'Informar a Unidade de Venda;'+#13;

  //if (dbedtcodundvenda_descricao.Text = '') then
    //erro := erro + 'Informar a Unidade de Venda;'+#13;

  CriaQuery(qryAux);
  qryAux.CommandText :=' SELECT CODIGOPRD   '+
                       ' FROM TPRODUTO      '+
                       ' WHERE CODCOLPRD ='+ dmProduto.cdsPrdCODCOLPRD.AsString +
                       ' AND CODIGOPRD ='+ QuotedStr(Copy(edtCodigo.Text, 0, 5));
  qryAux.Open;
  if qryAux.IsEmpty then
    erro := erro + 'Nível anterior não cadastrado!;'+#13;

  qryAux := nil;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadProduto.pCancelar;
begin
  inherited;
  with dmProduto.cdsPrd do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;

  with dmProduto.cdsPrdDef do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;

  with dmProduto.cdsPrdCRM do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadProduto.pEditar;
begin
  inherited;
  with dmProduto.cdsPrd do
    if (FieldByName('IDPRD').AsInteger > 0) then
    begin
      Edit;

      dmProduto.cdsPrdDef.Close;
      dmProduto.sqlPrdDef.Params[0].AsInteger := fGetColigada;
      dmProduto.sqlPrdDef.Params[1].AsInteger := FieldByName('IDPRD').AsInteger;
      dmProduto.cdsPrdDef.Open;

      dmProduto.cdsPrdDef.Edit;

      dmProduto.cdsPrdCRM.Close;
      dmProduto.sqlPrdCRM.Params[0].AsInteger := fGetColigada;
      dmProduto.sqlPrdCRM.Params[1].AsInteger := FieldByName('IDPRD').AsInteger;
      dmProduto.cdsPrdCRM.Open;

      dmProduto.cdsPrdCRM.Edit;
    end;
end;

procedure TfrmCadProduto.pExcluir;
var
 qAux :TSQLQuery;
 i : integer;
const
  arqs :Array[1..11] of String =  ('TPRDFISCAL',
                                  'TPRDHISTORICO',
                                  'TPRDUND',
                                  'TPRDFIL',
                                  'TTRBPRD',
                                  'TPRDLOC',
                                  'TPRDLOG',
                                  'TPRDCODFISCAL',
                                  'TPRDCOMPL',
                                  'MISMPRD',
                                  'TPRODUTODEF');


  function ApagarRegistro(Tab, colig, idprd :string):boolean;
  begin
    result := false;
    with qAux do
    begin
      close;
      sql.Clear;
      sql.add('DELETE FROM '+TAB+
              ' WHERE CODCOLIGADA = '+colig+
                ' AND IDPRD = '+idprd);
      ExecSQL;
      //
      result := true;
    end;
  end;

begin
  inherited;
  CriaQuery(qAux);

  qAux.SQL.Add(' SELECT IDMOV FROM TITMMOV WHERE CODCOLIGADA =:CODCOLIGADA AND IDPRD =:IDPRD ');
  qAux.Params[0].AsInteger := dmProduto.cdsPrd.fieldbyname('CODCOLPRD').AsInteger;
  qAux.Params[1].AsInteger := dmProduto.cdsPrd.fieldbyname('IDPRD').AsInteger;
  qAux.Open;
  if qAux.IsEmpty then
  begin
    for i := 1 to 11 do
    begin
      Try
        ApagarRegistro(arqs[i], dmProduto.cdsPrd.fieldbyname('CODCOLPRD').AsString, dmProduto.cdsPrd.fieldbyname('IDPRD').AsString);
      Except
        raise exception.create('Erro ao Excluir tabela '+arqs[i]);
        Break;
        exit;
      end;
    end;

    FreeAndNil(qAux);

    SQLExecute('  DELETE FROM CRMPRODUTO '+
               '  WHERE CODCOLPRD =' + IntToStr(dmProduto.cdsPrd.fieldbyname('CODCOLPRD').AsInteger) +
               '  AND IDPRD =' + IntToStr(dmProduto.cdsPrd.fieldbyname('IDPRD').AsInteger)    );

    SQLExecute('  DELETE FROM TPRODUTO '+
               '  WHERE CODCOLPRD =' + IntToStr(dmProduto.cdsPrd.fieldbyname('CODCOLPRD').AsInteger) +
               '  AND IDPRD =' + IntToStr(dmProduto.cdsPrd.fieldbyname('IDPRD').AsInteger)    );

    dmProduto.cdsPrd.Close;
    dmProduto.cdsPrd.Open;

    dmProduto.cdsPrdDef.Close;
    dmProduto.cdsPrdDef.Open;

    dmProduto.cdsPrdCRM.Close;
    dmProduto.cdsPrdCRM.Open;
  end
  else
    Application.MessageBox('Esse produto não pode ser excluído, pois o mesmo possui lançamentos!','CRM',mb_ok + MB_ICONWARNING);
end;

function TfrmCadProduto.pGravar: Boolean;
begin
  result := false;
  with dmProduto do
  begin
    if cdsPrd.state in [dsEdit, dsInsert] then
    begin
      if cdsPrd.State in [dsInsert] then
      begin
        cdsPrdIDPRD.AsInteger := GeraCodigoRM('IDPRD', 'T');
        cdsPrdCODIGOREDUZIDO.AsString := IntToStr(GeraCodigoRM('CODIGOREDUZIDO', 'T', fGetColigada));
      end;

      cdsPrdRECMODIFIEDBY.AsString := fGetNomeUsuario;
      cdsPrdRECMODIFIEDON.AsDateTime := Now;
      cdsPrdDATAULTALTERACAO.AsDateTime := Now;
      cdsPrdCODUSUARIO.AsString := fGetNomeUsuario;

      cdsPrd.Post;

      if (cdsPrd.ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao incluir registro de Usuario');
    end;

    if cdsPrdDef.state in [dsEdit, dsInsert] then
    begin
      cdsPrdDefIDPRD.AsInteger := cdsPrdIDPRD.AsInteger;
      cdsPrdDefCODCOLIGADA.AsInteger := cdsPrdCODCOLPRD.AsInteger;
      cdsPrdDefRECMODIFIEDBY.AsString := fGetNomeUsuario;
      cdsPrdDefRECMODIFIEDON.AsDateTime := Now;

      if (cdsPrdDef.ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao incluir registro de Usuario');
    end;

    if cdsPrdCRM.state in [dsEdit, dsInsert] then
    begin
      cdsPrdCRMIDPRD.AsInteger := cdsPrdIDPRD.AsInteger;
      cdsPrdCRMCODCOLPRD.AsInteger := cdsPrdCODCOLPRD.AsInteger;

      if (cdsPrdCRM.ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao incluir registro de Usuario');
    end;

    //Adicionamos as informações por filial.
    sqlFil.Dataset.Close;
    sqlFil.DataSet.Params[0].AsInteger := cdsPrdCODCOLPRD.AsInteger;
    sqlFil.DataSet.Params[1].AsInteger := cdsPrdIDPRD.AsInteger;
    sqlFil.DataSet.Open;
    if (sqlFil.DataSet.IsEmpty) then
    begin
      SQLExecute(' INSERT INTO TPRDFIL ( '+
                                        ' CODCOLIGADA,   '+
                                        ' IDPRD,         '+
                                        ' CODFILIAL,     '+
                                        ' ESTOCAVEL,     '+
                                        ' CONSIGNADO,    '+
                                        ' RECCREATEDBY,  '+
                                        ' RECCREATEDON,  '+
                                        ' RECMODIFIEDBY, '+
                                        ' RECMODIFIEDON  '+
                                        ' ) VALUES (     '+
                                        cdsPrdCODCOLPRD.AsString +', '+
                                        cdsPrdIDPRD.AsString +', '+
                                        ' ''1'', ' +
                                        ' ''1'', ' +
                                        ' ''0'', ' +
                                        QuotedStr(fGetNomeUsuario)+', '+
                                        'TO_DATE(' + QuotedStr(FormatDateTime('YYYY-MM-DD',Now)) +', ''YYYY-MM-DD''), '+
                                        QuotedStr(fGetNomeUsuario)+', '+
                                        'TO_DATE(' + QuotedStr(FormatDateTime('YYYY-MM-DD',Now)) + ', ''YYYY-MM-DD''))');
    end;
  end;
  result := true;
end;

procedure TfrmCadProduto.pNovo;
begin
  inherited;
  with dmProduto.cdsPrd do
  begin
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
  end;

  with dmProduto.cdsPrdDef do
  begin
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
  end;

  with dmProduto.cdsPrdCRM do
  begin
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
  end;

end;

procedure TfrmCadProduto.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmProduto.cdsPrd do
  begin
    chv := FieldByName('IDPRD').AsInteger;
    Close;
    Open;
    Locate('IDPRD', chv, []);
  end;
end;

procedure TfrmCadProduto.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A00602.Enabled;
  btnEditar.Enabled := frmprincipal.A00603.Enabled;
  btnExcluir.Enabled := frmprincipal.A00604.Enabled;
  btnConfirmar.Enabled := frmprincipal.A00601.Enabled;
end;

procedure TfrmCadProduto.pSimularParcelas(Tipo : integer);
var
  percentual, soma : double;
  i : integer;
begin
  // FINANCEIRO
  if tipo = 1 then
  begin
    dmProduto.cdsParcelasFinan.Close;
    dmProduto.cdsParcelasFinan.Open;

    if dmProduto.cdsPrdCRMPARCFINANCEIRO.AsInteger > 0 then
    begin
      percentual := (100 / dmProduto.cdsPrdCRMPARCFINANCEIRO.AsInteger);
      for i := 0 to Pred(dmProduto.cdsPrdCRMPARCFINANCEIRO.AsInteger) do
      begin
        with dmProduto do
        begin
          cdsParcelasFinan.Append;
          cdsParcelasFinanCODCOLPRD.AsInteger := cdsPrdCODCOLPRD.AsInteger;
          cdsParcelasFinanIDPRD.AsInteger := cdsPrdIDPRD.AsInteger;
          cdsParcelasFinanIDPARC.AsInteger := i + 1;
          cdsParcelasFinanPERCENTUAL.AsFloat := percentual;
          cdsParcelasFinanVENCIMENTO.AsDateTime := dmProduto.cdsPrdCRMVENCFINANCEIRO.AsDateTime;
          cdsParcelasFinan.Post;
        end;
      end;

      // conferencia da diferença de centavos.
      soma := 0;
      with dmProduto do
      begin
        cdsParcelasFinan.First;
        while not cdsParcelasFinan.Eof do
        begin
          soma := (Trunc(cdsParcelasFinanPERCENTUAL.AsFloat * 100) / 100)  + soma;
          cdsParcelasFinan.Next;
        end;

        cdsParcelasFinan.First;
        cdsParcelasFinan.Edit;
        cdsParcelasFinanPERCENTUAL.AsFloat := cdsParcelasFinanPERCENTUAL.AsFloat + (100 - soma);
        cdsParcelasFinan.Post;
      end;

      btnSimularParcelas.Enabled := false;
      edtNumParcelas.Enabled := false;
      dtDataVencimento.Enabled := false;
    end;
  end;

  // FOLHA
  if tipo = 2 then
  begin
    dmProduto.cdsParcelasFolha.Close;
    dmProduto.cdsParcelasFolha.Open;

    if dmProduto.cdsPrdCRMPARCFOLHA.AsInteger > 0 then
    begin
      percentual := (100 / dmProduto.cdsPrdCRMPARCFOLHA.AsInteger);
      for i := 0 to Pred(dmProduto.cdsPrdCRMPARCFOLHA.AsInteger) do
      begin
        with dmProduto do
        begin
          cdsParcelasFolha.Append;
          cdsParcelasFolhaCODCOLPRD.AsInteger := cdsPrdCODCOLPRD.AsInteger;
          cdsParcelasFolhaIDPRD.AsInteger := cdsPrdIDPRD.AsInteger;
          cdsParcelasFolhaIDPARC.AsInteger := i + 1;
          cdsParcelasFolhaPERCENTUAL.AsFloat := percentual;
          cdsParcelasFolhaVENCIMENTO.AsDateTime := dmProduto.cdsPrdCRMVENCFOLHA.AsDateTime;
          cdsParcelasFolha.Post;
        end;
      end;

      // conferencia da diferença de centavos.
      soma := 0;
      with dmProduto do
      begin
        cdsParcelasFolha.First;
        while not cdsParcelasFolha.Eof do
        begin
          soma := (Trunc(cdsParcelasFolhaPERCENTUAL.AsFloat * 100) / 100)  + soma;
          cdsParcelasFolha.Next;
        end;

        cdsParcelasFolha.First;
        cdsParcelasFolha.Edit;
        cdsParcelasFolhaPERCENTUAL.AsFloat := cdsParcelasFolhaPERCENTUAL.AsFloat + (100 - soma);
        cdsParcelasFolha.Post;
      end;

      btnSimularParcelasFolha.Enabled := false;
      edtNumParcelasFolha.Enabled := false;
      dtDataVencimentoFolha.Enabled := false;
    end;
  end;

end;

procedure TfrmCadProduto.sbCopiarClick(Sender: TObject);
begin
  with dmProduto do
  begin
    if not (cdsPrdDef.State in [dsEdit, dsInsert]) then
      cdsPrdDef.Edit;

    cdsPrdDefCODUNDCOMPRA.AsString := cdsPrdDefCODUNDCONTROLE.AsString;
    cdsPrdDefCODUNDVENDA.AsString  := cdsPrdDefCODUNDCONTROLE.AsString;
    //
    cdsPrdDefUNDCOMPRA_NOME.AsString := cdsPrdDefUNDCONTROLE_NOME.AsString;
    cdsPrdDefUNDVENDA_NOME.AsString  := cdsPrdDefUNDCONTROLE_NOME.AsString;
  end;
end;

procedure TfrmCadProduto.tsIntegracaoShow(Sender: TObject);
begin
  pGeradorParcela.Enabled := ckIntegracaoFinanceira.Checked;

  dmProduto.cdsParcelasFinan.Close;
  dmProduto.sqlParcelasFinan.ParamByName('CODCOLPRD').AsInteger := dmProduto.cdsPrdCODCOLPRD.AsInteger;
  dmProduto.sqlParcelasFinan.ParamByName('IDPRD').AsInteger := dmProduto.cdsPrdIDPRD.AsInteger;
  dmProduto.cdsParcelasFinan.Open;

  if not dmProduto.cdsParcelasFinan.IsEmpty then
  begin
    btnSimularParcelas.Enabled := false;
    edtNumParcelas.Enabled := false;
    dtDataVencimento.Enabled := false;
  end;

  dmProduto.cdsParcelasFolha.Close;
  dmProduto.sqlParcelasFolha.ParamByName('CODCOLPRD').AsInteger := dmProduto.cdsPrdCODCOLPRD.AsInteger;
  dmProduto.sqlParcelasFolha.ParamByName('IDPRD').AsInteger := dmProduto.cdsPrdIDPRD.AsInteger;
  dmProduto.cdsParcelasFolha.Open;

  if not dmProduto.cdsParcelasFolha.IsEmpty then
  begin
    btnSimularParcelasFolha.Enabled := false;
    edtNumParcelasFolha.Enabled := false;
    dtDataVencimentoFolha.Enabled := false;
  end;

end;

end.
