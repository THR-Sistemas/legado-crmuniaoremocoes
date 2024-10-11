unit untCadCoeficienteItens;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db;

type
  TfrmCadCoeficienteItens = class(TForm)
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
    DBEdit1: TDBEdit;
    Label3: TLabel;
    DBEdit2: TDBEdit;
    Label4: TLabel;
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
  frmCadCoeficienteItens: TfrmCadCoeficienteItens;

implementation

{$R *.dfm}

uses udmCoeficiente, untFuncoes;

procedure TfrmCadCoeficienteItens.btnCancelarClick(Sender: TObject);
begin
  frmCadCoeficienteItens.Close;
end;

procedure TfrmCadCoeficienteItens.btnConfirmarClick(Sender: TObject);
begin
  with dmCoeficiente.cdsCoeficienteItens do
  begin
    Post;

    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir/editar registro')
    else
    begin
      frmCadCoeficienteItens.Close;
      dmCoeficiente.dtsCoeficienteDataChange(Nil, Nil);
    end;
  end;
end;

procedure TfrmCadCoeficienteItens.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmCoeficiente.cdsCoeficienteItens do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
  frmCadCoeficienteItens := Nil;
  Action := caFree;
end;

procedure TfrmCadCoeficienteItens.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

procedure TfrmCadCoeficienteItens.FormShow(Sender: TObject);
begin
  dbPOSICAO.SetFocus;
end;

end.
