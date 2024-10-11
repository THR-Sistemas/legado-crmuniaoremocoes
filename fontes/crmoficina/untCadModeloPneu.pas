unit untCadModeloPneu;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db,
  Vcl.ComCtrls;

type
  TfrmCadModeloPneu = class(TForm)
    pnlTrabalho: TPanel;
    Label6: TLabel;
    dbID: TDBEdit;
    Label32: TLabel;
    dbedt_DESCRICAO: TDBEdit;
    Panel2: TPanel;
    Label4: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    function fValidaCampos: Boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadModeloPneu: TfrmCadModeloPneu;

implementation

{$R *.dfm}

uses untFuncoes, udmMarcaPneu, udmPrincipal;

procedure TfrmCadModeloPneu.btnCancelarClick(Sender: TObject);
begin
  with dmMarcaPneu.cdsModeloPneu do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
      frmCadModeloPneu.Close;
    end
    else
      frmCadModeloPneu.Close;
end;

procedure TfrmCadModeloPneu.btnConfirmarClick(Sender: TObject);
begin
  if not fValidaCampos then
    Exit;

  with dmMarcaPneu.cdsModeloPneu do
  begin
    Post;

    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir/editar registro')
    else
    begin
      frmCadModeloPneu.Close;
      dmMarcaPneu.dtsMarcaPneuDataChange(Nil, Nil);
    end;
  end;
end;

procedure TfrmCadModeloPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmMarcaPneu do
  begin
    cdsModeloPneu.Close;
    sqlModeloPneu.Params[0].AsInteger := cdsMarcaPneuCODCOLIGADA.AsInteger;
    sqlModeloPneu.Params[1].AsInteger := cdsMarcaPneuIDCRMMARCAPNEU.AsInteger;
    cdsModeloPneu.Open;
  end;

  frmCadModeloPneu := Nil;
  Action := caFree;
end;

procedure TfrmCadModeloPneu.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

procedure TfrmCadModeloPneu.FormShow(Sender: TObject);
begin
 if dbedt_DESCRICAO.CanFocus then
   dbedt_DESCRICAO.SetFocus;
end;

function TfrmCadModeloPneu.fValidaCampos: Boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbedt_DESCRICAO.Text) = '' then
    Erro := Erro + 'Descrição' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

end.
