unit untCadCaixinha;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinOffice2013White, dxSkinSilver, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, JvExMask, JvToolEdit, JvDBControls,
  Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, JvExControls, JvLabel, dxGDIPlusClasses,
  JvXPCore, JvXPButtons, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TfrmCadCaixinha = class(TfrmBaseCad)
    PageControl3: TPageControl;
    TabSheet2: TTabSheet;
    Panel3: TPanel;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    DBText1: TDBText;
    Panel7: TPanel;
    GroupBox3: TGroupBox;
    DBText9: TDBText;
    GroupBox6: TGroupBox;
    DBText10: TDBText;
    Informações: TTabSheet;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    DBText5: TDBText;
    Label8: TLabel;
    DBText6: TDBText;
    PageControl2: TPageControl;
    TabSheet3: TTabSheet;
    gbitens: TGroupBox;
    Panel5: TPanel;
    btnEditPed: TJvXPButton;
    btnAddPed: TJvXPButton;
    btnExcluiPed: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    GroupBox4: TGroupBox;
    lblForn: TLabel;
    Label11: TLabel;
    Label9: TLabel;
    DBEdtNomeVendedor_Nome: TDBEdit;
    DBedt_Codven: TDBEdit;
    dbDataEmissao: TJvDBDateEdit;
    dbEdt_CodFilial: TDBEdit;
    DBEdtNomeFilial_NomeFantasia: TDBEdit;
    Label4: TLabel;
    DBText2: TDBText;
    dbEdt_Codcxa: TDBEdit;
    DBEdtNomeCodcxa_Descricao: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    DBedt_Motivo: TDBEdit;
    GroupBox5: TGroupBox;
    DBText3: TDBText;
    Label10: TLabel;
    memObs: TDBMemo;
    DBText4: TDBText;
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDCRMCAIXA: TcxGridDBColumn;
    cxGrid1DBTableView1IDCRMITEM: TcxGridDBColumn;
    cxGrid1DBTableView1IDPRD: TcxGridDBColumn;
    cxGrid1DBTableView1HISTORICOITEM: TcxGridDBColumn;
    cxGrid1DBTableView1DATAITEM: TcxGridDBColumn;
    cxGrid1DBTableView1CODCCUSTO: TcxGridDBColumn;
    cxGrid1DBTableView1PRECOUNITARIO: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1CENTROCUSTO: TcxGridDBColumn;
    GroupBox7: TGroupBox;
    Label12: TLabel;
    DBText7: TDBText;
    Label13: TLabel;
    DBText8: TDBText;
    btnColunas: TJvXPButton;
    btnSalvarGrid: TJvXPButton;
    btnCarregarGrid: TJvXPButton;
    btnGridPadrao: TJvXPButton;
    JvLabel1: TJvLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure DBedt_CodvenExit(Sender: TObject);
    procedure dbEdt_CodFilialExit(Sender: TObject);
    procedure dbEdt_CodcxaExit(Sender: TObject);
    procedure btnAddPedClick(Sender: TObject);
    procedure btnEditPedClick(Sender: TObject);
    procedure btnExcluiPedClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnColunasClick(Sender: TObject);
    procedure btnSalvarGridClick(Sender: TObject);
    procedure btnCarregarGridClick(Sender: TObject);
    procedure btnGridPadraoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pAbreFormItens;
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    function fValidaCampos :boolean; override;
    function pGravar:Boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadCaixinha: TfrmCadCaixinha;

implementation

uses udmCaixinha, untPrincipal, untFuncoes, untCadCaixinhaItens, untColunasGrid;

{$R *.dfm}

procedure TfrmCadCaixinha.DBedt_CodvenExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
     Pesquisa(dmCaixinha.cdsCaixinha,'TVEN','CODVEN',['CODVEN','NOMEVENDEDOR'],
     ['!CODVEN','!NOME'],['Código','Nome'], ' AND CODCOLIGADA ='+ IntToStr(fGetColigada) ,
     Sender);

  DBedt_Codven.Modified := false;
  DBEdtNomeVendedor_Nome.Modified := false;
end;

procedure TfrmCadCaixinha.btnAddPedClick(Sender: TObject);
begin
  inherited;
  if fValidaCampos then
  begin
    pAbreFormItens;
    if dmCaixinha.cdsCaixinhaItens.State <> dsBrowse then
      frmCadCaixinhaItens.btnCancelarClick(self);
     frmCadCaixinhaItens.btnAdicionarClick(self);
  end;
end;

procedure TfrmCadCaixinha.btnCarregarGridClick(Sender: TObject);
begin
  CarregarGrid(cxGrid1DBTableView1, self.Name);
end;

procedure TfrmCadCaixinha.btnColunasClick(Sender: TObject);
begin
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGrid1DBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmCadCaixinha.btnEditPedClick(Sender: TObject);
begin
  inherited;
  if not dmCaixinha.cdsCaixinhaItens.IsEmpty then
    pAbreFormItens;
end;

procedure TfrmCadCaixinha.btnExcluiPedClick(Sender: TObject);
begin
  inherited;
  with dmCaixinha.cdsCaixinhaItens do
  if (FieldByName('IDCRMCAIXA').AsInteger > 0) then
  begin
    Delete;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao excluir registro')
  end;
