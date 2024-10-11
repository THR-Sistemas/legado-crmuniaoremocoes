unit untClonagemPlanoManutencao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls;

type
  TfrmClonagemPlanoManutencao = class(TForm)
    Panel2: TPanel;
    Label4: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pnlTrabalho: TPanel;
    Label32: TLabel;
    Label1: TLabel;
    Label5: TLabel;
    lcbFilial: TDBLookupComboBox;
    lcbTipoObjeto: TDBLookupComboBox;
    lcbModeloObjeto: TDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    Tipo : String;
  end;

var
  frmClonagemPlanoManutencao: TfrmClonagemPlanoManutencao;

implementation

{$R *.dfm}

uses udmPlanoManutencao, untVisaoPlanoManutencao;

procedure TfrmClonagemPlanoManutencao.btnCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmClonagemPlanoManutencao.btnConfirmarClick(Sender: TObject);
begin
  if (Tipo = 'FILIAL') and (lcbFilial.Text = '') then
  begin
    Application.MessageBox('Favor informar a Filial de destino!', 'CRMi', MB_ICONINFORMATION);
    Abort;
  end
  else if (Tipo = 'TIPO') and (lcbTipoObjeto.Text = '') then
  begin
    Application.MessageBox('Favor informar o Tipo de Objeto de destino!', 'CRMi', MB_ICONINFORMATION);
    Abort;
  end
  else if (Tipo = 'MODELO') and (lcbModeloObjeto.Text = '') then
  begin
    Application.MessageBox('Favor informar o Modelo de Objeto de destino!', 'CRMi', MB_ICONINFORMATION);
    Abort;
  end;

  if Application.MessageBox('Confirma a clonagem do Plano selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYES then
  begin
    with dmPlanoManutencao do
    begin
      if (Tipo = 'FILIAL') then
        ClonaPlanoManutencao(cdsPlanoManutencaoIDCRMPLANOMANUTENCAO.AsInteger, 'FILIAL', lcbFilial.KeyValue)
      else if Tipo = 'TIPO' then
        ClonaPlanoManutencao(cdsPlanoManutencaoIDCRMPLANOMANUTENCAO.AsInteger, 'TIPO', lcbTipoObjeto.KeyValue)
      else if Tipo = 'MODELO' then
        ClonaPlanoManutencao(cdsPlanoManutencaoIDCRMPLANOMANUTENCAO.AsInteger, 'MODELO', lcbModeloObjeto.KeyValue);
    end;

    Application.MessageBox('Processo finalizado!', 'CRMi', MB_ICONINFORMATION);
    frmVisaoPlanoManutencao.btnAtualizarClick(Nil);

    btnCancelarClick(Nil);
  end;
end;

procedure TfrmClonagemPlanoManutencao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmClonagemPlanoManutencao := Nil;
  Action := caFree;
end;

procedure TfrmClonagemPlanoManutencao.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    btnCancelarClick(Nil);
end;

procedure TfrmClonagemPlanoManutencao.FormShow(Sender: TObject);
begin
  lcbFilial.Enabled := False;
  lcbFilial.Color := clBtnFace;

  lcbTipoObjeto.Enabled := False;
  lcbTipoObjeto.Color := clBtnFace;

  lcbModeloObjeto.Enabled := False;
  lcbModeloObjeto.Color := clBtnFace;

  if Tipo = 'FILIAL' then
  begin
    lcbFilial.Enabled := True;
    lcbFilial.Color := clInfoBk;
    lcbFilial.SetFocus;
  end
  else if Tipo = 'TIPO' then
  begin
    lcbTipoObjeto.Enabled := True;
    lcbTipoObjeto.Color := clInfoBk;
    lcbTipoObjeto.SetFocus;
  end
  else if Tipo = 'MODELO' then
  begin
    lcbModeloObjeto.Enabled := True;
    lcbModeloObjeto.Color := clInfoBk;
    lcbModeloObjeto.SetFocus;
  end;
end;

end.
