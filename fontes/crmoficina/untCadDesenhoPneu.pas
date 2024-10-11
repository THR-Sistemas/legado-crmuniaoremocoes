unit untCadDesenhoPneu;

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
  TfrmCadDesenhoPneu = class(TfrmBaseCad)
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
  frmCadDesenhoPneu: TfrmCadDesenhoPneu;

implementation

{$R *.dfm}

uses untPrincipal, udmDesenhoPneu, udmPrincipal, untFuncoes;

{ TfrmCadDesenhoPneu }

procedure TfrmCadDesenhoPneu.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadDesenhoPneu.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadDesenhoPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadDesenhoPneu := nil;
end;

procedure TfrmCadDesenhoPneu.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmDesenhoPneu.cdsDesenhoPneu;
end;

procedure TfrmCadDesenhoPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmDesenhoPneu.cdsDesenhoPneu.Open;
//  dmDesenhoPneu.cdsDesenhoPneu.Locate('IDCRMDESENHOPNEU',
//  dmDesenhoPneu.cdsDesenhoPneu.FieldByName('IDCRMDESENHOPNEU').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadDesenhoPneu.fValidaCampos: boolean;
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

procedure TfrmCadDesenhoPneu.pCancelar;
begin
  inherited;

  with dmDesenhoPneu.cdsDesenhoPneu do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadDesenhoPneu.pEditar;
begin
  inherited;

  with dmDesenhoPneu.cdsDesenhoPneu do
    if (FieldByName('IDCRMDESENHOPNEU').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadDesenhoPneu.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmDesenhoPneu.cdsDesenhoPneu do
    if (FieldByName('IDCRMDESENHOPNEU').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMDESENHOPNEU ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMDESENHOPNEU = ' + dmDesenhoPneu.cdsDesenhoPneuIDCRMDESENHOPNEU.AsString;
        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadDesenhoPneu.pGravar: boolean;
begin
  result := false;
  with dmDesenhoPneu.cdsDesenhoPneu do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadDesenhoPneu.pNovo;
begin
  inherited;

  with dmDesenhoPneu.cdsDesenhoPneu do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadDesenhoPneu.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmDesenhoPneu.cdsDesenhoPneu do
  begin
    chv := FieldByName('IDCRMDESENHOPNEU').AsInteger;
    Close;
    Open;
    Locate('IDCRMDESENHOPNEU', chv, []);
  end;
end;

procedure TfrmCadDesenhoPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02202.Enabled;
  btnEditar.Enabled := frmprincipal.A02203.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actDesenhoPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A02204.Enabled;
  btnConfirmar.Enabled := frmprincipal.A02201.Enabled;
end;

end.
