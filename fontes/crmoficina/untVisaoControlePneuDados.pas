unit untVisaoControlePneuDados;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  Vcl.ComCtrls, JvExComCtrls, JvDateTimePicker, JvDBDateTimePicker, Vcl.ExtCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Data.DB,
  Datasnap.DBClient;

type
  TfrmVisaoControlePneuDados = class(TForm)
    Panel1: TPanel;
    dtDataProcesso: TJvDBDateTimePicker;
    Label17: TLabel;
    dbedt_kmAtual: TDBEdit;
    Label32: TLabel;
    pMenu: TPanel;
    btnCancelar: TJvXPButton;
    btnConfirmar: TJvXPButton;
    cdsDados: TClientDataSet;
    cdsDadosDATA: TDateField;
    cdsDadosKM: TIntegerField;
    dtsDados: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVisaoControlePneuDados: TfrmVisaoControlePneuDados;

implementation

uses udmControlePneu;

{$R *.dfm}

procedure TfrmVisaoControlePneuDados.btnCancelarClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmVisaoControlePneuDados.btnConfirmarClick(Sender: TObject);
begin
  if cdsDadosDATA.AsDateTime = 0 then
  begin
    ShowMessage('Data do Processo não informada');
    exit;
  end;

  if cdsDadosKM.AsInteger = 0 then
  begin
    ShowMessage('KM atual do pneu não informado');
    exit;
  end;

  if cdsDados.State in [dsEdit, dsInsert] then
  begin
    cdsDados.Post;
   // dmControlePneu.dataTroca := cdsDadosDATA.AsDateTime;
    dmControlePneu.KmTroca := cdsDadosKM.AsInteger;
    self.Close;
  end;
end;

procedure TfrmVisaoControlePneuDados.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  cdsDados.Close;
  frmVisaoControlePneuDados := nil;
  Action := caFree;
end;

procedure TfrmVisaoControlePneuDados.FormCreate(Sender: TObject);
begin
  cdsDados.CreateDataSet;
end;

end.

