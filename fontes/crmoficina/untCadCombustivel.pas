unit untCadCombustivel;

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
  TfrmCadCombustivel = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
    Label3: TLabel;
    dbedt_codund: TDBEdit;
    dbedtcodund_DESCRICAOUNIDADE: TDBEdit;
    Label4: TLabel;
    DBEdit_CODIGOPRD: TDBEdit;
    DBEditDescPrd: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure dbedt_codundExit(Sender: TObject);
    procedure DBEdit_CODIGOPRDExit(Sender: TObject);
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
  frmCadCombustivel: TfrmCadCombustivel;

implementation

{$R *.dfm}

uses untPrincipal, udmCombustivel, udmPrincipal, untFuncoes;

{ TfrmCadCombustivel }

procedure TfrmCadCombustivel.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  DBEdit_CODIGOPRD.SetFocus;
end;

procedure TfrmCadCombustivel.btnEditarClick(Sender: TObject);
begin
  inherited;

  DBEdit_CODIGOPRD.SetFocus;
end;

procedure TfrmCadCombustivel.DBEdit_CODIGOPRDExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmCombustivel.cdsCombustivel, 'TPRODUTO','CODIGOPRD',['CODIGOPRD','DESCRICAOPRODUTO','IDPRD'],['CODIGOPRD','NOMEFANTASIA','IDPRD'],['Produto','Descrição'], '', Sender, false, true);
    dmCombustivel.buscaUnidade;
  end;
  DBEdit_CODIGOPrd.Modified := false;
  DBEditDescPrd.Modified := false;
end;

procedure TfrmCadCombustivel.dbedt_codundExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmCombustivel.cdsCombustivel, 'TUND','CODUND',['CODUND','DESCRICAOUNIDADE'],['CODUND','DESCRICAO'],['Código','Nome'], '', Sender, false, false);

  dbedt_codund.Modified := false;
  dbedtcodund_DESCRICAOUNIDADE.Modified := false;
end;

procedure TfrmCadCombustivel.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadCombustivel := nil;
end;

procedure TfrmCadCombustivel.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmCombustivel.cdsCombustivel;
end;

procedure TfrmCadCombustivel.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmCombustivel.cdsCombustivel.Open;
//  dmCombustivel.cdsCombustivel.Locate('IDCRMCOMBUSTIVEL',
//  dmCombustivel.cdsCombustivel.FieldByName('IDCRMCOMBUSTIVEL').AsInteger, []);

  DBEdit_CODIGOPRD.SetFocus;
end;

function TfrmCadCombustivel.fValidaCampos: boolean;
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

procedure TfrmCadCombustivel.pCancelar;
begin
  inherited;

  with dmCombustivel.cdsCombustivel do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadCombustivel.pEditar;
begin
  inherited;

  with dmCombustivel.cdsCombustivel do
    if (FieldByName('IDCRMCOMBUSTIVEL').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadCombustivel.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmCombustivel.cdsCombustivel do
    if (FieldByName('IDCRMCOMBUSTIVEL').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMCOMBUSTIVEL ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMCOMBUSTIVEL = ' + dmCombustivel.cdsCombustivelIDCRMCOMBUSTIVEL.AsString;
        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadCombustivel.pGravar: boolean;
begin
  result := false;
  with dmCombustivel.cdsCombustivel do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadCombustivel.pNovo;
begin
  inherited;

  with dmCombustivel.cdsCombustivel do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadCombustivel.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmCombustivel.cdsCombustivel do
  begin
    chv := FieldByName('IDCRMCOMBUSTIVEL').AsInteger;
    Close;
    Open;
    Locate('IDCRMCOMBUSTIVEL', chv, []);
  end;
end;

procedure TfrmCadCombustivel.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01702.Enabled;
  btnEditar.Enabled := frmprincipal.A01703.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actCombustivel.Enabled;
  btnExcluir.Enabled := frmprincipal.A01704.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01701.Enabled;
end;

end.
