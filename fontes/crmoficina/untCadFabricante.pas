unit untCadFabricante;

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
  TfrmCadFabricante = class(TfrmBaseCad)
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
  frmCadFabricante: TfrmCadFabricante;

implementation

{$R *.dfm}

uses untPrincipal, udmFabricante, udmPrincipal, untFuncoes;

{ TfrmCadFabricante }

procedure TfrmCadFabricante.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbID.SetFocus;
end;

procedure TfrmCadFabricante.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbID.SetFocus;
end;

procedure TfrmCadFabricante.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadFabricante := nil;
end;

procedure TfrmCadFabricante.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmFabricante.cdsFabricante;
end;

procedure TfrmCadFabricante.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmFabricante.cdsFabricante.Open;
//  dmFabricante.cdsFabricante.Locate('IDCRMFABRICANTE',
//  dmFabricante.cdsFabricante.FieldByName('IDCRMFABRICANTE').AsInteger, []);

  dbID.SetFocus;
end;

function CodigoJaCadastrado(Codigo: String): Boolean;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT * FROM TFAB WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND CODFAB = ' + QuotedStr(Codigo);
    sqlAux1.Open;

    Result := not sqlAux1.IsEmpty;
  end;
end;

function TfrmCadFabricante.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbID.Text) = '' then
    Erro := Erro + 'Código' + #13;

  if Trim(dbDESCRICAO.Text) = '' then
    Erro := Erro + 'Nome' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end
  else if (dmFabricante.cdsFabricante.State = dsInsert) and (CodigoJaCadastrado(dmFabricante.cdsFabricanteCODFAB.AsString)) then
  begin
    Application.MessageBox(PChar('Atenção, código já existente!'), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadFabricante.pCancelar;
begin
  inherited;

  with dmFabricante.cdsFabricante do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadFabricante.pEditar;
begin
  inherited;

  with dmFabricante.cdsFabricante do
    if (FieldByName('CODFAB').AsString <> '') then
      Edit;
end;

procedure TfrmCadFabricante.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmFabricante.cdsFabricante do
    if (FieldByName('CODFAB').AsString <> '') then
    begin
      Try
        txt := ' delete ' + ' from TFAB ' + ' where CODCOLIGADA = ' +
          inttostr(fGetColigada) + ' ' + ' and CODFAB = ' +
          QuotedStr(dmFabricante.cdsFabricante.FieldByName('CODFAB').AsString);
        pExec(txt);
        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadFabricante.pGravar: boolean;
begin
  result := false;
  with dmFabricante.cdsFabricante do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadFabricante.pNovo;
begin
  inherited;

  with dmFabricante.cdsFabricante do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadFabricante.pRefresh;
var
  chv: String;
begin
  inherited;

  with dmFabricante.cdsFabricante do
  begin
    chv := FieldByName('CODFAB').AsString;
    Close;
    Open;
    Locate('CODFAB', chv, []);
  end;
end;

procedure TfrmCadFabricante.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01502.Enabled;
  btnEditar.Enabled := frmprincipal.A01503.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actFabricante.Enabled;
  btnExcluir.Enabled := frmprincipal.A01504.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01501.Enabled;
end;

end.
