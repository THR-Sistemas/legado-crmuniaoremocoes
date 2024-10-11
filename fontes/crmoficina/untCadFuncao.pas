unit untCadFuncao;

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
  TfrmCadFuncao = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
    Label3: TLabel;
    dbCodigo: TDBEdit;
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
  frmCadFuncao: TfrmCadFuncao;

implementation

{$R *.dfm}

uses untPrincipal, udmFuncao, udmPrincipal, untFuncoes;

{ TfrmCadFuncao }

procedure TfrmCadFuncao.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadFuncao.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadFuncao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadFuncao := nil;
end;

procedure TfrmCadFuncao.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmFuncao.cdsFuncao;
end;

procedure TfrmCadFuncao.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmFuncao.cdsFuncao.Open;
//  dmFuncao.cdsFuncao.Locate('IDCRMFUNCAO',
//  dmFuncao.cdsFuncao.FieldByName('IDCRMFUNCAO').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadFuncao.fValidaCampos: boolean;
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

procedure TfrmCadFuncao.pCancelar;
begin
  inherited;

  with dmFuncao.cdsFuncao do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadFuncao.pEditar;
begin
  inherited;

  with dmFuncao.cdsFuncao do
    if (FieldByName('IDCRMFUNCAO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadFuncao.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmFuncao.cdsFuncao do
    if (FieldByName('IDCRMFUNCAO').AsInteger > 0) then
    begin
      Try
        txt := ' delete ' + ' from CRMFUNCAO ' + ' where CODCOLIGADA = ' +
          inttostr(fGetColigada) + ' ' + ' and IDCRMFUNCAO = ' +
          dmFuncao.cdsFuncao.FieldByName('IDCRMFUNCAO').AsString;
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

function TfrmCadFuncao.pGravar: boolean;
begin
  result := false;
  with dmFuncao.cdsFuncao do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadFuncao.pNovo;
begin
  inherited;

  with dmFuncao.cdsFuncao do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadFuncao.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmFuncao.cdsFuncao do
  begin
    chv := FieldByName('IDCRMFUNCAO').AsInteger;
    Close;
    Open;
    Locate('IDCRMFUNCAO', chv, []);
  end;
end;

procedure TfrmCadFuncao.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A00902.Enabled;
  btnEditar.Enabled := frmprincipal.A00903.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actFuncao.Enabled;
  btnExcluir.Enabled := frmprincipal.A00904.Enabled;
  btnConfirmar.Enabled := frmprincipal.A00901.Enabled;
end;

end.
