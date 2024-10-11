unit untCadObjeto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, JvExComCtrls,
  JvDBTreeView, ShellAPI,
  Grids, DBGrids, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinscxPCPainter, Vcl.Mask, JvDateTimePicker,
  JvDBDateTimePicker, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxNavigator, Vcl.ExtDlgs;

type
  TfrmCadObjeto = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    dbID: TDBEdit;
    dbDescricao: TDBEdit;
    dbcAtivo: TDBCheckBox;
    lcbTipoObjeto: TDBLookupComboBox;
    Label3: TLabel;
    lcbModeloObjeto: TDBLookupComboBox;
    Label4: TLabel;
    dbNumeroFrota: TDBEdit;
    Label5: TLabel;
    dbPrefixo: TDBEdit;
    Label8: TLabel;
    dbPlaca: TDBEdit;
    Label10: TLabel;
    dbcEstadoConservacao: TDBComboBox;
    Label11: TLabel;
    Label12: TLabel;
    dbTransmissao: TDBEdit;
    Label13: TLabel;
    dbDiferencial: TDBEdit;
    Label14: TLabel;
    dbAnoFabricacao: TDBEdit;
    Label15: TLabel;
    dbAnoModelo: TDBEdit;
    dtDataCompra: TJvDBDateTimePicker;
    Label16: TLabel;
    dtDataVenda: TJvDBDateTimePicker;
    Label17: TLabel;
    Label18: TLabel;
    dbValorCompra: TDBEdit;
    Label19: TLabel;
    dbValorVenda: TDBEdit;
    Label20: TLabel;
    dbKmInicial: TDBEdit;
    Label21: TLabel;
    Label22: TLabel;
    dbTipoCarroceria: TDBEdit;
    Label23: TLabel;
    dbPotenciaMotor: TDBEdit;
    Label24: TLabel;
    dbMarcaMotor: TDBEdit;
    Label25: TLabel;
    dbModeloMotor: TDBEdit;
    Label26: TLabel;
    dbCodigoRenavam: TDBEdit;
    Label27: TLabel;
    dbChassi: TDBEdit;
    Label28: TLabel;
    dbConsumoMedio: TDBEdit;
    Label29: TLabel;
    dbErro: TDBEdit;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    dbedt_CHAPA: TDBEdit;
    dbedt_NOME: TDBEdit;
    TabSheet2: TTabSheet;
    Label33: TLabel;
    DBEdit21: TDBEdit;
    Label34: TLabel;
    DBEdit22: TDBEdit;
    Label35: TLabel;
    DBEdit23: TDBEdit;
    Label36: TLabel;
    DBEdit24: TDBEdit;
    TabSheet3: TTabSheet;
    lcbFabricante: TDBLookupComboBox;
    Label38: TLabel;
    dbmObs: TDBMemo;
    btInserir: TJvXPButton;
    btEditar: TJvXPButton;
    btExcluir: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    Label39: TLabel;
    lcbFilial: TDBLookupComboBox;
    Label40: TLabel;
    dbedtPAI_IDCRMOBJETO: TDBEdit;
    dbedtPAI_DESCRICAO: TDBEdit;
    TabSheet4: TTabSheet;
    tvHierarquia: TTreeView;
    dbedit_CODCCUSTO: TDBEdit;
    dbeditCCUSTO_NOME: TDBEdit;
    Label41: TLabel;
    TabSheet5: TTabSheet;
    btInserirIndicador: TJvXPButton;
    btEditarIndicador: TJvXPButton;
    btExcluirIndicador: TJvXPButton;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1IDCRMINDICADORUSO: TcxGridDBColumn;
    cxGridDBTableView1DESCRICAO: TcxGridDBColumn;
    dbedt_codund: TDBEdit;
    dbedtcodund_descricao: TDBEdit;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1POSICAOATUALINDICADORUSO: TcxGridDBColumn;
    tsAnexo: TTabSheet;
    Panel5: TPanel;
    JvXPButton2: TJvXPButton;
    JvXPButton1: TJvXPButton;
    JvXPButton3: TJvXPButton;
    cxGrid5: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridDBTableView4CODCOLIGADA: TcxGridDBColumn;
    cxGridDBTableView4IDCRMANEXO: TcxGridDBColumn;
    cxGridDBTableView4CAMINHO: TcxGridDBColumn;
    cxGridDBTableView4USUARIOANEXO: TcxGridDBColumn;
    cxGridDBTableView4DATAANEXO: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    OpenDialog1: TOpenDialog;
    GroupBox1: TGroupBox;
    JvXPButton4: TJvXPButton;
    DBImage1: TDBImage;
    imgOpen: TOpenPictureDialog;
    tsPrefixos: TTabSheet;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxGridDBTableView2CODCOLIGADA: TcxGridDBColumn;
    cxGridDBTableView2IDCRMOBJETO: TcxGridDBColumn;
    cxGridDBTableView2IDHISTORICO: TcxGridDBColumn;
    cxGridDBTableView2PREFIXO: TcxGridDBColumn;
    cxGridDBTableView2USUARIO: TcxGridDBColumn;
    cxGridDBTableView2DATACADASTRO: TcxGridDBColumn;
    cxGridDBTableView2Column1: TcxGridDBColumn;
    cxGridDBTableView2Column2: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure btInserirClick(Sender: TObject);
    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure PageControl2Change(Sender: TObject);
    procedure dbedtPAI_IDCRMOBJETOExit(Sender: TObject);
    procedure tvHierarquiaAdvancedCustomDrawItem(Sender: TCustomTreeView;
      Node: TTreeNode; State: TCustomDrawState; Stage: TCustomDrawStage;
      var PaintImages, DefaultDraw: Boolean);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure dbedit_CODCCUSTOExit(Sender: TObject);
    procedure btInserirIndicadorClick(Sender: TObject);
    procedure cxGridDBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btEditarIndicadorClick(Sender: TObject);
    procedure btExcluirIndicadorClick(Sender: TObject);
    procedure dbedt_codundExit(Sender: TObject);
    procedure TabSheet4Show(Sender: TObject);
    procedure JvXPButton2Click(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure JvXPButton3Click(Sender: TObject);
    procedure tsAnexoShow(Sender: TObject);
    procedure JvXPButton4Click(Sender: TObject);
    procedure tsPrefixosShow(Sender: TObject);
    procedure dbedt_CHAPAExit(Sender: TObject);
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
    procedure pVerificaUltimoPrefixo;
  end;

var
  frmCadObjeto: TfrmCadObjeto;

implementation

{$R *.dfm}

uses untPrincipal, udmObjeto, udmPrincipal, untFuncoes, untCadObjetoCheckList,
  untCadObjetoIndicadorUso;

{ TfrmCadObjeto }

procedure TfrmCadObjeto.btEditarClick(Sender: TObject);
begin
  inherited;

  if (dmObjeto.cdsObjetoCheck.IsEmpty) then
    Exit;

  if not (dmObjeto.cdsObjetoCheck.State in [dsInsert, dsEdit]) then dmObjeto.cdsObjetoCheck.Edit;

  if frmCadObjetoCheckList <> nil then
    frmCadObjetoCheckList.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadObjetoCheckList, frmCadObjetoCheckList);
    frmCadObjetoCheckList.ShowModal;
  end;

  if dmObjeto.cdsObjetoCheck.State <> dsBrowse then
    dmObjeto.cdsObjetoCheck.Cancel;
