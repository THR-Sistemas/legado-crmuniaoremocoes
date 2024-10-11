unit untCadClasseOS;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, DB;

type
  TfrmCadClasseOS = class(TfrmBaseCad)
    dbDESCRICAO: TDBEdit;
    Label3: TLabel;
    dbID: TDBEdit;
    Label4: TLabel;
    dbrClasse: TDBRadioGroup;
    GroupBox1: TGroupBox;
    dbWorkflowRH: TDBEdit;
    Label5: TLabel;
    dbWorkFlowFinan: TDBEdit;
    Label6: TLabel;
    dbchkDESCONTORH: TDBCheckBox;
    procedure btnAdicionarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadClasseOS: TfrmCadClasseOS;

implementation

{$R *.dfm}

uses udmClasseOS, untFuncoes, untPrincipal;

procedure TfrmCadClasseOS.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadClasseOS.btnEditarClick(Sender: TObject);
begin
  inherited;
  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadClasseOS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadClasseOS := nil;
end;

procedure TfrmCadClasseOS.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmClasseOS.cdsClasseOS;
end;

procedure TfrmCadClasseOS.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadClasseOS.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbDESCRICAO.Text) = '' then
    Erro := Erro + 'Descrição' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadClasseOS.pCancelar;
begin
  inherited;
  with dmClasseOS.cdsClasseOS do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadClasseOS.pEditar;
begin
  inherited;
  with dmClasseOS.cdsClasseOS do
    if (FieldByName('IDCRMCLASSEOS').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadClasseOS.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmClasseOS.cdsClasseOS do
  begin
    Try
      txt := ' DELETE FROM CRMCLASSEOS ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMCLASSEOS = ' + QuotedStr(dmClasseOS.cdsClasseOSIDCRMCLASSEOS.AsString);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

function TfrmCadClasseOS.pGravar: boolean;
begin
  result := false;
  with dmClasseOS.cdsClasseOS do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadClasseOS.pNovo;
begin
  inherited;
   with dmClasseOS.cdsClasseOS do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadClasseOS.pRefresh;
var
  chv: integer;
begin
  inherited;

  with dmClasseOS.cdsClasseOS do
  begin
    chv := FieldByName('IDCRMCLASSEOS').AsInteger;
    Close;
    Open;
    Locate('IDCRMCLASSEOS', chv, []);
  end;
end;

procedure TfrmCadClasseOS.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A02702.Enabled;
  btnEditar.Enabled := frmprincipal.A02703.Enabled;
  btnExcluir.Enabled := frmprincipal.A02704.Enabled;
  btnConfirmar.Enabled := frmprincipal.A02701.Enabled;
end;

end.
