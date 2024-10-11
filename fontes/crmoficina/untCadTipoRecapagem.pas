unit untCadTipoRecapagem;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, JvExComCtrls,
  JvDBTreeView,
  Grids, DBGrids, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinscxPCPainter, Vcl.Mask;

type
  TfrmCadTipoRecapagem = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    // --
    Function fValidaCampos: boolean; override;
    Function pGravar: boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadTipoRecapagem: TfrmCadTipoRecapagem;

implementation

{$R *.dfm}

uses untPrincipal, udmTipoRecapagem, udmPrincipal, untFuncoes;

{ TfrmCadTipoRecapagem }

procedure TfrmCadTipoRecapagem.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadTipoRecapagem.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadTipoRecapagem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadTipoRecapagem := nil;
end;

procedure TfrmCadTipoRecapagem.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmTipoRecapagem.cdsTipoRecapagem;
end;

procedure TfrmCadTipoRecapagem.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmTipoRecapagem.cdsTipoRecapagem.Open;
//  dmTipoRecapagem.cdsTipoRecapagem.Locate('IDCRMAVARIAPNEU',
//  dmTipoRecapagem.cdsTipoRecapagem.FieldByName('IDCRMAVARIAPNEU').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadTipoRecapagem.fValidaCampos: boolean;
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

procedure TfrmCadTipoRecapagem.pCancelar;
begin
  inherited;

  with dmTipoRecapagem.cdsTipoRecapagem do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadTipoRecapagem.pEditar;
begin
  inherited;

  with dmTipoRecapagem.cdsTipoRecapagem do
    if (FieldByName('IDTIPORECAPAGEM').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadTipoRecapagem.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmTipoRecapagem.cdsTipoRecapagem do
    if (FieldByName('IDTIPORECAPAGEM').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMTIPORECAPAGEM ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDTIPORECAPAGEM = ' + dmTipoRecapagem.cdsTipoRecapagemIDTIPORECAPAGEM.AsString;
        pExec(txt);
        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadTipoRecapagem.pGravar: boolean;
begin
  result := false;
  with dmTipoRecapagem.cdsTipoRecapagem do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadTipoRecapagem.pNovo;
begin
  inherited;

  with dmTipoRecapagem.cdsTipoRecapagem do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadTipoRecapagem.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmTipoRecapagem.cdsTipoRecapagem do
  begin
    chv := FieldByName('IDTIPORECAPAGEM').AsInteger;
    Close;
    Open;
    Locate('IDTIPORECAPAGEM', chv, []);
  end;
end;

procedure TfrmCadTipoRecapagem.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A03102.Enabled;
  btnEditar.Enabled := frmprincipal.A03103.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoAvariaPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A03104.Enabled;
  btnConfirmar.Enabled := frmprincipal.A03101.Enabled;
end;

end.