end;

procedure TfrmCadCaixinha.btnGridPadraoClick(Sender: TObject);
begin
  CarregarGridPadrao(cxGrid1DBTableView1);
end;

procedure TfrmCadCaixinha.btnSalvarGridClick(Sender: TObject);
begin
  SalvarGrid(cxGrid1DBTableView1, self.Name);
end;

procedure TfrmCadCaixinha.dbEdt_CodcxaExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
     Pesquisa(dmCaixinha.cdsCaixinha,'FCXA','CODCXA',['CODCXA','NOMECODCXA', 'SALDOINSTANTANEO'],
     ['!CODCXA','!DESCRICAO', 'SALDOINSTANTANEO'],['Código','Nome'], ' AND CODCOLIGADA ='+ IntToStr(fGetColigada) ,
     Sender);

  dbEdt_Codcxa.Modified := false;
  DBEdtNomeCodcxa_Descricao.Modified := false;

end;

procedure TfrmCadCaixinha.dbEdt_CodFilialExit(Sender: TObject);
begin
  inherited;
  // sinal de exclamação passado para utilizar a função UPPER (oracle case sensitive).
  if TDBEdit(Sender).Modified then
     Pesquisa(dmCaixinha.cdsCaixinha,'GFILIAL','CODFILIAL',['CODFILIAL','NOMEFILIAL'],
     ['!CODFILIAL ','!NOMEFANTASIA'],['Código','Nome'],
     ' AND CODCOLIGADA ='+ IntToStr(fGetColigada) ,
     Sender);

  dbEdt_CodFilial.Modified := false;
  DBEdtNomeFilial_NomeFantasia.Modified := false;
end;

procedure TfrmCadCaixinha.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadCaixinha := nil;
end;

procedure TfrmCadCaixinha.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmCaixinha.cdsCaixinha;
end;

procedure TfrmCadCaixinha.FormShow(Sender: TObject);
begin
  CarregarGrid(cxGrid1DBTableView1, self.Name);

  with dmCaixinha do
  begin
    cdsCaixinhaItens.Close;
    sqlCaixinhaItens.Params[0].AsInteger := cdsCaixinhaCODCOLIGADA.AsInteger;
    sqlCaixinhaItens.Params[1].AsInteger := cdsCaixinhaIDCRMCAIXA.AsInteger;
    cdsCaixinhaItens.Open;

    pTotal;
  end;

  if dbEdt_CodFilial.CanFocus then
    dbEdt_CodFilial.SetFocus;
end;

function TfrmCadCaixinha.fValidaCampos: boolean;
var
  erro : String;
begin
  result := true;
  erro := '';

  if (dbDataEmissao.Text = '') then
    erro := erro + 'Informar a Data de Emissão;'+#13;

  if (dbEdt_CodFilial.Text = '') then
    erro := erro + 'Informar a Filial;'+#13;

  if (dbEdt_Codcxa.Text = '') then
    erro := erro + 'Informar a Conta Caixa;'+#13;

  if (DBedt_Codven.Text = '') then
    erro := erro + 'Informar o Vendedor;'+#13;

  if (DBedt_Motivo.Text = '') then
    erro := erro + 'Informar o Motivo;'+#13;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadCaixinha.pAbreFormItens;
begin
  if (dmCaixinha.cdsCaixinha.State in [dsInsert, dsEdit]) then
    pGravar;

  if frmCadCaixinhaItens <> nil then
  begin
     frmCadCaixinhaItens.Show
  end
  else
  begin
     Application.CreateForm(TfrmCadCaixinhaItens,  frmCadCaixinhaItens);
     frmCadCaixinhaItens.Show;
  end;
end;

procedure TfrmCadCaixinha.pCancelar;
begin
  inherited;
  with dmCaixinha.cdsCaixinha do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadCaixinha.pEditar;
begin
  inherited;
  with dmCaixinha.cdsCaixinha do
    if (FieldByName('IDCRMCAIXA').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadCaixinha.pExcluir;
begin
  inherited;
  with dmCaixinha.cdsCaixinha do
    if (FieldByName('IDCRMCAIXA').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadCaixinha.pGravar: Boolean;
begin
  inherited;
  result := false;
  with dmCaixinha.cdsCaixinha do
  begin
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadCaixinha.pNovo;
begin
  inherited;
  with dmCaixinha.cdsCaixinha do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadCaixinha.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmCaixinha.cdsCaixinha do
  begin
    chv := FieldByName('IDCRMCAIXA').AsInteger;
    Close;
    Open;
    Locate('IDCRMCAIXA', chv, []);
  end;
end;

procedure TfrmCadCaixinha.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A10202.Enabled;
  btnEditar.Enabled := frmprincipal.A10203.Enabled;
  dmCaixinha.dtsCaixinha.AutoEdit := frmprincipal.A10203.Enabled;
  btnExcluir.Enabled := frmprincipal.A10204.Enabled;
  btnConfirmar.Enabled := frmprincipal.A10201.Enabled;
end;

end.
