unit untCadCaixinhaItens;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls, Data.DB,
  Vcl.ExtCtrls, JvExMask, JvToolEdit, JvDBControls, Vcl.Mask, Vcl.DBCtrls;

type
  TfrmCadCaixinhaItens = class(TfrmBaseCad)
    PageControl2: TPageControl;
    tsDados: TTabSheet;
    GroupBox1: TGroupBox;
    dbedt_CodigoPrd: TDBEdit;
    dbEdt_NomeFantasia: TDBEdit;
    Label4: TLabel;
    Label3: TLabel;
    dbedtPrcUnitario: TDBEdit;
    Label9: TLabel;
    dbData: TJvDBDateEdit;
    Label10: TLabel;
    DBEdt_CodCCusto: TDBEdit;
    DbedtCusto_Nome: TDBEdit;
    Label5: TLabel;
    dbedt_Obs: TDBEdit;
    lblHistorico: TLabel;
    procedure dbedt_CodigoPrdExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tsDadosShow(Sender: TObject);
    procedure DBEdt_CodCCustoExit(Sender: TObject);
  private
    { Private declarations }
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
  frmCadCaixinhaItens: TfrmCadCaixinhaItens;

implementation

uses udmCaixinha, untCadCaixinha, untFuncoes, untPrincipal;

{$R *.dfm}

procedure TfrmCadCaixinhaItens.DBEdt_CodCCustoExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
     Pesquisa(dmCaixinha.cdsCaixinhaItens,'GCCUSTO','CODCCUSTO',['CODCCUSTO','CENTROCUSTO'],
     ['!CODCCUSTO','!NOME'],['Código','Nome'], ' AND CODCOLIGADA ='+ IntToStr(fGetColigada) ,
     Sender);

  DBEdt_CodCCusto.Modified := false;
  DbedtCusto_Nome.Modified := false;
end;

procedure TfrmCadCaixinhaItens.dbedt_CodigoPrdExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
     Pesquisa(dmCaixinha.cdsCaixinhaItens,'TPRODUTO','IDPRD', ['CODIGOPRD','NOMEFANTASIA', 'IDPRD'],
     ['!CODIGOPRD','!NOMEFANTASIA', 'IDPRD'],['Código','Nome'], ' INATIVO = 0 AND CODCOLPRD ='+ IntToStr(fGetColigada) ,
     Sender);

  dbedt_CodigoPrd.Modified := false;
  dbEdt_NomeFantasia.Modified := false;

end;

procedure TfrmCadCaixinhaItens.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmCadCaixinhaItens := nil;
end;

procedure TfrmCadCaixinhaItens.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmCaixinha.cdsCaixinhaItens;
end;

procedure TfrmCadCaixinhaItens.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadCaixinhaItens.fValidaCampos: boolean;
var
  erro : String;
begin
  result := true;
  erro := '';
  if (dbedt_CodigoPrd.Text = '') then
    erro := erro + 'Informar o Produto;'+#13;

  if (dbedtPrcUnitario.Text = '') then
    erro := erro + 'Informar o Valor;'+#13;

  if dbData.Date <= 0 then
    erro := erro + 'Informar a Data;'+#13;


  if (DBEdt_CodCCusto.Text = '')  then
     erro := erro + 'Informar a Centro de Custo;'+#13;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;

end;

procedure TfrmCadCaixinhaItens.pCancelar;
begin
  inherited;
  with dmCaixinha.cdsCaixinhaItens do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadCaixinhaItens.pEditar;
begin
  inherited;
  with dmCaixinha.cdsCaixinhaItens do
    if (FieldByName('IDCRMITEM').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadCaixinhaItens.pExcluir;
begin
  inherited;
  with dmCaixinha.cdsCaixinhaItens do
    if (FieldByName('IDCRMITEM').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadCaixinhaItens.pGravar: Boolean;
begin
  result := false;
  with dmCaixinha.cdsCaixinhaItens do
  begin
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');

    result := true;
  end;
  dmCaixinha.pTotal;

end;

procedure TfrmCadCaixinhaItens.pNovo;
begin
  inherited;
  with dmCaixinha.cdsCaixinhaItens do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadCaixinhaItens.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmCaixinha.cdsCaixinhaItens do
  begin
    chv := FieldByName('IDCRMITEM').AsInteger;
    Close;
    Open;
    Locate('IDCRMITEM', chv, []);
  end;
end;

procedure TfrmCadCaixinhaItens.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A10202.Enabled;
  btnEditar.Enabled := frmprincipal.A10203.Enabled;
  dmCaixinha.dtsCaixinha.AutoEdit := frmprincipal.A10203.Enabled;
  btnExcluir.Enabled := frmprincipal.A10204.Enabled;
  btnConfirmar.Enabled := frmprincipal.A10201.Enabled;
end;

procedure TfrmCadCaixinhaItens.tsDadosShow(Sender: TObject);
begin
  if dbedt_CodigoPrd.CanFocus then
    dbedt_CodigoPrd.SetFocus;
end;

end.
