unit untCadManObjeto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db;

type
  TfrmCadManObjeto = class(TForm)
    Panel2: TPanel;
    Label2: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pnlTrabalho: TPanel;
    dbedt_IDCRMOBJETO: TDBEdit;
    dbedtObjetoOBJETO_DESCRICAO: TDBEdit;
    Label8: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbedt_IDCRMOBJETOExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadManObjeto: TfrmCadManObjeto;

implementation

{$R *.dfm}

uses udmMan, untFuncoes;

procedure TfrmCadManObjeto.btnCancelarClick(Sender: TObject);
begin
  frmCadManObjeto.Close;
end;

procedure TfrmCadManObjeto.btnConfirmarClick(Sender: TObject);
begin
  with dmMan.cdsManObjeto do
  begin
    Post;

    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir/editar registro')
    else
    begin
      frmCadManObjeto.Close;
      dmMan.dtsManDataChange(Nil, Nil);
    end;
  end;
end;

procedure TfrmCadManObjeto.dbedt_IDCRMOBJETOExit(Sender: TObject);
begin

  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmMan.cdsManObjeto, 'CRMOBJETO','IDCRMOBJETO',['IDCRMOBJETO','DESCRICAOOBJETO', 'PREFIXO', 'PLACA', 'CODCCUSTO', 'CODFILIAL'],['IDCRMOBJETO','DESCRICAO', 'PREFIXO', 'PLACA', 'CODCCUSTO', 'CODFILIAL'],['Código','Descrição', 'Prefixo', 'Placa', 'Centro de Custo', 'Filial'],
    '  ', Sender, false, True);
  end;

  dbedt_IDCRMOBJETO.Modified := false;
  dbedtObjetoOBJETO_DESCRICAO.Modified := false;
end;

procedure TfrmCadManObjeto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmMan.cdsManObjeto do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
  frmCadManObjeto := Nil;
  Action := caFree;
end;

procedure TfrmCadManObjeto.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

end.
