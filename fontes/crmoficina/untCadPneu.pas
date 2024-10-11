unit untCadPneu;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, JvExComCtrls,
  JvDBTreeView, Data.SqlExpr,
  Grids, DBGrids, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinscxPCPainter, Vcl.Mask, JvDateTimePicker,
  JvDBDateTimePicker, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.ImgList,
  cxImageComboBox, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxNavigator, cxContainer, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmCadPneu = class(TfrmBaseCad)
    PageControl2: TPageControl;
    tsIdentificacao: TTabSheet;
    Label6: TLabel;
    Label7: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label24: TLabel;
    dbID: TDBEdit;
    dbNumeroFogo: TDBEdit;
    dbSerie: TDBEdit;
    dbedt_IDCRMMARCAPNEU: TDBEdit;
    dbedtMARCA_DESCRICAO: TDBEdit;
    dbedt_IDCRMTIPOPNEU: TDBEdit;
    dbedtTIPO_DESCRICAO: TDBEdit;
    dbedt_IDCRMDIMENSAOPNEU: TDBEdit;
    dbedtDIMENSAO_DESCRICAO: TDBEdit;
    dbedt_IDCRMDESENHOPNEU: TDBEdit;
    dbedtDESENHO_DESCRICAO: TDBEdit;
    dbTipoAvaria: TDBEdit;
    dbLocalizacao: TDBEdit;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    dbcNovo: TDBCheckBox;
    dbcUtilizacao: TDBCheckBox;
    dbKmAcumulada: TDBEdit;
    dbGastoRecapagem: TDBEdit;
    dbGastoBorracharia: TDBEdit;
    cbNumeroVIda: TJvDBComboBox;
    cbTipoBorracha: TJvDBComboBox;
    GroupBox2: TGroupBox;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    dbedt_CODCFO: TDBEdit;
    dbedt_NOME: TDBEdit;
    dtDataCompra: TJvDBDateTimePicker;
    dbNumeroNota: TDBEdit;
    dbDot: TDBEdit;
    dbPreco: TDBEdit;
    dbCustoReposicao: TDBEdit;
    cbGarantia: TJvDBComboBox;
    dbStatus: TDBEdit;
    tsHistoricoMov: TTabSheet;
    ImageList1: TImageList;
    GroupBox3: TGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    imgSucata: TImage;
    lbEstoque: TLabel;
    imgRecapagem: TImage;
    lbRecapagem: TLabel;
    imgBorracharia: TImage;
    lbBorracharia: TLabel;
    imgEstoque: TImage;
    lbSucata: TLabel;
    Image1: TImage;
    Label25: TLabel;
    TabSheet3: TTabSheet;
    GroupBox4: TGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGrid1DBTableView1IDCRMPNEUHISTORICO: TcxGridDBColumn;
    cxGrid1DBTableView1STATUSANTIGO: TcxGridDBColumn;
    cxGrid1DBTableView1STATUSNOVO: TcxGridDBColumn;
    cxGrid1DBTableView1DATA: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIO: TcxGridDBColumn;
    cxGrid1DBTableView1KMACUMULADA: TcxGridDBColumn;
    cxGrid1DBTableView1POSICAOANTIGA: TcxGridDBColumn;
    cxGrid1DBTableView1POSICAONOVA: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOOBJETOANTIGO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOOBJETONOVO: TcxGridDBColumn;
    cxGridDBTableView1VIDA: TcxGridDBColumn;
    cxGridDBTableView1INDICADOR: TcxGridDBColumn;
    cxGridDBTableView1CODUND: TcxGridDBColumn;
    cxGridDBTableView1DATA: TcxGridDBColumn;
    cxGridDBTableView1USUARIO: TcxGridDBColumn;
    cxGrid1DBTableView1TIPORECAPAGEM: TcxGridDBColumn;
    cxGridDBTableView1TIPORECAPAGEM: TcxGridDBColumn;
    clkModelo: TcxDBLookupComboBox;
    Label26: TLabel;
    edtRecapagem: TEdit;
    DBCheckBox1: TDBCheckBox;
    tsAbastecimento: TTabSheet;
    GroupBox5: TGroupBox;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxGridDBTableView2IDCRMIMPORTACAO: TcxGridDBColumn;
    cxGridDBTableView2KM: TcxGridDBColumn;
    Label27: TLabel;
    dbtKmAcumulado: TDBText;
    dbedt_CODFILIAL: TDBEdit;
    dbedtFILIAL_NOMEFANTASIA: TDBEdit;
    Label28: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure dbedt_CODCFOExit(Sender: TObject);
    procedure dbedt_IDCRMMARCAPNEUExit(Sender: TObject);
    procedure dbedt_IDCRMTIPOPNEUExit(Sender: TObject);
    procedure dbedt_IDCRMDIMENSAOPNEUExit(Sender: TObject);
    procedure dbedt_IDCRMDESENHOPNEUExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tsIdentificacaoShow(Sender: TObject);
    procedure tsHistoricoMovShow(Sender: TObject);
    procedure tsAbastecimentoShow(Sender: TObject);
    procedure dbedt_CODFILIALExit(Sender: TObject);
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
  frmCadPneu: TfrmCadPneu;

