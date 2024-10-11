unit untCadColaborador;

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
  TfrmCadColaborador = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbNome: TDBEdit;
    chkAtivo: TDBCheckBox;
    Label3: TLabel;
    dbNomeFantasia: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure dbIDChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    MudouCodigo : Boolean;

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
  frmCadColaborador: TfrmCadColaborador;

implementation

{$R *.dfm}

uses untPrincipal, udmColaborador, udmPrincipal, untFuncoes;

{ TfrmCadColaborador }

procedure TfrmCadColaborador.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbID.SetFocus;
end;

procedure TfrmCadColaborador.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbID.SetFocus;
end;

procedure TfrmCadColaborador.dbIDChange(Sender: TObject);
begin
  inherited;

  MudouCodigo := True;
end;

procedure TfrmCadColaborador.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadColaborador := nil;
end;

procedure TfrmCadColaborador.FormCreate(Sender: TObject);
begin
  inherited;

  MudouCodigo := False;

  cdsPad := dmColaborador.cdsColaborador;
end;

procedure TfrmCadColaborador.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmColaborador.cdsColaborador.Open;
//  dmColaborador.cdsColaborador.Locate('IDCRMCOLABORADOR',
//  dmColaborador.cdsColaborador.FieldByName('IDCRMCOLABORADOR').AsInteger, []);

  if dmColaborador.cdsColaborador.State = dsInsert then
    MudouCodigo := True;

  dbID.SetFocus;
end;

function TfrmCadColaborador.fValidaCampos: boolean;
  function CodigoInternoJaExistente: Boolean;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT COUNT(*) FROM CRMCOLABORADOR WHERE IDCRMCOLABORADOR = ' + dmColaborador.cdsColaboradorIDCRMCOLABORADOR.AsString +
                             '    AND CODCOLIGADA = ' + dmColaborador.cdsColaboradorCODCOLIGADA.AsString;
      sqlAux1.Open;

      Result := not sqlAux1.IsEmpty;
    end;
  end;


var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbID.Text) = '' then
    Erro := Erro + 'Código' + #13;

  if Trim(dbNome.Text) = '' then
    Erro := Erro + 'Nome' + #13;

  if Trim(dbNomeFantasia.Text) = '' then
    Erro := Erro + 'Nome Fantasia' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;(*
  else if (MudouCodigo) and (CodigoInternoJaExistente) then
  begin
    Application.MessageBox(PChar('Atenção, código já existente!'), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;  *)
end;

procedure TfrmCadColaborador.pCancelar;
begin
  inherited;

  with dmColaborador.cdsColaborador do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadColaborador.pEditar;
begin
  inherited;

  with dmColaborador.cdsColaborador do
    if (FieldByName('IDCRMCOLABORADOR').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadColaborador.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmColaborador.cdsColaborador do
    if (FieldByName('IDCRMCOLABORADOR').AsInteger > 0) then
    begin
      Try
        txt := 'delete ' + 'from CRMCOLABORADOR ' + 'where CODCOLIGADA = ' +
          inttostr(fGetColigada) + ' ' + 'and IDCRMCOLABORADOR = ' +
          dmColaborador.cdsColaborador.FieldByName('IDCRMCOLABORADOR').AsString;
        //
        dmPrincipal.sqlAux1.Close;
        dmPrincipal.sqlAux1.CommandText := txt;
        dmPrincipal.sqlAux1.ExecSQL(true);
      Except
      End;

      pRefresh;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadColaborador.pGravar: boolean;
var Erro : String;
begin
  result := false;

  with dmColaborador.cdsColaborador do
  begin
    // pGrardarDireitos;
    try
      Post;
    except on e: exception do
      begin
        Erro := e.Message;

        if Pos('KEY VIOLATION', UpperCase(Erro)) <> 0 then
        begin
          Application.MessageBox('Atenção, código já existente!', 'CRMi', MB_ICONWARNING);
          dbID.SetFocus;
          Abort;
        end;
      end;
    end;

   if (ApplyUpdates(0) > 0) then
     raise Exception.Create('Erro ao incluir registro');

    result := true;
  end;
end;

procedure TfrmCadColaborador.pNovo;
begin
  inherited;

  with dmColaborador.cdsColaborador do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadColaborador.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmColaborador.cdsColaborador do
  begin
    chv := FieldByName('IDCRMCOLABORADOR').AsInteger;
    Close;
    Open;
    Locate('IDCRMCOLABORADOR', chv, []);
  end;
end;

procedure TfrmCadColaborador.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A00802.Enabled;
  btnEditar.Enabled := frmprincipal.A00803.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actColaborador.Enabled;
  btnExcluir.Enabled := frmprincipal.A00804.Enabled;
  btnConfirmar.Enabled := frmprincipal.A00801.Enabled;
end;

end.