end;

procedure TfrmCadObjeto.btEditarIndicadorClick(Sender: TObject);
begin
  inherited;
  if (dmObjeto.cdsObjetoIndicadorUso.IsEmpty) then
    Exit;

  if not (dmObjeto.cdsObjetoIndicadorUso.State in [dsInsert, dsEdit]) then dmObjeto.cdsObjetoIndicadorUso.Edit;

  if frmCadObjetoIndicadorUso <> nil then
    frmCadObjetoIndicadorUso.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadObjetoIndicadorUso, frmCadObjetoIndicadorUso);
    frmCadObjetoIndicadorUso.ShowModal;
  end;

  if dmObjeto.cdsObjetoIndicadorUso.State <> dsBrowse then
    dmObjeto.cdsObjetoIndicadorUso.Cancel;
end;

procedure TfrmCadObjeto.btExcluirClick(Sender: TObject);
var
  txt :string;
begin
  inherited;

  if (dmObjeto.cdsObjetoCheck.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmObjeto.cdsObjetoCheck do
  begin
    try
      txt := ' DELETE FROM CRMOBJETOCHECKLIST ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMOBJETOCHECKLIST = ' + dmObjeto.cdsObjetoCheckIDCRMOBJETOCHECKLIST.AsString;
      pExec(txt);

      dmObjeto.dtsObjetoDataChange(Nil, Nil);
    except
    end;
  end;
end;

procedure TfrmCadObjeto.btExcluirIndicadorClick(Sender: TObject);
var
  txt:string;
begin
  inherited;
  if (dmObjeto.cdsObjetoIndicadorUso.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmObjeto.cdsObjetoIndicadorUso do
  begin
    try
      txt := ' DELETE FROM CRMOBJETOINDICADORUSO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMOBJETOINDICADORUSO = ' + dmObjeto.cdsObjetoIndicadorUsoIDCRMOBJETOINDICADORUSO.AsString;
      pExec(txt);

      dmObjeto.dtsObjetoDataChange(Nil, Nil);
    except
    end;
  end;
end;

procedure TfrmCadObjeto.btInserirClick(Sender: TObject);
begin
  inherited;

  dmObjeto.cdsObjetoCheck.Insert;

  if frmCadObjetoCheckList <> nil then
    frmCadObjetoCheckList.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadObjetoCheckList, frmCadObjetoCheckList);
    frmCadObjetoCheckList.ShowModal;
  end;
end;

procedure TfrmCadObjeto.btInserirIndicadorClick(Sender: TObject);
begin
  inherited;
  dmObjeto.cdsObjetoIndicadorUso.Insert;

  if frmCadObjetoIndicadorUso <> nil then
    frmCadObjetoIndicadorUso.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadObjetoIndicadorUso, frmCadObjetoIndicadorUso);
    frmCadObjetoIndicadorUso.ShowModal;
  end;
