unit untCadOrdemServicoProblema;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db,
  Vcl.ComCtrls;

type
  TfrmCadOrdemServicoProblema = class(TForm)
    pnlTrabalho: TPanel;
    Label6: TLabel;
    dbID: TDBEdit;
    Label32: TLabel;
    dbedt_IDCRMPROBLEMA: TDBEdit;
    dbedt_DESCRICAO: TDBEdit;
    Panel2: TPanel;
    Label4: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    Label38: TLabel;
    dbmObs: TDBMemo;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbedt_IDCRMPROBLEMAExit(Sender: TObject);
    function fValidaCampos: Boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadOrdemServicoProblema: TfrmCadOrdemServicoProblema;

implementation

{$R *.dfm}

uses untFuncoes, udmOrdemServico, udmPrincipal;

procedure TfrmCadOrdemServicoProblema.btnCancelarClick(Sender: TObject);
begin
  with dmOrdemServico.cdsOSProblema do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
      frmCadOrdemServicoProblema.Close;
    end
    else
      frmCadOrdemServicoProblema.Close;
end;

procedure TfrmCadOrdemServicoProblema.btnConfirmarClick(Sender: TObject);

  function ProblemaJaCadastrado: Boolean;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT * FROM CRMORDEMSERVICOPROBLEMA ' +
                             '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                             '    AND IDCRMPROBLEMA = ' + IntToStr(dmOrdemServico.cdsOSProblemaIDCRMPROBLEMA.AsInteger) +
                             '    AND IDCRMORDEMSERVICO = ' + IntToStr(dmOrdemServico.cdsOSProblemaIDCRMORDEMSERVICO.AsInteger);
      sqlAux1.Open;

      Result := not sqlAux1.IsEmpty;
    end;
  end;

begin
  if not fValidaCampos then
    Exit;

  with dmOrdemServico.cdsOSProblema do
  begin
    if ProblemaJaCadastrado then
    begin
      Application.MessageBox('Atenção, item já lançado na Ordem atual!', 'CRMi', MB_ICONWARNING);
      Exit;
    end;

    Post;

    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir/editar registro')
    else
    begin
      frmCadOrdemServicoProblema.Close;
      dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);
    end;
  end;
end;

procedure TfrmCadOrdemServicoProblema.dbedt_IDCRMPROBLEMAExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsOSProblema, 'CRMPROBLEMA','IDCRMPROBLEMA',['IDCRMPROBLEMA', 'DESCRICAO'],['IDCRMPROBLEMA','DESCRICAO'],['Código','Descrição'], '', Sender, false, True);

  dbedt_IDCRMPROBLEMA.Modified := false;
  dbedt_DESCRICAO.Modified := false;
end;

procedure TfrmCadOrdemServicoProblema.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmOrdemServico do
  begin
    cdsOSProblema.Close;
    sqlOSProblema.Params[0].AsInteger := fGetColigada;
    sqlOSProblema.Params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
    cdsOSProblema.Open;
  end;

  frmCadOrdemServicoProblema := Nil;
  Action := caFree;
end;

procedure TfrmCadOrdemServicoProblema.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

procedure TfrmCadOrdemServicoProblema.FormShow(Sender: TObject);
begin
  dbedt_IDCRMPROBLEMA.SetFocus;
end;

function TfrmCadOrdemServicoProblema.fValidaCampos: Boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbedt_IDCRMPROBLEMA.Text) = '' then
    Erro := Erro + 'Problema' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

end.
