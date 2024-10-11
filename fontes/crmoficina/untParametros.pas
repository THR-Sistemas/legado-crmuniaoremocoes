unit untParametros;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters,dxSkinscxPCPainter, cxPCdxBarPopupMenu, Vcl.StdCtrls,
  Vcl.DBCtrls, cxPC, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons,
  Vcl.ExtCtrls,DB, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxContainer, cxGroupBox,
  Vcl.Mask, JvDBLookup, JvExMask, JvToolEdit, JvDBControls, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkiniMaginary, JvBaseDlg, JvSelectDirectory;

type
  TfrmParametros = class(TfrmBase)
    Panel2: TPanel;
    Label2: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    TabSheet2: TTabSheet;
    Label10: TLabel;
    Label1: TLabel;
    lcbCODTMVBaixa: TJvDBLookupCombo;
    lcbCODTMVBaixa2: TJvDBLookupCombo;
    lcbCODTMVSolicitacao2: TJvDBLookupCombo;
    lcbCODTMVSolicitacao: TJvDBLookupCombo;
    TabSheet3: TTabSheet;
    Label4: TLabel;
    lcbUNIDADE: TJvDBLookupCombo;
    lcbUNIDADE2: TJvDBLookupCombo;
    Label3: TLabel;
    lcbIdClasse: TJvDBLookupCombo;
    lcbDescricaoClasse: TJvDBLookupCombo;
    Label5: TLabel;
    bdePastaAnexos: TDBEdit;
    btnSearch: TJvXPButton;
    openDlg: TOpenDialog;
    JvSelectDirectory1: TJvSelectDirectory;
    btnSearch2: TJvXPButton;
    bdePastaAnexosObjeto: TDBEdit;
    Label6: TLabel;
    tsEmail: TTabSheet;
    dbeServidorSMTP: TDBEdit;
    Label7: TLabel;
    dbeUsuario: TDBEdit;
    Label8: TLabel;
    Label9: TLabel;
    dbeSenha: TDBEdit;
    Label11: TLabel;
    dbePorta: TDBEdit;
    ckUtilizaAutenticacao: TDBCheckBox;
    Label12: TLabel;
    dbeHorarioAutomatico: TDBEdit;
    Bevel1: TBevel;
    Label13: TLabel;
    bdeDestinatarioAutomatico: TDBEdit;
    TabSheet4: TTabSheet;
    DBEdit1: TDBEdit;
    JvXPButton1: TJvXPButton;
    Label14: TLabel;
    Label15: TLabel;
    edtNumRecapagens: TDBEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormPaint(Sender: TObject);
    procedure lcbCODTMVBaixaChange(Sender: TObject);
    procedure lcbCODTMVBaixa2Change(Sender: TObject);
    procedure lcbCODTMVSolicitacaoChange(Sender: TObject);
    procedure lcbCODTMVSolicitacao2Change(Sender: TObject);
    procedure lcbCODTMVBaixaEnter(Sender: TObject);
    procedure lcbCODTMVBaixa2Enter(Sender: TObject);
    procedure lcbCODTMVSolicitacaoEnter(Sender: TObject);
    procedure lcbCODTMVSolicitacao2Enter(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure lcbUNIDADEEnter(Sender: TObject);
    procedure lcbUNIDADE2Enter(Sender: TObject);
    procedure lcbUNIDADE2Change(Sender: TObject);
    procedure lcbUNIDADEChange(Sender: TObject);
    procedure lcbIdClasseChange(Sender: TObject);
    procedure lcbDescricaoClasseChange(Sender: TObject);
    procedure lcbIdClasseEnter(Sender: TObject);
    procedure lcbDescricaoClasseEnter(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure btnSearch2Click(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmParametros: TfrmParametros;

implementation

{$R *.dfm}

uses udmPrincipal,untFuncoes, udmParametros;

procedure TfrmParametros.btnCancelarClick(Sender: TObject);
begin
  inherited;
   if dmParametros.cdsParametros.State in [dsInsert,dsEdit]  then
    dmParametros.cdsParametros.Cancel;
end;

procedure TfrmParametros.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if dmParametros.cdsParametros.State in [dsInsert,dsEdit]  then
    dmParametros.cdsParametros.Post;

  dmPrincipal.cdsParametros.Close;
  dmPrincipal.cdsParametros.Params[0].Value := fGetColigada;
  dmPrincipal.cdsParametros.Open;
  close;
end;

procedure TfrmParametros.btnSearch2Click(Sender: TObject);
begin
  inherited;
  if JvSelectDirectory1.Execute() then
  begin
    dmParametros.cdsParametros.Edit;
    dmParametros.cdsParametros.FieldByName('CAMINHOANEXOSOBJETO').AsString :=  JvSelectDirectory1.Directory;
  end;
end;

procedure TfrmParametros.btnSearchClick(Sender: TObject);
begin
  inherited;
  if JvSelectDirectory1.Execute() then
  begin
    dmParametros.cdsParametros.Edit;
    dmParametros.cdsParametros.FieldByName('CAMINHOANEXOS').AsString :=  JvSelectDirectory1.Directory;
  end;
end;

procedure TfrmParametros.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmParametros := nil;
  FreeAndNil(dmParametros);
end;

procedure TfrmParametros.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmParametros,dmParametros);

  With dmParametros do
  begin
    cdsParametros.Close;
    cdsParametros.Params[0].Value := fGetColigada;
    cdsParametros.Open;
  end;

  //TabSheet3.TabVisible := False;
  pgcPrincipal.ActivePageIndex := 0;
end;

procedure TfrmParametros.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;

  if Key = VK_F2 then
    pgcPrincipal.ActivePageIndex := 0
  else if Key = VK_F3 then
    pgcPrincipal.ActivePageIndex := 1
  else if Key = VK_F4 then
    pgcPrincipal.ActivePageIndex := 2
  else if Key = VK_F5 then
    pgcPrincipal.ActivePageIndex := 3;

//  pgcPrincipalChange(Nil);
end;

procedure TfrmParametros.FormPaint(Sender: TObject);
begin
  inherited;
  self.Top := fAjustaTop(self.Height);
end;



procedure TfrmParametros.JvXPButton1Click(Sender: TObject);
begin
  inherited;
  if JvSelectDirectory1.Execute() then
  begin
    dmParametros.cdsParametros.Edit;
    dmParametros.cdsParametros.FieldByName('CAMINHOANEXODESPESA').AsString :=  JvSelectDirectory1.Directory;
  end;
end;

procedure TfrmParametros.lcbCODTMVBaixa2Change(Sender: TObject);
begin
  inherited;

  lcbCODTMVBaixa.KeyValue := lcbCODTMVBaixa2.KeyValue;
end;

procedure TfrmParametros.lcbCODTMVBaixa2Enter(Sender: TObject);
begin
  inherited;

  with dmParametros do
  begin
    cdsTTMV.Close;
    sqlTTMV.CommandText := ' SELECT CODTMV, NOME FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' ORDER BY NOME ';
    cdsTTMV.Open;
  end;
end;

procedure TfrmParametros.lcbCODTMVBaixaChange(Sender: TObject);
begin
  inherited;

  lcbCODTMVBaixa2.KeyValue := lcbCODTMVBaixa.KeyValue;
end;

procedure TfrmParametros.lcbCODTMVBaixaEnter(Sender: TObject);
begin
  inherited;

  with dmParametros do
  begin
    cdsTTMV.Close;
    sqlTTMV.CommandText := ' SELECT CODTMV, NOME FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' ORDER BY CODTMV ';
    cdsTTMV.Open;
  end;
end;

procedure TfrmParametros.lcbCODTMVSolicitacao2Change(Sender: TObject);
begin
  inherited;

  lcbCODTMVSolicitacao.KeyValue := lcbCODTMVSolicitacao2.KeyValue;
end;

procedure TfrmParametros.lcbCODTMVSolicitacao2Enter(Sender: TObject);
begin
  inherited;

  with dmParametros do
  begin
    cdsTTMV.Close;
    sqlTTMV.CommandText := ' SELECT CODTMV, NOME FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' ORDER BY NOME ';
    cdsTTMV.Open;
  end;
end;

procedure TfrmParametros.lcbCODTMVSolicitacaoChange(Sender: TObject);
begin
  inherited;

  lcbCODTMVSolicitacao2.KeyValue := lcbCODTMVSolicitacao.KeyValue;
end;

procedure TfrmParametros.lcbCODTMVSolicitacaoEnter(Sender: TObject);
begin
  inherited;

  with dmParametros do
  begin
    cdsTTMV.Close;
    sqlTTMV.CommandText := ' SELECT CODTMV, NOME FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' ORDER BY CODTMV ';
    cdsTTMV.Open;
  end;
end;

procedure TfrmParametros.lcbDescricaoClasseChange(Sender: TObject);
begin
  inherited;
  lcbIdClasse.KeyValue := lcbDescricaoClasse.KeyValue;
end;

procedure TfrmParametros.lcbDescricaoClasseEnter(Sender: TObject);
begin
  inherited;
  with dmParametros do
  begin
    cdsClasseOS.Close;
    cdsClasseOS.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsClasseOS.Open;
  end;
end;

procedure TfrmParametros.lcbIdClasseChange(Sender: TObject);
begin
  inherited;
  lcbDescricaoClasse.KeyValue := lcbIdClasse.KeyValue;
end;

procedure TfrmParametros.lcbIdClasseEnter(Sender: TObject);
begin
  inherited;
  with dmParametros do
  begin
    cdsClasseOS.Close;
    cdsClasseOS.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsClasseOS.Open;
  end;
end;

procedure TfrmParametros.lcbUNIDADE2Change(Sender: TObject);
begin
  inherited;

  lcbUNIDADE.KeyValue := lcbUNIDADE2.KeyValue;
end;

procedure TfrmParametros.lcbUNIDADE2Enter(Sender: TObject);
begin
  inherited;

  with dmParametros do
  begin
    cdsTUND.Close;
    sqlTUND.CommandText := ' SELECT CODUND, DESCRICAO FROM TUND ORDER BY DESCRICAO ';
    cdsTUND.Open;
  end;
end;

procedure TfrmParametros.lcbUNIDADEChange(Sender: TObject);
begin
  inherited;

  lcbUNIDADE2.KeyValue := lcbUNIDADE.KeyValue;
end;

procedure TfrmParametros.lcbUNIDADEEnter(Sender: TObject);
begin
  inherited;

  with dmParametros do
  begin
    cdsTUND.Close;
    sqlTUND.CommandText := ' SELECT CODUND, DESCRICAO FROM TUND ORDER BY CODUND ';
    cdsTUND.Open;
  end;
end;

end.
