unit untCadTipoCompartimento;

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
  TfrmCadTipoCompartimento = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbNome: TDBEdit;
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
  frmCadTipoCompartimento: TfrmCadTipoCompartimento;

implementation

{$R *.dfm}

uses untPrincipal, udmTipoCompartimento, udmPrincipal, untFuncoes;

{ TfrmCadTipoCompartimento }

procedure TfrmCadTipoCompartimento.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbNome.SetFocus;
end;

procedure TfrmCadTipoCompartimento.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbNome.SetFocus;
end;

procedure TfrmCadTipoCompartimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadTipoCompartimento := nil;
end;

procedure TfrmCadTipoCompartimento.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmTipoCompartimento.cdsTipoCompartimento;
end;

procedure TfrmCadTipoCompartimento.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmTipoCompartimento.cdsTipoCompartimento.Open;
//  dmTipoCompartimento.cdsTipoCompartimento.Locate('IDCRMTIPOCOMPARTIMENTO',
//  dmTipoCompartimento.cdsTipoCompartimento.FieldByName('IDCRMTIPOCOMPARTIMENTO').AsInteger, []);

  dbNome.SetFocus;
end;

function TfrmCadTipoCompartimento.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbNome.Text) = '' then
    Erro := Erro + 'Nome' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadTipoCompartimento.pCancelar;
begin
  inherited;

  with dmTipoCompartimento.cdsTipoCompartimento do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadTipoCompartimento.pEditar;
begin
  inherited;

  with dmTipoCompartimento.cdsTipoCompartimento do
    if (FieldByName('IDCRMTIPOCOMPARTIMENTO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadTipoCompartimento.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmTipoCompartimento.cdsTipoCompartimento do
    if (FieldByName('IDCRMTIPOCOMPARTIMENTO').AsInteger > 0) then
    begin
      Try
        txt := ' delete ' + ' from CRMTIPOCOMPARTIMENTO ' + ' where CODCOLIGADA = ' +
          inttostr(fGetColigada) + ' ' + ' and IDCRMTIPOCOMPARTIMENTO = ' +
          dmTipoCompartimento.cdsTipoCompartimento.FieldByName('IDCRMTIPOCOMPARTIMENTO').AsString;
        //
        dmPrincipal.sqlAux1.Close;
        dmPrincipal.sqlAux1.CommandText := txt;
        dmPrincipal.sqlAux1.ExecSQL(true);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadTipoCompartimento.pGravar: boolean;
begin
  result := false;
  with dmTipoCompartimento.cdsTipoCompartimento do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadTipoCompartimento.pNovo;
begin
  inherited;

  with dmTipoCompartimento.cdsTipoCompartimento do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadTipoCompartimento.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmTipoCompartimento.cdsTipoCompartimento do
  begin
    chv := FieldByName('IDCRMTIPOCOMPARTIMENTO').AsInteger;
    Close;
    Open;
    Locate('IDCRMTIPOCOMPARTIMENTO', chv, []);
  end;
end;

procedure TfrmCadTipoCompartimento.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01402.Enabled;
  btnEditar.Enabled := frmprincipal.A01403.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoCompartimento.Enabled;
  btnExcluir.Enabled := frmprincipal.A01404.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01401.Enabled;
end;

end.
