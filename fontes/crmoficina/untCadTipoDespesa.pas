unit untCadTipoDespesa;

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
  TfrmCadTipoDespesa = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
    dbedt_CODTB1FLX: TDBEdit;
    dbedtCODTB1FLX_DESCRICAO: TDBEdit;
    Label19: TLabel;
    Label3: TLabel;
    dbedt_CODTBORCAMENTO: TDBEdit;
    dbedtCODTBORCAMENTO_DESCRICAO: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure dbedt_CODTB1FLXExit(Sender: TObject);
    procedure dbedt_CODTBORCAMENTOExit(Sender: TObject);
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
  frmCadTipoDespesa: TfrmCadTipoDespesa;

implementation

{$R *.dfm}

uses untPrincipal, udmTipoDespesa, udmPrincipal, untFuncoes;

{ TfrmCadTipoDespesa }

procedure TfrmCadTipoDespesa.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadTipoDespesa.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadTipoDespesa.dbedt_CODTB1FLXExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmTipoDespesa.cdsTipoDespesa, 'FTB1','CODTB1FLX',['CODTB1FLX','PLANOFINANCEIRO'],
   ['CODTB1FLX','DESCRICAO'],['Código','Nome'], 'AND ATIVO = 1', Sender, false, True);

  dbedt_CODTB1FLX.Modified := false;
  dbedtCODTB1FLX_DESCRICAO.Modified := false;
end;

procedure TfrmCadTipoDespesa.dbedt_CODTBORCAMENTOExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmTipoDespesa.cdsTipoDespesa, 'TTBORCAMENTO','CODTBORCAMENTO',['CODTBORCAMENTO','NATFINANCEIRA', 'CODCOLTBORCAMENTO'],
   ['CODTBORCAMENTO','DESCRICAO', 'CODCOLIGADA'],['Código','Nome', 'Coligada'], 'AND INATIVO = 0', Sender, false, True);

  dbedt_CODTBORCAMENTO.Modified := false;
  dbedtCODTBORCAMENTO_DESCRICAO.Modified := false;
end;

procedure TfrmCadTipoDespesa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadTipoDespesa := nil;
end;

procedure TfrmCadTipoDespesa.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmTipoDespesa.cdsTipoDespesa;
end;

procedure TfrmCadTipoDespesa.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmTipoDespesa.cdsTipoDespesa.Open;
//  dmTipoDespesa.cdsTipoDespesa.Locate('IDCRMTIPOOBJETO',
//  dmTipoDespesa.cdsTipoDespesa.FieldByName('IDCRMTIPOOBJETO').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadTipoDespesa.fValidaCampos: boolean;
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

procedure TfrmCadTipoDespesa.pCancelar;
begin
  inherited;

  with dmTipoDespesa.cdsTipoDespesa do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadTipoDespesa.pEditar;
begin
  inherited;

  with dmTipoDespesa.cdsTipoDespesa do
    if (FieldByName('IDCRMTIPODESPESA').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadTipoDespesa.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmTipoDespesa.cdsTipoDespesa do
    if (FieldByName('IDCRMTIPODESPESA').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMTIPODESPESA ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMTIPODESPESA = ' + dmTipoDespesa.cdsTipoDespesaIDCRMTIPODESPESA.AsString;

        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadTipoDespesa.pGravar: boolean;
begin
  result := false;
  with dmTipoDespesa.cdsTipoDespesa do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadTipoDespesa.pNovo;
begin
  inherited;

  with dmTipoDespesa.cdsTipoDespesa do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadTipoDespesa.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmTipoDespesa.cdsTipoDespesa do
  begin
    chv := FieldByName('IDCRMTIPODESPESA').AsInteger;
    Close;
    Open;
    Locate('IDCRMTIPODESPESA', chv, []);
  end;
end;

procedure TfrmCadTipoDespesa.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A03002.Enabled;
  btnEditar.Enabled := frmprincipal.A03003.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoObjeto.Enabled;
  btnExcluir.Enabled := frmprincipal.A03004.Enabled;
  btnConfirmar.Enabled := frmprincipal.A03001.Enabled;
end;

end.