end;

procedure TfrmCadObjeto.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  PageControl2.TabIndex := 0;
  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadObjeto.btnAnteriorClick(Sender: TObject);
begin
  inherited;

  if tvHierarquia.CanFocus then
  begin
    dmObjeto.CarregaEstruturaHierarquia(dmObjeto.cdsObjetoIDCRMOBJETO.AsInteger);
    tvHierarquia.SetFocus;
  end;
end;

procedure TfrmCadObjeto.btnEditarClick(Sender: TObject);
begin
  inherited;
  PageControl2.TabIndex := 0;
  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadObjeto.btnPrimeiroClick(Sender: TObject);
begin
  inherited;

  if tvHierarquia.CanFocus then
  begin
    dmObjeto.CarregaEstruturaHierarquia(dmObjeto.cdsObjetoIDCRMOBJETO.AsInteger);
    tvHierarquia.SetFocus;
  end;
end;

procedure TfrmCadObjeto.btnProximoClick(Sender: TObject);
begin
  inherited;

  if tvHierarquia.CanFocus then
  begin
    dmObjeto.CarregaEstruturaHierarquia(dmObjeto.cdsObjetoIDCRMOBJETO.AsInteger);
    tvHierarquia.SetFocus;
  end;
end;

procedure TfrmCadObjeto.btnUltimoClick(Sender: TObject);
begin
  inherited;

 if tvHierarquia.CanFocus then
  begin
    dmObjeto.CarregaEstruturaHierarquia(dmObjeto.cdsObjetoIDCRMOBJETO.AsInteger);
    tvHierarquia.SetFocus;
  end;
end;

procedure TfrmCadObjeto.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;

  btEditarClick(Nil);
end;

procedure TfrmCadObjeto.cxGridDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  btEditarIndicadorClick(nil);
end;

procedure TfrmCadObjeto.dbedit_CODCCUSTOExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmObjeto.cdsObjeto, 'GCCUSTO','CODCCUSTO',['CODCCUSTO','DESCRICAOCCUSTO'],['CODCCUSTO','NOME'],['Código','Nome'], '', Sender, false, True);

  dbedit_CODCCUSTO.Modified := false;
  dbeditCCUSTO_NOME.Modified := false;
end;

procedure TfrmCadObjeto.dbedtPAI_IDCRMOBJETOExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmObjeto.cdsObjeto, 'CRMOBJETO','IDCRMOBJETO',['IDCRMOBJETOPAI','DESCRICAOPAI'],['IDCRMOBJETO','DESCRICAO'],['Código','Descrição'], '', Sender, false, True);

  dbedtPAI_IDCRMOBJETO.Modified := false;
  dbedtPAI_DESCRICAO.Modified := false;
