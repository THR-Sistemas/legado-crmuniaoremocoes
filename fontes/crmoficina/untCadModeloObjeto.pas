unit untCadModeloObjeto;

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
  TfrmCadModeloObjeto = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbNome: TDBEdit;
    dbcAtivo: TDBCheckBox;
    Label40: TLabel;
    dbedt_IDCRMEIXO: TDBEdit;
    dbedtEixo_DESCRICAO: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure dbedt_IDCRMEIXOExit(Sender: TObject);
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
  frmCadModeloObjeto: TfrmCadModeloObjeto;

implementation

{$R *.dfm}

uses untPrincipal, udmModeloObjeto, udmPrincipal, untFuncoes;

{ TfrmCadModeloObjeto }

procedure TfrmCadModeloObjeto.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbNome.SetFocus;
end;

procedure TfrmCadModeloObjeto.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbNome.SetFocus;
end;

procedure TfrmCadModeloObjeto.dbedt_IDCRMEIXOExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmModeloObjeto.cdsModeloObjeto, 'CRMEIXO','IDCRMEIXO',['IDCRMEIXO','DESCRICAOEIXO'],['IDCRMEIXO','DESCRICAO'],['Código','Descrição'], '', Sender, false, True);

  dbedt_IDCRMEIXO.Modified := false;
  dbedtEixo_DESCRICAO.Modified := false;
end;

procedure TfrmCadModeloObjeto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadModeloObjeto := nil;
end;

procedure TfrmCadModeloObjeto.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmModeloObjeto.cdsModeloObjeto;
end;

procedure TfrmCadModeloObjeto.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmModeloObjeto.cdsModeloObjeto.Open;
//  dmModeloObjeto.cdsModeloObjeto.Locate('IDCRMMODELOOBJETO',
//  dmModeloObjeto.cdsModeloObjeto.FieldByName('IDCRMMODELOOBJETO').AsInteger, []);

  dbNome.SetFocus;
end;

function TfrmCadModeloObjeto.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbNome.Text) = '' then
    Erro := Erro + 'Descrição' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadModeloObjeto.pCancelar;
begin
  inherited;

  with dmModeloObjeto.cdsModeloObjeto do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadModeloObjeto.pEditar;
begin
  inherited;

  with dmModeloObjeto.cdsModeloObjeto do
    if (FieldByName('IDCRMMODELOOBJETO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadModeloObjeto.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmModeloObjeto.cdsModeloObjeto do
    if (FieldByName('IDCRMMODELOOBJETO').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMMODELOOBJETO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMMODELOOBJETO = ' + dmModeloObjeto.cdsModeloObjetoIDCRMMODELOOBJETO.AsString;
        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadModeloObjeto.pGravar: boolean;
begin
  result := false;
  with dmModeloObjeto.cdsModeloObjeto do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadModeloObjeto.pNovo;
begin
  inherited;

  with dmModeloObjeto.cdsModeloObjeto do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadModeloObjeto.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmModeloObjeto.cdsModeloObjeto do
  begin
    chv := FieldByName('IDCRMMODELOOBJETO').AsInteger;
    Close;
    Open;
    Locate('IDCRMMODELOOBJETO', chv, []);
  end;
end;

procedure TfrmCadModeloObjeto.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01202.Enabled;
  btnEditar.Enabled := frmprincipal.A01203.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actModeloObjeto.Enabled;
  btnExcluir.Enabled := frmprincipal.A01204.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01201.Enabled;
end;

end.