implementation

{$R *.dfm}

uses untPrincipal, udmPrincipal, untFuncoes, udmPneu;

{ TfrmCadPneu }

procedure TfrmCadPneu.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbNumeroFogo.SetFocus;
end;

procedure TfrmCadPneu.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbNumeroFogo.SetFocus;
end;

procedure TfrmCadPneu.dbedt_CODCFOExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmPneu.cdsPneu, 'FCFO','CODCFO',['CODCFO','NOMEFORNECEDOR'],['CODCFO','NOME'],['Código','Nome'], '', Sender, false, True);

  dbedt_CODCFO.Modified := false;
  dbedt_NOME.Modified := false;
end;

procedure TfrmCadPneu.dbedt_CODFILIALExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmPneu.cdsPneu, 'GFILIAL','CODFILIAL',['CODFILIAL','DESCRICAOFILIAL'],
    ['CODFILIAL','NOMEFANTASIA'],['Código','Nome'],
    ' ' , Sender, false, True);

  dbedt_CODFILIAL.Modified := false;
  dbedtFILIAL_NOMEFANTASIA.Modified := false;
end;

procedure TfrmCadPneu.dbedt_IDCRMDESENHOPNEUExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmPneu.cdsPneu, 'CRMDESENHOPNEU','IDCRMDESENHO',['IDCRMDESENHO','DESCRICAODESENHO'],['IDCRMDESENHOPNEU','DESCRICAO'],['Código','Descrição'], '', Sender, false, True);

  dbedt_IDCRMDESENHOPNEU.Modified := false;
  dbedtDESENHO_DESCRICAO.Modified := false;
end;

procedure TfrmCadPneu.dbedt_IDCRMDIMENSAOPNEUExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmPneu.cdsPneu, 'CRMDIMENSAOPNEU','IDCRMDIMENSAO',['IDCRMDIMENSAO','DESCRICAODIMENSAO'],['IDCRMDIMENSAOPNEU','DESCRICAO'],['Código','Descrição'], '', Sender, false, True);

  dbedt_IDCRMDIMENSAOPNEU.Modified := false;
  dbedtDIMENSAO_DESCRICAO.Modified := false;
end;

procedure TfrmCadPneu.dbedt_IDCRMMARCAPNEUExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmPneu.cdsPneu, 'CRMMARCAPNEU','IDCRMMARCAPNEU',['IDCRMMARCAPNEU','DESCRICAOMARCA'],['IDCRMMARCAPNEU','DESCRICAO'],['Código','Descrição'], '', Sender, false, True);

  dbedt_IDCRMMARCAPNEU.Modified := false;
  dbedtMARCA_DESCRICAO.Modified := false;

  if dmPneu.cdsPneuIDCRMMARCAPNEU.AsInteger > 0 then
  begin
    dmPneu.qryModeloPneu.Close;
    dmPneu.qryModeloPneu.Params[0].AsInteger := 0; //dmPneu.cdsPneuCOLMARCA.AsInteger;
    dmPneu.qryModeloPneu.Params[1].AsInteger := dmPneu.cdsPneuIDCRMMARCAPNEU.AsInteger;
    dmPneu.qryModeloPneu.Open;
  end;
end;

procedure TfrmCadPneu.dbedt_IDCRMTIPOPNEUExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmPneu.cdsPneu, 'CRMTIPOPNEU','IDCRMTIPO',['IDCRMTIPO','DESCRICAOTIPO'],['IDCRMTIPOPNEU','DESCRICAO'],['Código','Descrição'], '', Sender, false, True);

  dbedt_IDCRMTIPOPNEU.Modified := false;
  dbedtTIPO_DESCRICAO.Modified := false;
end;

procedure TfrmCadPneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadPneu := nil;
end;

procedure TfrmCadPneu.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmPneu.cdsPneu;
end;