end;

procedure TfrmCadObjeto.dbedt_CHAPAExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmObjeto.cdsObjeto, 'PFUNC','CHAPA',['CHAPA', 'NOMECHAPA'],
    ['CHAPA', 'NOME'],['Chapa', 'Nome'], 'AND CODSITUACAO IN (''A'', ''F'')', Sender, false, True);

  dbedt_CHAPA.Modified := false;
  dbedt_NOME.Modified := false;
end;

procedure TfrmCadObjeto.dbedt_codundExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmObjeto.cdsObjeto, 'TUND','CODUNDPNEU',['CODUNDPNEU','DESCRICAOUNIDADE'],['CODUND','DESCRICAO'],['Código','Nome'], '', Sender, false, false);

  dbedt_codund.Modified := false;
  dbedtcodund_descricao.Modified := false;
end;

procedure TfrmCadObjeto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadObjeto := nil;
end;

procedure TfrmCadObjeto.FormCreate(Sender: TObject);
begin
  PageControl2.ActivePageIndex := 0;

  inherited;

  cdsPad := dmObjeto.cdsObjeto;
end;

procedure TfrmCadObjeto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;

  if Key = VK_F4 then
  begin
    PageControl2.ActivePageIndex := 0;
    PageControl2Change(Nil);
  end
  else if Key = VK_F5 then
  begin
    PageControl2.ActivePageIndex := 1;
    PageControl2Change(Nil);
  end
  else if Key = VK_F6 then
  begin
    PageControl2.ActivePageIndex := 2;
    PageControl2Change(Nil);
  end
  else if Key = VK_F7 then
  begin
    PageControl2.ActivePageIndex := 3;
    PageControl2Change(Nil);
  end
  else if key = VK_F8 then
  begin
    PageControl2.ActivePageIndex := 4;
    PageControl2Change(Nil);
  end;
end;

procedure TfrmCadObjeto.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmObjeto.cdsObjeto.Open;
//  dmObjeto.cdsObjeto.Locate('IDCRMOBJETO',
//  dmObjeto.cdsObjeto.FieldByName('IDCRMOBJETO').AsInteger, []);
  PageControl2.TabIndex := 0;
  dbDESCRICAO.SetFocus;

  if dmObjeto.cdsObjeto.State in [dsEdit] then
  begin
    dbPrefixo.ReadOnly := true;
    lcbFilial.ReadOnly := true;
    dbedit_CODCCUSTO.ReadOnly := true;
    dbeditCCUSTO_NOME.ReadOnly := true;
  end;
end;

