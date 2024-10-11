unit untCadTipoAvariaPneu;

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
  TfrmCadTipoAvariaPneu = class(TfrmBaseCad)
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
  frmCadTipoAvariaPneu: TfrmCadTipoAvariaPneu;

implementation

{$R *.dfm}

uses untPrincipal, udmTipoAvariaPneu, udmPrincipal, untFuncoes;

{ TfrmCadTipoAvariaPneu }

procedure TfrmCadTipoAvariaPneu.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadTipoAvariaPneu.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadTipoAvariaPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadTipoAvariaPneu := nil;
end;

procedure TfrmCadTipoAvariaPneu.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmTipoAvariaPneu.cdsTipoAvariaPneu;
end;

procedure TfrmCadTipoAvariaPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmTipoAvariaPneu.cdsTipoAvariaPneu.Open;
//  dmTipoAvariaPneu.cdsTipoAvariaPneu.Locate('IDCRMAVARIAPNEU',
//  dmTipoAvariaPneu.cdsTipoAvariaPneu.FieldByName('IDCRMAVARIAPNEU').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadTipoAvariaPneu.fValidaCampos: boolean;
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

procedure TfrmCadTipoAvariaPneu.pCancelar;
begin
  inherited;

  with dmTipoAvariaPneu.cdsTipoAvariaPneu do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadTipoAvariaPneu.pEditar;
begin
  inherited;

  with dmTipoAvariaPneu.cdsTipoAvariaPneu do
    if (FieldByName('IDCRMAVARIAPNEU').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadTipoAvariaPneu.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmTipoAvariaPneu.cdsTipoAvariaPneu do
    if (FieldByName('IDCRMAVARIAPNEU').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMAVARIAPNEU ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMAVARIAPNEU = ' + dmTipoAvariaPneu.cdsTipoAvariaPneuIDCRMAVARIAPNEU.AsString;
        pExec(txt);
        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadTipoAvariaPneu.pGravar: boolean;
begin
  result := false;
  with dmTipoAvariaPneu.cdsTipoAvariaPneu do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadTipoAvariaPneu.pNovo;
begin
  inherited;

  with dmTipoAvariaPneu.cdsTipoAvariaPneu do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadTipoAvariaPneu.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmTipoAvariaPneu.cdsTipoAvariaPneu do
  begin
    chv := FieldByName('IDCRMAVARIAPNEU').AsInteger;
    Close;
    Open;
    Locate('IDCRMAVARIAPNEU', chv, []);
  end;
end;

procedure TfrmCadTipoAvariaPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02302.Enabled;
  btnEditar.Enabled := frmprincipal.A02303.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoAvariaPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A02304.Enabled;
  btnConfirmar.Enabled := frmprincipal.A02301.Enabled;
end;

end.
