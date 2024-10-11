unit untCadEixoPosicao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db;

type
  TfrmCadEixoPosicao = class(TForm)
    Panel2: TPanel;
    Label2: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pnlTrabalho: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
    Label1: TLabel;
    dbPOSICAO: TDBEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadEixoPosicao: TfrmCadEixoPosicao;

implementation

{$R *.dfm}

uses udmEixo, untFuncoes;

procedure TfrmCadEixoPosicao.btnCancelarClick(Sender: TObject);
begin
  frmCadEixoPosicao.Close;
end;

procedure TfrmCadEixoPosicao.btnConfirmarClick(Sender: TObject);
begin
  with dmEixo.cdsEixoPosicao do
  begin
    Post;

    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir/editar registro')
    else
    begin
      frmCadEixoPosicao.Close;
      dmEixo.dtsEixoDataChange(Nil, Nil);
    end;
  end;
end;

procedure TfrmCadEixoPosicao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmEixo.cdsEixoPosicao do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
  frmCadEixoPosicao := Nil;
  Action := caFree;
end;

procedure TfrmCadEixoPosicao.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

procedure TfrmCadEixoPosicao.FormShow(Sender: TObject);
begin
  dbPOSICAO.SetFocus;
end;

end.
