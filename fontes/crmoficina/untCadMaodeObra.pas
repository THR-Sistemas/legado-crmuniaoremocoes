unit untCadMaodeObra;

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
  TfrmCadMaodeObra = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbNome: TDBEdit;
    Label9: TLabel;
    lcbFuncao: TDBLookupComboBox;
    chkUltimoNivel: TDBCheckBox;
    Label3: TLabel;
    dbSalario: TDBEdit;
    Label4: TLabel;
    dbCusto: TDBEdit;
    Label5: TLabel;
    dbCodigo: TDBEdit;
    Label8: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    dbedt_CODVEN: TDBEdit;
    dbedtCODVEN_NOME: TDBEdit;
    Label19: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure DBLookupComboBox1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedt_CODVENExit(Sender: TObject);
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
  frmCadMaodeObra: TfrmCadMaodeObra;

implementation

{$R *.dfm}

uses untPrincipal, udmMaodeObra, udmPrincipal, untFuncoes;

{ TfrmCadMaodeObra }

procedure TfrmCadMaodeObra.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbNome.SetFocus;
end;

procedure TfrmCadMaodeObra.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbNome.SetFocus;
end;

procedure TfrmCadMaodeObra.dbedt_CODVENExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmMaodeObra.cdsMaodeObra, 'TVEN','CODVEN',['CODVEN','SOLICITANTE', 'CODCOLVEN'],
   ['CODVEN','NOME', 'CODCOLIGADA'],['Código','Nome'], '', Sender, false, True);

  dbedt_CODVEN.Modified := false;
  dbedtCODVEN_NOME.Modified := false;
end;

procedure TfrmCadMaodeObra.DBLookupComboBox1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    dmMaodeObra.cdsMaodeObra.Edit;
    dmMaodeObra.cdsMaodeObraCODUSUARIO.Clear;
  end;
end;

procedure TfrmCadMaodeObra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadMaodeObra := nil;
end;

procedure TfrmCadMaodeObra.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmMaodeObra.cdsMaodeObra;
end;

procedure TfrmCadMaodeObra.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmMaodeObra.cdsMaodeObra.Open;
//  dmMaodeObra.cdsMaodeObra.Locate('IDCRMMAODEOBRA',
//  dmMaodeObra.cdsMaodeObra.FieldByName('IDCRMMAODEOBRA').AsInteger, []);

  dbNome.SetFocus;

  dmMaodeObra.dtsMaodeObraDataChange(Nil, Nil);
end;

function TfrmCadMaodeObra.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbNome.Text) = '' then
    Erro := Erro + 'Nome' + #13;

  if Trim(lcbFuncao.Text) = '' then
    Erro := Erro + 'Função' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadMaodeObra.pCancelar;
begin
  inherited;

  with dmMaodeObra.cdsMaodeObra do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadMaodeObra.pEditar;
begin
  inherited;

  with dmMaodeObra.cdsMaodeObra do
    if (FieldByName('IDCRMMAODEOBRA').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadMaodeObra.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmMaodeObra.cdsMaodeObra do
    if (FieldByName('IDCRMMAODEOBRA').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMMAODEOBRA ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMMAODEOBRA = ' + dmMaodeObra.cdsMaodeObraIDCRMMAODEOBRA.AsString;

        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadMaodeObra.pGravar: boolean;
begin
  result := false;
  with dmMaodeObra.cdsMaodeObra do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadMaodeObra.pNovo;
begin
  inherited;

  with dmMaodeObra.cdsMaodeObra do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadMaodeObra.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmMaodeObra.cdsMaodeObra do
  begin
    chv := FieldByName('IDCRMMAODEOBRA').AsInteger;
    Close;
    Open;
    Locate('IDCRMMAODEOBRA', chv, []);
  end;
end;

procedure TfrmCadMaodeObra.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01002.Enabled;
  btnEditar.Enabled := frmprincipal.A01003.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actMaodeObra.Enabled;
  btnExcluir.Enabled := frmprincipal.A01004.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01001.Enabled;
end;

end.
