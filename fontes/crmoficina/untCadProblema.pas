unit untCadProblema;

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
  TfrmCadProblema = class(TfrmBaseCad)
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
  frmCadProblema: TfrmCadProblema;

implementation

{$R *.dfm}

uses untPrincipal, udmProblema, udmPrincipal, untFuncoes;

{ TfrmCadProblema }

procedure TfrmCadProblema.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadProblema.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadProblema.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadProblema := nil;
end;

procedure TfrmCadProblema.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmProblema.cdsProblema;
end;

procedure TfrmCadProblema.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmProblema.cdsProblema.Open;
//  dmProblema.cdsProblema.Locate('IDCRMPROBLEMA',
//  dmProblema.cdsProblema.FieldByName('IDCRMPROBLEMA').AsInteger, []);

  dbDESCRICAO.SetFocus;
end;

function TfrmCadProblema.fValidaCampos: boolean;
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

procedure TfrmCadProblema.pCancelar;
begin
  inherited;

  with dmProblema.cdsProblema do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadProblema.pEditar;
begin
  inherited;

  with dmProblema.cdsProblema do
    if (FieldByName('IDCRMPROBLEMA').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadProblema.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmProblema.cdsProblema do
    if (FieldByName('IDCRMPROBLEMA').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMPROBLEMA ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMPROBLEMA = ' + dmProblema.cdsProblemaIDCRMPROBLEMA.AsString;

        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadProblema.pGravar: boolean;
begin
  result := false;
  with dmProblema.cdsProblema do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadProblema.pNovo;
begin
  inherited;

  with dmProblema.cdsProblema do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadProblema.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmProblema.cdsProblema do
  begin
    chv := FieldByName('IDCRMPROBLEMA').AsInteger;
    Close;
    Open;
    Locate('IDCRMPROBLEMA', chv, []);
  end;
end;

procedure TfrmCadProblema.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A00502.Enabled;
  btnEditar.Enabled := frmprincipal.A00503.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actProblema.Enabled;
  btnExcluir.Enabled := frmprincipal.A00504.Enabled;
  btnConfirmar.Enabled := frmprincipal.A00501.Enabled;
end;

end.