function TfrmCadObjeto.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbNumeroFrota.Text) = '' then
    Erro := Erro + 'Nº Frota' + #13;

  if Trim(dbDESCRICAO.Text) = '' then
    Erro := Erro + 'Descrição' + #13;

  if Trim(lcbTipoObjeto.Text) = '' then
    Erro := Erro + 'Tipo Objeto' + #13;

  if Trim(lcbModeloObjeto.Text) = '' then
    Erro := Erro + 'Modelo Objeto' + #13;

  if Trim(dbPlaca.Text) = '' then
    Erro := Erro + 'Placa' + #13;

  if Trim(lcbFabricante.Text) = '' then
    Erro := Erro + 'Fabricante' + #13;

  if Trim(dbcEstadoConservacao.Text) = '' then
    Erro := Erro + 'Estado Conservação' + #13;

  if Trim(lcbFilial.Text) = '' then
    Erro := Erro + 'Filial' + #13;

  if Trim(dbPrefixo.Text) = '' then
    Erro := Erro + 'Prefixo' + #13;

  if Trim(dbAnoFabricacao.Text) = '' then
    Erro := Erro + 'Ano Fabricação' + #13;

  if Trim(dbAnoModelo.Text) = '' then
    Erro := Erro + 'Ano Modelo' + #13;

  if Trim(dbCodigoRenavam.Text) = '' then
    Erro := Erro + 'Código do Renavam' + #13;

  if Trim(dbChassi.Text)  =  '' then
    Erro := Erro + 'Chassi / Série' + #13;

  if Trim(dbedit_CODCCUSTO.Text) = '' then
    Erro := Erro + 'Centro de Custo' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end
  else if (not dmObjeto.cdsObjetoIDCRMOBJETO.IsNull) and ((dmObjeto.cdsObjetoIDCRMOBJETO.AsInteger) = (dmObjeto.cdsObjetoIDCRMOBJETOPAI.AsInteger)) then
  begin
    Application.MessageBox(PChar('Atenção, o objeto pai não pode ser igual ao objeto de cadastro!'), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadObjeto.JvXPButton1Click(Sender: TObject);
begin
  if (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes) then
  begin
    deletefile(dmObjeto.cdsAnexosCAMINHO.AsString);
    dmObjeto.cdsAnexos.Delete;
    if dmObjeto.cdsAnexos.ApplyUpdates(0) = 0 then
      Application.MessageBox('Anexo Excluído com sucesso.','CRMi', MB_OK);
  end;
end;

procedure TfrmCadObjeto.JvXPButton2Click(Sender: TObject);
  procedure copiarArquivos(origem, destino, pasta : String);
  var
    Dados: TSHFileOpStruct;
  begin
    if not DirectoryExists(pasta) then
      ForceDirectories(pasta);

    FillChar(Dados,SizeOf(Dados), 0);
    with Dados do
    begin
      wFunc := FO_COPY;
      pFrom := PChar(origem);
      pTo := PChar(destino);
      fFlags:= FOF_ALLOWUNDO;
    end;
    SHFileOperation(Dados);
  end;

var
  Origem, Destino, Pasta : String;
  id : integer;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT CAMINHOANEXOSOBJETO '+
                           ' FROM CRMPARAMETROS   '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada);
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      Destino := sqlAux1.FieldByName('CAMINHOANEXOSOBJETO').AsString;
      with dmObjeto do
      begin
        cdsAnexos.Append;
        if OpenDialog1.Execute then
        begin
          Origem := OpenDialog1.FileName;
          Pasta := Destino +'\OBJETO '+ cdsObjetoIDCRMOBJETO.AsString;
          Destino := Destino +'\OBJETO '+ cdsObjetoIDCRMOBJETO.AsString
                     +'\'+ ExtractFileName(OpenDialog1.FileName);

          if not DirectoryExists(pasta) then
            ForceDirectories(pasta);

          CopyFile(PChar(Origem), PChar(Destino), False );

      //    copiarArquivos(Origem, Destino, Pasta);
          cdsAnexosCAMINHO.AsString := Destino;
          if cdsAnexosSEQ.Value = null then
            cdsAnexosIDCRMANEXO.AsInteger := 1
          else
            cdsAnexosIDCRMANEXO.AsInteger := cdsAnexosSEQ.Value;
          cdsAnexosUSUARIOANEXO.AsString := fGetNomeUsuario;
          cdsAnexosDATAANEXO.AsDateTime := date;
          cdsAnexos.Post;
          cdsAnexos.ApplyUpdates(0);
        end;
      end;
    end
    else
      Application.MessageBox(PChar('Caminho do Anexo não está preenchido. '+
                                   ' Por Favor preencha nos Parametros Gerais do Sistema.'), 'CRMi', MB_ICONWARNING);
  end;
end;

procedure TfrmCadObjeto.JvXPButton3Click(Sender: TObject);
var
  caminho : String;
begin
  caminho := dmObjeto.cdsAnexosCAMINHO.AsString;
  ShellExecute(Application.HANDLE, 'open', PChar(ExtractFilePath(caminho)),nil,nil,SW_SHOWNORMAL);
end;

procedure TfrmCadObjeto.JvXPButton4Click(Sender: TObject);
begin
  inherited;
  if not (dmObjeto.cdsObjeto.State in [dsEdit, dsInsert]) then
    dmObjeto.cdsObjeto.Edit;

  if imgOpen.Execute then
    DBImage1.Picture.LoadFromFile(imgOpen.FileName);
end;

procedure TfrmCadObjeto.PageControl2Change(Sender: TObject);
begin
  inherited;

  if PageControl2.ActivePageIndex = 0 then
    dbNumeroFrota.SetFocus
  else if PageControl2.ActivePageIndex = 4 then
    dbmObs.SetFocus;
end;

