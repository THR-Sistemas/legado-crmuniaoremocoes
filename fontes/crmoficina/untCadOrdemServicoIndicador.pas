unit untCadOrdemServicoIndicador;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db,
  Vcl.ComCtrls;

type
  TfrmCadOrdemServicoIndicador = class(TForm)
    pnlTrabalho: TPanel;
    Panel2: TPanel;
    Label4: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    Label32: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    dbedt_DESCRICAOPLANO: TDBEdit;
    dbedt_CODUND: TDBEdit;
    dbedt_POSICAOLIMITE: TDBEdit;
    db_POSICAOTOLERANCIA: TDBEdit;
    Label5: TLabel;
    dbedt_POSICAOATUAL: TDBEdit;
    Label2: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    function fValidaCampos: Boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadOrdemServicoIndicador: TfrmCadOrdemServicoIndicador;

implementation

{$R *.dfm}

uses untFuncoes, udmOrdemServico, udmPrincipal;

procedure TfrmCadOrdemServicoIndicador.btnCancelarClick(Sender: TObject);
begin
  with dmOrdemServico.cdsOSProduto do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
      frmCadOrdemServicoIndicador.Close;
    end
    else
      frmCadOrdemServicoIndicador.Close;
end;

procedure TfrmCadOrdemServicoIndicador.btnConfirmarClick(Sender: TObject);
var
    CodColigada, IdOrdemServico, IdObjetoIndicador:Integer;
    posicaoAtual:Real;
begin
  if not fValidaCampos then
    Exit;

  with dmOrdemServico.cdsOSIndicador do
  begin

    CodColigada := FieldByName('CODCOLIGADA').AsInteger;
    IdOrdemServico := FieldByName('IDCRMORDEMSERVICO').AsInteger;
    IdObjetoIndicador := FieldByName('IDCRMOBJETOINDICADORUSO').AsInteger;
    posicaoAtual := FieldByName('POSICAOATUAL').AsFloat;

    Post;

    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir/editar registro')
    else
    begin
      dmOrdemServico.atualizaPosicaoAtualIndicadores(codColigada,IdOrdemServico,IdObjetoIndicador,posicaoAtual);
      frmCadOrdemServicoIndicador.Close;
      dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);
    end;

  end;
end;

procedure TfrmCadOrdemServicoIndicador.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmOrdemServico do
  begin
    cdsOSIndicador.Close;
    sqlOSIndicador.Params[0].AsInteger := fGetColigada;
    sqlOSIndicador.Params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
    cdsOSIndicador.Open;
  end;

  frmCadOrdemServicoIndicador := Nil;
  Action := caFree;
end;

procedure TfrmCadOrdemServicoIndicador.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

function TfrmCadOrdemServicoIndicador.fValidaCampos: Boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbedt_POSICAOATUAL.Text) = '' then
      Erro := Erro + 'Posição Atual' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

end.
