unit untCadObjetoIndicadorUso;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db;

type
  TfrmCadObjetoIndicadorUso = class(TForm)
    Panel2: TPanel;
    Label2: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pnlTrabalho: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
    dbeObjeto: TDBEdit;
    Label1: TLabel;
    dbeDescricaoObjeto: TDBEdit;
    dbe_IDCRMINDICADORUSO: TDBEdit;
    dbe_DESCRICAO: TDBEdit;
    Label3: TLabel;
    DBCheckBox1: TDBCheckBox;
    dbe_POSICAOATUALINDICADORUSO: TDBEdit;
    Label4: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbe_IDCRMINDICADORUSOExit(Sender: TObject);
  private
    { Private declarations }
    function fValidaCampos:Boolean;
  public
    { Public declarations }
  end;

var
  frmCadObjetoIndicadorUso: TfrmCadObjetoIndicadorUso;

implementation

{$R *.dfm}

uses udmObjeto, untFuncoes, udmPrincipal, untPrincipal;

procedure TfrmCadObjetoIndicadorUso.btnCancelarClick(Sender: TObject);
begin
  frmCadObjetoIndicadorUso.Close;
end;

procedure TfrmCadObjetoIndicadorUso.btnConfirmarClick(Sender: TObject);
begin
  if not fValidaCampos then exit;

  if dmObjeto.ExisteIndicadorObjeto(dmObjeto.cdsObjetoIndicadorUsoCODCOLIGADA.AsInteger,
                                    dmObjeto.cdsObjetoIndicadorUsoIDCRMOBJETO.AsInteger,
                                    dmObjeto.cdsObjetoIndicadorUsoIDCRMINDICADORUSO.AsInteger,
                                    dmObjeto.cdsObjetoIndicadorUsoIDCRMOBJETOINDICADORUSO.AsInteger) then
  begin
    Application.MessageBox(PChar('Atenção, Indicador já cadastrado para este Objeto.'), 'CRMi', MB_ICONWARNING);
    exit;
  end;

  with dmObjeto do
  begin
    if (cdsObjetoIndicadorUso.State = dsInsert) and (LimiteIndicadoresObjeto(cdsObjetoIndicadorUsoCODCOLIGADA.AsInteger,
                                                                             cdsObjetoIndicadorUsoIDCRMOBJETO.AsInteger)) then
    begin
      Application.MessageBox(PChar('Atenção, Objeto já atingiu o limite de 05 Indicadores Ativos.'), 'CRMi', MB_ICONWARNING);
      exit;
    end;
  end;

  with dmObjeto.cdsObjetoIndicadorUso do
  begin
    Post;

    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir/editar registro')
    else
    begin
      if dmObjeto.cdsObjetoIndicadorUsoATIVO.AsString = 'S' then
        dmObjeto.InativarObjetoIndicador(dmObjeto.cdsObjetoIndicadorUsoCODCOLIGADA.AsInteger,
                                         dmObjeto.cdsObjetoIndicadorUsoIDCRMOBJETO.AsInteger,
                                         dmObjeto.cdsObjetoIndicadorUsoIDCRMOBJETOINDICADORUSO.AsInteger);
      frmCadObjetoIndicadorUso.Close;
      dmObjeto.dtsObjetoDataChange(Nil, Nil);
    end;
  end;
end;

procedure TfrmCadObjetoIndicadorUso.dbe_IDCRMINDICADORUSOExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmObjeto.cdsObjetoIndicadorUso, 'CRMINDICADORUSO','IDCRMINDICADORUSO',['IDCRMINDICADORUSO','DESCRICAOINDICADOR'],['IDCRMINDICADORUSO','DESCRICAO'],['Código','Descrição'], '', Sender, false, false);

  dbe_IDCRMINDICADORUSO.Modified := false;
  dbe_DESCRICAO.Modified := false;
end;

procedure TfrmCadObjetoIndicadorUso.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmObjeto.cdsObjetoIndicadorUso do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
  frmCadObjetoIndicadorUso := Nil;
  Action := caFree;
end;

procedure TfrmCadObjetoIndicadorUso.FormKeyPress(Sender: TObject; var Key: Char);
begin

  if Key = #27 then
    btnCancelarClick(Nil)
  else if (Key = #13) and (dmPrincipal.cdsParametros.FieldByName('ENTERCOMOTAB').Value = 1) and (not frmPrincipal.flag_comp_enter) then
  begin
    Key := #0;
    try
     Perform(Wm_NextDlgCtl,0,0);
    Except
    end;
  end;

  frmPrincipal.flag_comp_Enter := False;

end;

procedure TfrmCadObjetoIndicadorUso.FormShow(Sender: TObject);
begin
  dbDESCRICAO.SetFocus;
  dbe_POSICAOATUALINDICADORUSO.ReadOnly := not (dmObjeto.cdsObjetoIndicadorUso.State = dsInsert);

end;

function TfrmCadObjetoIndicadorUso.fValidaCampos: Boolean;
var
  msg:string;
begin
  msg := '';

  if Trim(dbDescricao.Text) = '' then
    msg := msg + 'Descrição' + #13;
  if Trim(dbe_IDCRMINDICADORUSO.Text) = '' then
    msg := msg + 'Indicador' + #13;
  if Trim(dbe_POSICAOATUALINDICADORUSO.Text) = '' then
    msg := msg + 'Posição Atual' + #13;

  if msg <> '' then
  begin
    result := false;
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s):' + #13 + #13 + msg), 'CRMi', MB_ICONWARNING);
  end
  else
    result := true;

end;

end.