procedure TfrmCadPneu.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;

  if Key = VK_F2 then
    PageControl2.ActivePageIndex := 0
  else if Key = VK_F3 then
    PageControl2.ActivePageIndex := 1
  else if Key = VK_F4 then
    PageControl2.ActivePageIndex := 2;
end;

procedure TfrmCadPneu.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmPneu.cdsPneu.Open;
//  dmPneu.cdsPneu.Locate('IDCRMPNEU',
//  dmPneu.cdsPneu.FieldByName('IDCRMPNEU').AsInteger, []);

  dbNumeroFogo.SetFocus;
end;

function TfrmCadPneu.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbNumeroFogo.Text) = '' then
    Erro := Erro + 'Número Fogo' + #13;

  if Trim(dbSerie.Text) = '' then
    Erro := Erro + 'Série' + #13;

  if Trim(dbedtMARCA_DESCRICAO.Text) = '' then
    Erro := Erro + 'Marca' + #13;

  if Trim(dbedtTIPO_DESCRICAO.Text) = '' then
    Erro := Erro + 'Tipo' + #13;

  if Trim(dbedtDIMENSAO_DESCRICAO.Text) = '' then
    Erro := Erro + 'Dimensão' + #13;

  if Trim(dbedtDESENHO_DESCRICAO.Text) = '' then
    Erro := Erro + 'Desenho' + #13;

  if Trim(clkModelo.Text) = '' then
    Erro := Erro + 'Modelo' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadPneu.pCancelar;
begin
  inherited;

  with dmPneu.cdsPneu do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadPneu.pEditar;
begin
  inherited;

  with dmPneu.cdsPneu do
    if (FieldByName('IDCRMPNEU').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadPneu.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmPneu.cdsPneu do
    if (FieldByName('IDCRMPNEU').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMPNEU ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMPNEU = ' + dmPneu.cdsPneuIDCRMPNEU.AsString;
        pExec(txt);
        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadPneu.pGravar: boolean;
begin
  result := false;
  with dmPneu.cdsPneu do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadPneu.pNovo;
begin
  inherited;

  with dmPneu.cdsPneu do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadPneu.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmPneu.cdsPneu do
  begin
    chv := FieldByName('IDCRMPNEU').AsInteger;
    Close;
    Open;
    Locate('IDCRMPNEU', chv, []);
  end;
end;

procedure TfrmCadPneu.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02402.Enabled;
  btnEditar.Enabled := frmprincipal.A02403.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actPneu.Enabled;
  btnExcluir.Enabled := frmprincipal.A02404.Enabled;
  btnConfirmar.Enabled := frmprincipal.A02401.Enabled;
end;

procedure TfrmCadPneu.tsIdentificacaoShow(Sender: TObject);
begin
  inherited;
  if dmPneu.cdsPneuIDCRMMARCAPNEU.AsInteger > 0 then
  begin
    dmPneu.qryModeloPneu.Close;
    dmPneu.qryModeloPneu.Params[0].AsInteger := 0;
    dmPneu.qryModeloPneu.Params[1].AsInteger := dmPneu.cdsPneuIDCRMMARCAPNEU.AsInteger;
    dmPneu.qryModeloPneu.Open;
  end;

  with dmPneu do
  begin
    qryKM.Close;
    qryKM.Params[0].AsInteger := fGetColigada;
    qryKM.Params[1].AsInteger := cdsPneuIDCRMPNEU.AsInteger;
    qryKM.Open;
  end;
end;

procedure TfrmCadPneu.tsAbastecimentoShow(Sender: TObject);
begin
  with dmPneu do
  begin
    cdsAbastecimento.Close;
    sqlAbastecimento.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    sqlAbastecimento.ParamByName('IDCRMPNEU').AsInteger := cdsPneuIDCRMPNEU.AsInteger;
    cdsAbastecimento.Open;
  end;
end;

procedure TfrmCadPneu.tsHistoricoMovShow(Sender: TObject);
var
  qryAux : TSQLQuery;
begin
  CriaQuery(qryAux);
  qryAux.CommandText := ' SELECT COUNT(IDCRMPNEUHISTORICO) TOTAL '+
                        ' FROM CRMPNEUHISTORICO                  '+
                        ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                        ' AND IDCRMPNEU ='+ dmPneu.cdsPneuIDCRMPNEU.AsString +
                        ' AND STATUSNOVO = ''R'' ';
  qryAux.Open;
  if not qryAux.IsEmpty then
    edtRecapagem.Text := qryAux.FieldByName('TOTAL').AsString
  else
    edtRecapagem.Text := '0';

  qryAux.Free;
end;

end.
