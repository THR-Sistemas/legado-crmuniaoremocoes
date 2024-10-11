unit untCadOleo;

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
  TfrmCadOleo = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
    Label9: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    lcbUnd: TDBLookupComboBox;
    dbEstoqueMinimo: TDBEdit;
    dbEstoqueMaximo: TDBEdit;
    chkUltimoNivel: TDBCheckBox;
    Label5: TLabel;
    Label8: TLabel;
    dbPrateleira: TDBEdit;
    dbSecao: TDBEdit;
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
  frmCadOleo: TfrmCadOleo;

implementation

{$R *.dfm}

uses untPrincipal, udmOleo, udmPrincipal, untFuncoes;

{ TfrmCadOleo }

procedure TfrmCadOleo.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadOleo.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadOleo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadOleo := nil;
end;

procedure TfrmCadOleo.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmOleo.cdsOleo;
end;

procedure TfrmCadOleo.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmOleo.cdsOleo.Open;
//  dmOleo.cdsOleo.Locate('IDCRMOLEO',
//  dmOleo.cdsOleo.FieldByName('IDCRMOLEO').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadOleo.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbDESCRICAO.Text) = '' then
    Erro := Erro + 'Descrição' + #13;

  if Trim(lcbUnd.Text) = '' then
    Erro := Erro + 'Unidade' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadOleo.pCancelar;
begin
  inherited;

  with dmOleo.cdsOleo do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadOleo.pEditar;
begin
  inherited;

  with dmOleo.cdsOleo do
    if (FieldByName('IDCRMOLEO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadOleo.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmOleo.cdsOleo do
    if (FieldByName('IDCRMOLEO').AsInteger > 0) then
    begin
      Try
        txt := ' delete ' + ' from CRMOLEO ' + ' where CODCOLIGADA = ' +
          inttostr(fGetColigada) + ' ' + ' and IDCRMOLEO = ' +
          dmOleo.cdsOleo.FieldByName('IDCRMOLEO').AsString;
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

function TfrmCadOleo.pGravar: boolean;
begin
  result := false;
  with dmOleo.cdsOleo do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadOleo.pNovo;
begin
  inherited;

  with dmOleo.cdsOleo do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadOleo.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmOleo.cdsOleo do
  begin
    chv := FieldByName('IDCRMOLEO').AsInteger;
    Close;
    Open;
    Locate('IDCRMOLEO', chv, []);
  end;
end;

procedure TfrmCadOleo.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01102.Enabled;
  btnEditar.Enabled := frmprincipal.A01103.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actOleo.Enabled;
  btnExcluir.Enabled := frmprincipal.A01104.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01101.Enabled;
end;

end.
