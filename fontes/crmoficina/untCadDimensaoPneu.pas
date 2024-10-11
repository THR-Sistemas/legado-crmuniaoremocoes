unit untCadDimensaoPneu;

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
  TfrmCadDimensaoPneu = class(TfrmBaseCad)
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
  frmCadDimensaoPneu: TfrmCadDimensaoPneu;

implementation

{$R *.dfm}

uses untPrincipal, udmDimensaoPneu, udmPrincipal, untFuncoes;

{ TfrmCadDimensaoPneu }

procedure TfrmCadDimensaoPneu.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadDimensaoPneu.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadDimensaoPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadDimensaoPneu := nil;
end;

procedure TfrmCadDimensaoPneu.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmDimensaoPneu.cdsDimensaoPneu;
end;

procedure TfrmCadDimensaoPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmDimensaoPneu.cdsDimensaoPneu.Open;
//  dmDimensaoPneu.cdsDimensaoPneu.Locate('IDCRMDIMENSAOPNEU',
//  dmDimensaoPneu.cdsDimensaoPneu.FieldByName('IDCRMDIMENSAOPNEU').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadDimensaoPneu.fValidaCampos: boolean;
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

procedure TfrmCadDimensaoPneu.pCancelar;
begin
  inherited;

  with dmDimensaoPneu.cdsDimensaoPneu do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadDimensaoPneu.pEditar;
begin
  inherited;

  with dmDimensaoPneu.cdsDimensaoPneu do
    if (FieldByName('IDCRMDIMENSAOPNEU').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadDimensaoPneu.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmDimensaoPneu.cdsDimensaoPneu do
    if (FieldByName('IDCRMDIMENSAOPNEU').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMDIMENSAOPNEU ' +

             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMDIMENSAOPNEU = ' + dmDimensaoPneu.cdsDimensaoPneuIDCRMDIMENSAOPNEU.AsString;
        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadDimensaoPneu.pGravar: boolean;
begin
  result := false;
  with dmDimensaoPneu.cdsDimensaoPneu do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadDimensaoPneu.pNovo;
begin
  inherited;

  with dmDimensaoPneu.cdsDimensaoPneu do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadDimensaoPneu.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmDimensaoPneu.cdsDimensaoPneu do
  begin
    chv := FieldByName('IDCRMDIMENSAOPNEU').AsInteger;
    Close;
    Open;
    Locate('IDCRMDIMENSAOPNEU', chv, []);
  end;
end;

procedure TfrmCadDimensaoPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02102.Enabled;
  btnEditar.Enabled := frmprincipal.A02103.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actDimensaoPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A02104.Enabled;
  btnConfirmar.Enabled := frmprincipal.A02101.Enabled;
end;

end.
