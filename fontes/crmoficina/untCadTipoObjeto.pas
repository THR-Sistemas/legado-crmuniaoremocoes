unit untCadTipoObjeto;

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
  TfrmCadTipoObjeto = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
    chkUltimoNivel: TDBCheckBox;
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
  frmCadTipoObjeto: TfrmCadTipoObjeto;

implementation

{$R *.dfm}

uses untPrincipal, udmTipoObjeto, udmPrincipal, untFuncoes;

{ TfrmCadTipoObjeto }

procedure TfrmCadTipoObjeto.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadTipoObjeto.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadTipoObjeto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadTipoObjeto := nil;
end;

procedure TfrmCadTipoObjeto.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmTipoObjeto.cdsTipoObjeto;
end;

procedure TfrmCadTipoObjeto.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmTipoObjeto.cdsTipoObjeto.Open;
//  dmTipoObjeto.cdsTipoObjeto.Locate('IDCRMTIPOOBJETO',
//  dmTipoObjeto.cdsTipoObjeto.FieldByName('IDCRMTIPOOBJETO').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadTipoObjeto.fValidaCampos: boolean;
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

procedure TfrmCadTipoObjeto.pCancelar;
begin
  inherited;

  with dmTipoObjeto.cdsTipoObjeto do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadTipoObjeto.pEditar;
begin
  inherited;

  with dmTipoObjeto.cdsTipoObjeto do
    if (FieldByName('IDCRMTIPOOBJETO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadTipoObjeto.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmTipoObjeto.cdsTipoObjeto do
    if (FieldByName('IDCRMTIPOOBJETO').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMTIPOOBJETO ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMTIPOOBJETO = ' + dmTipoObjeto.cdsTipoObjetoIDCRMTIPOOBJETO.AsString;

        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadTipoObjeto.pGravar: boolean;
begin
  result := false;
  with dmTipoObjeto.cdsTipoObjeto do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadTipoObjeto.pNovo;
begin
  inherited;

  with dmTipoObjeto.cdsTipoObjeto do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadTipoObjeto.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmTipoObjeto.cdsTipoObjeto do
  begin
    chv := FieldByName('IDCRMTIPOOBJETO').AsInteger;
    Close;
    Open;
    Locate('IDCRMTIPOOBJETO', chv, []);
  end;
end;

procedure TfrmCadTipoObjeto.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A00702.Enabled;
  btnEditar.Enabled := frmprincipal.A00703.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoObjeto.Enabled;
  btnExcluir.Enabled := frmprincipal.A00704.Enabled;
  btnConfirmar.Enabled := frmprincipal.A00701.Enabled;
end;

end.
