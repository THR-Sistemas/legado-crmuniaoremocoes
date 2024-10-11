unit untCadIndicadorUso;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, DB;

type
  TfrmCadIndicadorUso = class(TfrmBaseCad)
    dbID: TDBEdit;
    Label6: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    dbDESCRICAO: TDBEdit;
    Label4: TLabel;
    dbedt_codund: TDBEdit;
    dbedtcodund_DESCRICAO: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure dbedt_codundExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;
     procedure pNovo; override;
  end;

var
  frmCadIndicadorUso: TfrmCadIndicadorUso;

implementation

{$R *.dfm}

uses udmIndicadorUso, untFuncoes, untPrincipal, udmPrincipal;

procedure TfrmCadIndicadorUso.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadIndicadorUso.btnEditarClick(Sender: TObject);
begin
  inherited;
  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadIndicadorUso.dbedt_codundExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmIndicadorUso.cdsIndicadorUso, 'TUND','CODUND',['CODUND','DESCRICAOUNIDADE'],['CODUND','DESCRICAO'],['Código','Nome'], '', Sender, false, false);

  dbedt_codund.Modified := false;
  dbedtcodund_DESCRICAO.Modified := false;
end;

procedure TfrmCadIndicadorUso.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmCadIndicadorUso := nil;
end;

procedure TfrmCadIndicadorUso.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmIndicadorUso.cdsIndicadorUso;
end;

procedure TfrmCadIndicadorUso.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  dbDESCRICAO.SetFocus;
end;

function TfrmCadIndicadorUso.fValidaCampos: boolean;
var
  Erro: string;
begin
  result := true;
  Erro := '';

  if Trim(dbDESCRICAO.Text) = '' then
    Erro := Erro + 'Descrição' + #13;
  if Trim(dbedt_codund.Text) = '' then
    Erro := Erro + 'Unidade' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadIndicadorUso.pCancelar;
begin
  inherited;
  with dmIndicadorUso.cdsIndicadorUso do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadIndicadorUso.pEditar;
begin
  inherited;
  with dmIndicadorUso.cdsIndicadorUso do
    if (FieldByName('IDCRMINDICADORUSO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadIndicadorUso.pExcluir;
var
  txt:string;
begin
  inherited;
  with dmIndicadorUso.cdsIndicadorUso do
    if (FieldByName('IDCRMINDICADORUSO').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMINDICADORUSO ' +
             '  WHERE IDCRMINDICADORUSO = ' + IntToStr(dmIndicadorUso.cdsIndicadorUsoIDCRMINDICADORUSO.AsInteger) +
             '    AND CODCOLIGADA = ' + IntToStr(dmIndicadorUso.cdsIndicadorUsoCODCOLIGADA.AsInteger);

        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
    end;
end;

function TfrmCadIndicadorUso.pGravar: boolean;
begin
  result := false;
  with dmIndicadorUso.cdsIndicadorUso do
  begin
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadIndicadorUso.pNovo;
begin
  inherited;
  with dmIndicadorUso.cdsIndicadorUso do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadIndicadorUso.pRefresh;
var
  chv:integer;
begin
  inherited;
  with dmIndicadorUso.cdsIndicadorUso do
  begin
    chv := FieldByName('IDCRMINDICADORUSO').AsInteger;
    Close;
    Open;
    Locate('IDCRMINDICADORUSO', chv, []);
  end;
end;

procedure TfrmCadIndicadorUso.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A026.Enabled;
  btnEditar.Enabled := frmprincipal.A026.Enabled;
  btnExcluir.Enabled := frmprincipal.A026.Enabled;
  btnConfirmar.Enabled := frmprincipal.A026.Enabled;
end;

end.
