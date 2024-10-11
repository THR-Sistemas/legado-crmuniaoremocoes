unit untCadLocalEstoque;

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
  TfrmCadLocalEstoque = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbNome: TDBEdit;
    chkUltimoNivel: TDBCheckBox;
    Label3: TLabel;
    dbNivel: TDBEdit;
    Label9: TLabel;
    lcbFilial: TDBLookupComboBox;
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
  frmCadLocalEstoque: TfrmCadLocalEstoque;

implementation

{$R *.dfm}

uses untPrincipal, udmLocalEstoque, udmPrincipal, untFuncoes;

{ TfrmCadLocalEstoque }

procedure TfrmCadLocalEstoque.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbID.SetFocus;
end;

procedure TfrmCadLocalEstoque.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbID.SetFocus;
end;

procedure TfrmCadLocalEstoque.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadLocalEstoque := nil;
end;

procedure TfrmCadLocalEstoque.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmLocalEstoque.cdsLocalEstoque;
end;

procedure TfrmCadLocalEstoque.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmLocalEstoque.cdsLocalEstoque.Open;
//  dmLocalEstoque.cdsLocalEstoque.Locate('IDCRMLOCALESTOQUE',
//  dmLocalEstoque.cdsLocalEstoque.FieldByName('IDCRMLOCALESTOQUE').AsInteger, []);

  dbID.SetFocus;
end;

function TfrmCadLocalEstoque.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbID.Text) = '' then
    Erro := Erro + 'Código' + #13;

  if Trim(dbNome.Text) = '' then
    Erro := Erro + 'Nome' + #13;

  if Trim(dbNivel.Text) = '' then
    Erro := Erro + 'Nível' + #13;

  if Trim(lcbFilial.Text) = '' then
    Erro := Erro + 'Filial' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadLocalEstoque.pCancelar;
begin
  inherited;

  with dmLocalEstoque.cdsLocalEstoque do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadLocalEstoque.pEditar;
begin
  inherited;

  with dmLocalEstoque.cdsLocalEstoque do
    if (FieldByName('CODLOC').AsString <> '') then
      Edit;
end;

procedure TfrmCadLocalEstoque.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmLocalEstoque.cdsLocalEstoque do
    if (FieldByName('CODLOC').AsString <> '') then
    begin
      Try
        txt := ' delete ' + ' from TLOC ' + ' where CODCOLIGADA = ' +
          inttostr(fGetColigada) + ' ' + ' and CODLOC = ' +
          QuotedStr(dmLocalEstoque.cdsLocalEstoque.FieldByName('CODLOC').AsString) +
          ' AND CODFILIAL = ' + dmLocalEstoque.cdsLocalEstoqueCODFILIAL.AsString;
        //
        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadLocalEstoque.pGravar: boolean;
begin
  result := false;
  with dmLocalEstoque.cdsLocalEstoque do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadLocalEstoque.pNovo;
begin
  inherited;

  with dmLocalEstoque.cdsLocalEstoque do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadLocalEstoque.pRefresh;
var
  chv: String;
begin
  inherited;

  with dmLocalEstoque.cdsLocalEstoque do
  begin
    chv := FieldByName('CODLOC').AsString;
    Close;
    Open;
    Locate('CODLOC', chv, []);
  end;
end;

procedure TfrmCadLocalEstoque.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01302.Enabled;
  btnEditar.Enabled := frmprincipal.A01303.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actLocalEstoque.Enabled;
  btnExcluir.Enabled := frmprincipal.A01304.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01301.Enabled;
end;

end.