procedure TfrmCadObjeto.pCancelar;
begin
  inherited;

  with dmObjeto.cdsObjeto do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadObjeto.pEditar;
begin
  inherited;

  with dmObjeto.cdsObjeto do
    if (FieldByName('IDCRMOBJETO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadObjeto.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmObjeto.cdsObjeto do
    if (FieldByName('IDCRMOBJETO').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMOBJETO ' +

             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMOBJETO = ' + dmObjeto.cdsObjetoIDCRMOBJETO.AsString;
        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadObjeto.pGravar: boolean;
begin
  result := false;
  with dmObjeto.cdsObjeto do
  begin
    Post;
    pVerificaUltimoPrefixo;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadObjeto.pNovo;
begin
  inherited;

  with dmObjeto.cdsObjeto do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadObjeto.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmObjeto.cdsObjeto do
  begin
    chv := FieldByName('IDCRMOBJETO').AsInteger;
    Close;
    Open;
    Locate('IDCRMOBJETO', chv, []);
  end;
end;

procedure TfrmCadObjeto.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A00802.Enabled;
  btnEditar.Enabled := frmprincipal.A00803.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actObjeto.Enabled;
  btnExcluir.Enabled := frmprincipal.A00804.Enabled;
  btnConfirmar.Enabled := frmprincipal.A00801.Enabled;
end;

procedure TfrmCadObjeto.pVerificaUltimoPrefixo;
var
  id: integer;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT PREFIXO, IDHISTORICO '+
                           ' FROM CRMHISTPREFIXO '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                           ' AND IDCRMOBJETO ='+ dmObjeto.cdsObjetoIDCRMOBJETO.AsString +
                           ' ORDER BY IDHISTORICO DESC ';
    sqlAux1.Open;
    sqlAux1.First;
    if sqlAux1.FieldByName('PREFIXO').AsString <> dmObjeto.cdsObjetoPREFIXO.AsString then
    begin
      id := sqlAux1.FieldByName('IDHISTORICO').AsInteger;
      sqlAux1.Close;
      sqlAux1.CommandText := ' INSERT INTO CRMHISTPREFIXO (CODCOLIGADA, IDCRMOBJETO, '+
                             ' IDHISTORICO, PREFIXO, USUARIO, DATACADASTRO ) VALUES ('+
                             IntToStr(fGetColigada) +', '+
                             dmObjeto.cdsObjetoIDCRMOBJETO.AsString +', '+
                             IntToStr(id + 1) +', '+
                             QuotedStr(dmObjeto.cdsObjetoPREFIXO.AsString) +', '+
                             QuotedStr(fGetNomeUsuario) +', '+
                             'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS'') ) ';
      sqlAux1.ExecSQL(true);
    end;
  end;
end;

procedure TfrmCadObjeto.TabSheet4Show(Sender: TObject);
begin
  inherited;
  dmObjeto.CarregaEstruturaHierarquia(dmObjeto.cdsObjetoIDCRMOBJETO.AsInteger);
end;

procedure TfrmCadObjeto.tsAnexoShow(Sender: TObject);
begin
  with dmObjeto do
  begin
    cdsAnexos.Close;
    sqlAnexos.Params[0].AsInteger := cdsObjetoCODCOLIGADA.AsInteger;
    sqlAnexos.Params[1].AsInteger := cdsObjetoIDCRMOBJETO.AsInteger;
    cdsAnexos.Open;
  end;
end;

procedure TfrmCadObjeto.tsPrefixosShow(Sender: TObject);
begin
  with dmObjeto do
  begin
    qryHistPrefixo.Close;
    qryHistPrefixo.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    qryHistPrefixo.ParamByName('IDCRMOBJETO').AsInteger := cdsObjetoIDCRMOBJETO.AsInteger;
    qryHistPrefixo.Open;
  end;
end;

procedure TfrmCadObjeto.tvHierarquiaAdvancedCustomDrawItem(
  Sender: TCustomTreeView; Node: TTreeNode; State: TCustomDrawState;
  Stage: TCustomDrawStage; var PaintImages, DefaultDraw: Boolean);
begin
  if Node = dmObjeto.NoSelecao then
    Node.TreeView.Canvas.Font.Color := clBlue
  else
    Node.TreeView.Canvas.Font.Color := clBlack;
end;

end.
