unit untCadObjetoCheckList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db;

type
  TfrmCadObjetoCheckList = class(TForm)
    Panel2: TPanel;
    Label2: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pnlTrabalho: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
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
  frmCadObjetoCheckList: TfrmCadObjetoCheckList;

implementation

{$R *.dfm}

uses udmObjeto, untFuncoes;

procedure TfrmCadObjetoCheckList.btnCancelarClick(Sender: TObject);
begin
  frmCadObjetoCheckList.Close;
end;

procedure TfrmCadObjetoCheckList.btnConfirmarClick(Sender: TObject);
begin
  with dmObjeto.cdsObjetoCheck do
  begin
    Post;

    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir/editar registro')
    else
    begin
      frmCadObjetoCheckList.Close;
      dmObjeto.dtsObjetoDataChange(Nil, Nil);
    end;
  end;
end;

procedure TfrmCadObjetoCheckList.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmObjeto.cdsObjetoCheck do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
  frmCadObjetoCheckList := Nil;
  Action := caFree;
end;

procedure TfrmCadObjetoCheckList.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

procedure TfrmCadObjetoCheckList.FormShow(Sender: TObject);
begin
  dbDESCRICAO.SetFocus;
end;

end.
