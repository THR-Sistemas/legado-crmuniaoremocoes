unit untCadTipoPneu;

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
  TfrmCadTipoPneu = class(TfrmBaseCad)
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
  frmCadTipoPneu: TfrmCadTipoPneu;

implementation

{$R *.dfm}

uses untPrincipal, udmTipoPneu, udmPrincipal, untFuncoes;

{ TfrmCadTipoPneu }

procedure TfrmCadTipoPneu.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadTipoPneu.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadTipoPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadTipoPneu := nil;
end;

procedure TfrmCadTipoPneu.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmTipoPneu.cdsTipoPneu;
end;

procedure TfrmCadTipoPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmTipoPneu.cdsTipoPneu.Open;
//  dmTipoPneu.cdsTipoPneu.Locate('IDCRMTIPOPNEU',
//  dmTipoPneu.cdsTipoPneu.FieldByName('IDCRMTIPOPNEU').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadTipoPneu.fValidaCampos: boolean;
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

procedure TfrmCadTipoPneu.pCancelar;
begin
  inherited;

  with dmTipoPneu.cdsTipoPneu do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadTipoPneu.pEditar;
begin
  inherited;

  with dmTipoPneu.cdsTipoPneu do
    if (FieldByName('IDCRMTIPOPNEU').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadTipoPneu.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmTipoPneu.cdsTipoPneu do
    if (FieldByName('IDCRMTIPOPNEU').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMTIPOPNEU ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMTIPOPNEU = ' + dmTipoPneu.cdsTipoPneuIDCRMTIPOPNEU.AsString;

        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadTipoPneu.pGravar: boolean;
begin
  result := false;
  with dmTipoPneu.cdsTipoPneu do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadTipoPneu.pNovo;
begin
  inherited;

  with dmTipoPneu.cdsTipoPneu do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadTipoPneu.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmTipoPneu.cdsTipoPneu do
  begin
    chv := FieldByName('IDCRMTIPOPNEU').AsInteger;
    Close;
    Open;
    Locate('IDCRMTIPOPNEU', chv, []);
  end;
end;

procedure TfrmCadTipoPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01902.Enabled;
  btnEditar.Enabled := frmprincipal.A01903.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A01904.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01901.Enabled;
end;

end.
