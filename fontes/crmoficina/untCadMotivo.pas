unit untCadMotivo;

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
  TfrmCadMotivo = class(TfrmBaseCad)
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
  frmCadMotivo: TfrmCadMotivo;

implementation

{$R *.dfm}

uses untPrincipal, udmMotivo, udmPrincipal, untFuncoes;

{ TfrmCadMotivo }

procedure TfrmCadMotivo.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadMotivo.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadMotivo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadMotivo := nil;
end;

procedure TfrmCadMotivo.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmMotivo.cdsMotivo;
end;

procedure TfrmCadMotivo.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmMotivo.cdsMotivo.Open;
//  dmMotivo.cdsMotivo.Locate('IDCRMTIPOOBJETO',
//  dmMotivo.cdsMotivo.FieldByName('IDCRMTIPOOBJETO').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadMotivo.fValidaCampos: boolean;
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

procedure TfrmCadMotivo.pCancelar;
begin
  inherited;

  with dmMotivo.cdsMotivo do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadMotivo.pEditar;
begin
  inherited;

  with dmMotivo.cdsMotivo do
    if (FieldByName('IDCRMMOTIVO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadMotivo.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmMotivo.cdsMotivo do
    if (FieldByName('IDCRMMOTIVO').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMMOTIVO ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMMOTIVO = ' + dmMotivo.cdsMotivoIDCRMMOTIVO.AsString;

        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadMotivo.pGravar: boolean;
begin
  result := false;
  with dmMotivo.cdsMotivo do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadMotivo.pNovo;
begin
  inherited;

  with dmMotivo.cdsMotivo do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadMotivo.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmMotivo.cdsMotivo do
  begin
    chv := FieldByName('IDCRMMOTIVO').AsInteger;
    Close;
    Open;
    Locate('IDCRMMOTIVO', chv, []);
  end;
end;

procedure TfrmCadMotivo.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02802.Enabled;
  btnEditar.Enabled := frmprincipal.A02803.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoObjeto.Enabled;
  btnExcluir.Enabled := frmprincipal.A02804.Enabled;
  btnConfirmar.Enabled := frmprincipal.A02801.Enabled;
end;

end.
