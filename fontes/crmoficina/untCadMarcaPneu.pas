unit untCadMarcaPneu;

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
  dxSkinsDefaultPainters, dxSkinscxPCPainter, Vcl.Mask, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxPCdxBarPopupMenu, cxNavigator, cxPC;

type
  TfrmCadMarcaPneu = class(TfrmBaseCad)
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Modelos: TcxTabSheet;
    dbDESCRICAO: TDBEdit;
    Label7: TLabel;
    dbID: TDBEdit;
    Label6: TLabel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    Panel3: TPanel;
    btInserir: TJvXPButton;
    btEditar: TJvXPButton;
    btExcluir: TJvXPButton;
    cxGrid1DBTableView1IDCRMMODELOPNEU: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure btInserirClick(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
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
  frmCadMarcaPneu: TfrmCadMarcaPneu;

implementation

{$R *.dfm}

uses untPrincipal, udmMarcaPneu, udmPrincipal, untFuncoes, untCadModeloPneu;

{ TfrmCadMarcaPneu }

procedure TfrmCadMarcaPneu.btEditarClick(Sender: TObject);
begin
  inherited;
  if (dmMarcaPneu.cdsModeloPneu.IsEmpty) then
    Exit;

  if frmCadModeloPneu <> nil then
    frmCadModeloPneu.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadModeloPneu, frmCadModeloPneu);
    frmCadModeloPneu.ShowModal;
  end;

  if dmMarcaPneu.cdsModeloPneu.State <> dsBrowse then
    dmMarcaPneu.cdsModeloPneu.Cancel;

end;

procedure TfrmCadMarcaPneu.btExcluirClick(Sender: TObject);
var
  txt :string;
begin
  inherited;

  if (dmMarcaPneu.cdsModeloPneu.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmMarcaPneu.cdsModeloPneu do
  begin
    try
      txt := ' DELETE FROM CRMMODELOPNEU ' +
             '  WHERE CODCOLIGADA = ' + inttostr(dmMarcaPneu.cdsMarcaPneuCODCOLIGADA.AsInteger) +
             '    AND IDCRMMODELOPNEU = ' + dmMarcaPneu.cdsModeloPneuIDCRMMODELOPNEU.AsString;
      pExec(txt);

      dmMarcaPneu.dtsMarcaPneuDataChange(Nil, Nil);
    except
    end;
  end;
end;

procedure TfrmCadMarcaPneu.btInserirClick(Sender: TObject);
begin
  inherited;

  if dmMarcaPneu.cdsMarcaPneu.State <> dsBrowse then
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Exit;

  dmMarcaPneu.cdsModeloPneu.Insert;

  if frmCadModeloPneu <> nil then
    frmCadModeloPneu.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadModeloPneu, frmCadModeloPneu);
    frmCadModeloPneu.ShowModal;
  end;

end;

procedure TfrmCadMarcaPneu.btnAdicionarClick(Sender: TObject);
begin
  inherited;

 if dbDESCRICAO.CanFocus then
  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadMarcaPneu.btnEditarClick(Sender: TObject);
begin
  inherited;

 if dbDESCRICAO.CanFocus then
  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadMarcaPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadMarcaPneu := nil;
end;

procedure TfrmCadMarcaPneu.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmMarcaPneu.cdsMarcaPneu;
end;

procedure TfrmCadMarcaPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

 if dbDESCRICAO.CanFocus then
  dbDESCRICAO.SetFocus;
end;

function TfrmCadMarcaPneu.fValidaCampos: boolean;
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

procedure TfrmCadMarcaPneu.pCancelar;
begin
  inherited;

  with dmMarcaPneu.cdsMarcaPneu do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadMarcaPneu.pEditar;
begin
  inherited;

  with dmMarcaPneu.cdsMarcaPneu do
    if (FieldByName('IDCRMMARCAPNEU').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadMarcaPneu.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmMarcaPneu.cdsMarcaPneu do
    if (FieldByName('IDCRMMARCAPNEU').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMMARCAPNEU ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMMARCAPNEU = ' + dmMarcaPneu.cdsMarcaPneuIDCRMMARCAPNEU.AsString;

        pExec(txt);
        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadMarcaPneu.pGravar: boolean;
begin
  result := false;
  with dmMarcaPneu.cdsMarcaPneu do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadMarcaPneu.pNovo;
begin
  inherited;

  with dmMarcaPneu.cdsMarcaPneu do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadMarcaPneu.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmMarcaPneu.cdsMarcaPneu do
  begin
    chv := FieldByName('IDCRMMARCAPNEU').AsInteger;
    Close;
    Open;
    Locate('IDCRMMARCAPNEU', chv, []);
  end;
end;

procedure TfrmCadMarcaPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01802.Enabled;
  btnEditar.Enabled := frmprincipal.A01803.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actMarcaPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A01804.Enabled;
  btnConfirmar.Enabled := frmprincipal.A01801.Enabled;
end;

end.
