unit untCadPlanoManutencaoProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db,
  Vcl.ComCtrls;

type
  TfrmCadPlanoManutencaoProduto = class(TForm)
    pnlTrabalho: TPanel;
    Label6: TLabel;
    dbID: TDBEdit;
    Label32: TLabel;
    dbedt_CODIGOPRD: TDBEdit;
    dbedt_DESCRICAO: TDBEdit;
    Label1: TLabel;
    dbedt_codund: TDBEdit;
    dbedtcodund_descricao: TDBEdit;
    Label3: TLabel;
    dbQtd: TDBEdit;
    Panel2: TPanel;
    Label4: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    Label5: TLabel;
    dbedt_CODLOC: TDBEdit;
    dbedtLOCALESTOQUE_NOME: TDBEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbedt_codundExit(Sender: TObject);
    procedure dbedt_CODIGOPRDExit(Sender: TObject);
    procedure dbedt_CODLOCExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadPlanoManutencaoProduto: TfrmCadPlanoManutencaoProduto;

implementation

{$R *.dfm}

uses untFuncoes, udmPlanoManutencao;

procedure TfrmCadPlanoManutencaoProduto.btnCancelarClick(Sender: TObject);
begin
  frmCadPlanoManutencaoProduto.Close;
end;

procedure TfrmCadPlanoManutencaoProduto.btnConfirmarClick(Sender: TObject);
begin
  with dmPlanoManutencao.cdsPlanoProduto do
  begin
    Post;

    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir/editar registro')
    else
    begin
      frmCadPlanoManutencaoProduto.Close;
      dmPlanoManutencao.dtsPlanoManutencaoDataChange(Nil, Nil);
    end;
  end;
end;

procedure TfrmCadPlanoManutencaoProduto.dbedt_CODIGOPRDExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmPlanoManutencao.cdsPlanoProduto, 'TPRD','CODIGOPRD',['CODIGOPRD','DESCRICAO', 'IDPRD'],['CODIGOPRD','DESCRICAO', 'IDPRD'],['Código','Descrição'], '', Sender, false, True);
    with dmPlanoManutencao do
    begin
      if existeProduto(cdsPlanoProdutoCODCOLIGADA.AsInteger,
                       cdsPlanoProdutoIDCRMPLANOMANUTENCAO.AsInteger,
                       cdsPlanoProdutoIDPRD.AsInteger,
                       cdsPlanoProdutoIDCRMPLANOMANUTENCAOPRODUTO.AsInteger) then
      begin
        Application.MessageBox('Produto já cadastrado para este Plano.','CRMi', MB_ICONWARNING);
        if not (cdsPlanoProduto.State in [dsInsert,dsEdit]) then cdsPlanoProduto.Edit;
        cdsPlanoProdutoIDPRD.Clear;
        cdsPlanoProdutoCODIGOPRD.Clear;
        cdsPlanoProdutoDESCRICAO.Clear;
        dbedt_CODIGOPRD.SetFocus;
      end;

    end;

  end;

  dbedt_CODIGOPRD.Modified := false;
  dbedt_DESCRICAO.Modified := false;
end;

procedure TfrmCadPlanoManutencaoProduto.dbedt_CODLOCExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmPlanoManutencao.cdsPlanoProduto, 'TLOC','CODLOC',['CODLOC','NOMELOCALESTOQUE'],['CODLOC','NOME'],['Código','Nome'], ' AND CODFILIAL = ' + dmPlanoManutencao.cdsPlanoManutencaoCODFILIAL.AsString, Sender, false, false);

  dbedt_CODLOC.Modified := false;
  dbedtLOCALESTOQUE_NOME.Modified := false;
end;

procedure TfrmCadPlanoManutencaoProduto.dbedt_codundExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmPlanoManutencao.cdsPlanoProduto, 'TUND','CODUND',['CODUND','DESCRICAOUND'],['CODUND','DESCRICAO'],['Código','Nome'], '', Sender, false, false);

  dbedt_codund.Modified := false;
  dbedtcodund_descricao.Modified := false;
end;

procedure TfrmCadPlanoManutencaoProduto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmPlanoManutencao.cdsPlanoProduto do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;

  frmCadPlanoManutencaoProduto := Nil;
  Action := caFree;
end;

procedure TfrmCadPlanoManutencaoProduto.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

procedure TfrmCadPlanoManutencaoProduto.FormShow(Sender: TObject);
begin
  dbedt_CODIGOPRD.SetFocus;
end;

end.
