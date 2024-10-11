unit untVisaoCaixinha;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,  Data.SqlExpr,
  dxSkinOffice2013White, dxSkinSilver, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, cxImageComboBox,
  Vcl.ImgList;

type
  TfrmVisaoCaixinha = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDCRMCAIXA: TcxGridDBColumn;
    cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1CODVEN: TcxGridDBColumn;
    cxGrid1DBTableView1CODCXA: TcxGridDBColumn;
    cxGrid1DBTableView1MOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1OBSERVACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEVENDEDOR: TcxGridDBColumn;
    cxGrid1DBTableView1NOMECODCXA: TcxGridDBColumn;
    cxGrid1DBTableView1NOMECOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1SALDOINSTANTANEO: TcxGridDBColumn;
    cxGrid1DBTableView1STATUSDESC: TcxGridDBColumn;
    cxImageList1: TcxImageList;
    JvXPButton2: TJvXPButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    procedure pAbrirTela;
  end;

var
  frmVisaoCaixinha: TfrmVisaoCaixinha;

implementation

uses udmCaixinha, untPrincipal, untFuncoes, untCadCaixinha;

{$R *.dfm}

procedure TfrmVisaoCaixinha.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadCaixinha <> nil then
    frmCadCaixinha.Close;
  frmVisaoCaixinha := nil;
  dmCaixinha.Free;
end;

procedure TfrmVisaoCaixinha.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmCaixinha, dmCaixinha);
  cdsPad := dmCaixinha.cdsCaixinha;
  SqlPad := dmCaixinha.sqlCaixinha;
  Tabela := 'CRMCAIXA';
end;

procedure TfrmVisaoCaixinha.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
end;

procedure TfrmVisaoCaixinha.pAbrirTela;
begin
   pAbreCadastro(TfrmCadCaixinha,frmCadCaixinha);
end;

procedure TfrmVisaoCaixinha.pEditar;
begin
  inherited;
  if (dmCaixinha.cdsCaixinha.RecNo <= 0) then
    Exit;

  pAbrirTela;
  if dmCaixinha.cdsCaixinha.State <> dsBrowse then
    frmCadCaixinha.btnCancelarClick(self);
end;

procedure TfrmVisaoCaixinha.pExcluir;
var
 qAux :TSQLQuery;
begin
  inherited;
  with dmCaixinha.cdsCaixinha do
  begin
    CriaQuery(qAux);
    qAux.SQL.Add(' DELETE FROM CRMCAIXAITEM WHERE CODCOLIGADA = '+ fieldbyname('CODCOLIGADA').AsString +
                 ' AND IDCRMCAIXA ='+ fieldbyname('IDCRMCAIXA').AsString );
    qAux.ExecSQL(true);
    FreeAndNil(qAux);
    Delete;
    if ApplyUpdates(0) > 0 then
      raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;

procedure TfrmVisaoCaixinha.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoCaixinha.pRefresh;
var
  chv :Integer;
begin
  inherited;
  chv := -1;
  with dmCaixinha.cdsCaixinha do
  begin
    if Active then
      chv := FieldByName('IDCRMCAIXA').AsInteger;

    Close;
    dmCaixinha.sqlCaixinha.Params[0].AsInteger := fGetColigada;
    Open;
    if (chv > -1) then
      Locate('IDCRMCAIXA', chv, []);
  end;
  pRegistros;
end;

procedure TfrmVisaoCaixinha.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A10202.Enabled;
  btnEditar.Enabled := frmprincipal.A10203.Enabled;
  dmCaixinha.dtsCaixinha.AutoEdit := frmprincipal.A10203.Enabled;
  btnExcluir.Enabled := frmprincipal.A10204.Enabled;
  panel1.Enabled := frmprincipal.A10205.Enabled;
end;

end.
