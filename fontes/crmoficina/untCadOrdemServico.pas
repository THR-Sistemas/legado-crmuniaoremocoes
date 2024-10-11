unit untCadOrdemServico;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, JvExComCtrls,
  JvDBTreeView, Data.SqlExpr, ShellAPI,
  Grids, DBGrids, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinscxPCPainter, Vcl.Mask, JvDateTimePicker,
  JvDBDateTimePicker, cxImageComboBox, Vcl.ImgList, dxSkinBlack, dxSkinBlue,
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
  cxNavigator;

type
  TfrmCadOrdemServico = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    Label6: TLabel;
    dbID: TDBEdit;
    TabSheet3: TTabSheet;
    btInserir: TJvXPButton;
    btEditar: TJvXPButton;
    btExcluir: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    TabSheet2: TTabSheet;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label38: TLabel;
    DBEdit21: TDBEdit;
    DBEdit22: TDBEdit;
    DBEdit23: TDBEdit;
    DBEdit24: TDBEdit;
    dbmObs: TDBMemo;
    Label4: TLabel;
    dbNumeroOS: TDBEdit;
    dbrTipo: TDBRadioGroup;
    Label17: TLabel;
    dtDataAbertura: TJvDBDateTimePicker;
    Label3: TLabel;
    Label5: TLabel;
    dtDataProgramacao: TJvDBDateTimePicker;
    Label32: TLabel;
    dbedt_CODCFO: TDBEdit;
    dbedt_NOME: TDBEdit;
    Label7: TLabel;
    dbedt_IDCRMMAODEOBRA: TDBEdit;
    dbedtMAODEOBRA_NOME: TDBEdit;
    Label8: TLabel;
    dbedt_IDCRMOBJETO: TDBEdit;
    dbedtObjetoOBJETO_DESCRICAO: TDBEdit;
    Label10: TLabel;
    dbedt_CODCCUSTO: TDBEdit;
    dbedtCENTRO_NOME: TDBEdit;
    Label12: TLabel;
    lcbFilial: TDBLookupComboBox;
    TabSheet4: TTabSheet;
    Label15: TLabel;
    dbStatus: TDBEdit;
    Label16: TLabel;
    DBMemoAssunto: TDBMemo;
    dtDataEncerramento: TJvDBDateTimePicker;
    TabSheet5: TTabSheet;
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    ImageList1: TImageList;
    cxGridDBTableView3POSICAOATUAL: TcxGridDBColumn;
    cxGridDBTableView3POSICAOLIMITE: TcxGridDBColumn;
    cxGridDBTableView3POSICAOTOLERANCIA: TcxGridDBColumn;
    cxGridDBTableView3DESCRICAOPLANO: TcxGridDBColumn;
    cxGridDBTableView3CODUND: TcxGridDBColumn;
    btEditarIndicador: TJvXPButton;
    cxGridDBTableView3IDCRMPLANOMANUTENCAO: TcxGridDBColumn;
    btn_IDCRMOBJETO: TJvXPButton;
    dbedt_NUMEROFROTA: TDBEdit;
    Panel3: TPanel;
    Label18: TLabel;
    btInserirApontamento1: TJvXPButton;
    btEditarApontamento: TJvXPButton;
    btExcluirApontamento: TJvXPButton;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2NOMEMAODEOBRA: TcxGridDBColumn;
    cxGridDBTableView2QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView2DATA: TcxGridDBColumn;
    cxGridDBTableView2Column1: TcxGridDBColumn;
    cxGridDBTableView2Column2: TcxGridDBColumn;
    cxGridDBTableView2Column3: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    Panel4: TPanel;
    Splitter1: TSplitter;
    btInserirProduto: TJvXPButton;
    btEditarProduto: TJvXPButton;
    btExcluirProduto: TJvXPButton;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1Column6: TcxGridDBColumn;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    btProcessar: TJvXPButton;
    btCancelar: TJvXPButton;
    cxGridDBTableView1Column7: TcxGridDBColumn;
    Label9: TLabel;
    lcbClasse: TDBLookupComboBox;
    cxGridDBTableView1Column8: TcxGridDBColumn;
    tsAnexo: TTabSheet;
    cxGrid5: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    Panel5: TPanel;
    btnAddAnexo: TJvXPButton;
    btnExcluirAnexo: TJvXPButton;
    btnAbrirAnexo: TJvXPButton;
    OpenDialog1: TOpenDialog;
    cxGridDBTableView4CODCOLIGADA: TcxGridDBColumn;
    cxGridDBTableView4IDCRMORDEMSERVICO: TcxGridDBColumn;
    cxGridDBTableView4IDCRMANEXO: TcxGridDBColumn;
    cxGridDBTableView4CAMINHO: TcxGridDBColumn;
    cxGridDBTableView4USUARIOANEXO: TcxGridDBColumn;
    cxGridDBTableView4DATAANEXO: TcxGridDBColumn;
    Bevel1: TBevel;
    pFinanceiro: TPanel;
    btGerarFinanceiro: TJvXPButton;
    btEstornarPagamentos: TJvXPButton;
    Label11: TLabel;
    btVisualizarFinanceiro: TJvXPButton;
    Bevel3: TBevel;
    Label14: TLabel;
    dbedt_PLACA: TDBEdit;
    JvDBDateTimePicker1: TJvDBDateTimePicker;
    Label13: TLabel;
    dbedt_CODTB1FLX: TDBEdit;
    dbedtCODTB1FLX_DESCRICAO: TDBEdit;
    Label19: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure btInserirClick(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
    procedure dbedt_CODCFOExit(Sender: TObject);
    procedure dbedt_IDCRMMAODEOBRAExit(Sender: TObject);
    procedure dbedt_IDCRMOBJETOExit(Sender: TObject);
    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure PageControl2Change(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btInserirProdutoClick(Sender: TObject);
    procedure btEditarProdutoClick(Sender: TObject);
    procedure btExcluirProdutoClick(Sender: TObject);
    procedure dbrTipoChange(Sender: TObject);
    procedure cxGridDBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btProcessarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btInserirApontamento1Click(Sender: TObject);
    procedure btEditarApontamentoClick(Sender: TObject);
    procedure btExcluirApontamentoClick(Sender: TObject);
    procedure cxGridDBTableView2CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btEditarIndicadorClick(Sender: TObject);
    procedure cxGridDBTableView3CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btn_IDCRMOBJETOClick(Sender: TObject);
    procedure btGerarFinanceiroClick(Sender: TObject);
    procedure tsAnexoShow(Sender: TObject);
    procedure btnAddAnexoClick(Sender: TObject);
    procedure btnExcluirAnexoClick(Sender: TObject);
    procedure btEstornarPagamentosClick(Sender: TObject);
    procedure btVisualizarFinanceiroClick(Sender: TObject);
    procedure cxGridDBTableView1CanSelectRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure btnAbrirAnexoClick(Sender: TObject);
    procedure dbedt_CODCCUSTOExit(Sender: TObject);
    procedure dbedt_CODTB1FLXExit(Sender: TObject);
    procedure cxGridDBTableView4CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
    function verificaFinanceiro:boolean;
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    // --
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    // --
    Function fValidaCampos: boolean; override;
    Function pGravar: boolean; override;
    procedure pCancelar; override;
    function verificaAnexoObrigatorio : boolean;
  end;

var
  frmCadOrdemServico: TfrmCadOrdemServico;

implementation

{$R *.dfm}

uses untPrincipal, udmOrdemServico, udmPrincipal, untFuncoes,
  untCadOrdemServicoProblema, untCadOrdemServicoProduto, untVisaoOrdemServico,
  untVisaoProdutoLocInfo, udmProdutoLocInfo, DateUtils,
  untCadOrdemServicoApontamento, untCadOrdemServicoIndicador, untPesquisaObjeto,
  untConsultaLancamentos, uEmail;

{ TfrmCadOrdemServico }

procedure TfrmCadOrdemServico.btCancelarClick(Sender: TObject);
var Registro : TBookmark;
begin
  if dmOrdemServico.cdsOSProdutoSTATUS.AsString <> 'P' then
  begin
    Application.MessageBox('Este item não pode ser cancelado!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if Application.MessageBox(PChar('Confirma o cancelamento deste item?'), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    Registro := dmOrdemServico.cdsOSProduto.GetBookmark;

    PExec(' UPDATE CRMORDEMSERVICOPRODUTO SET STATUS = ''C'' WHERE CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOSProdutoCODCOLIGADA.AsInteger) +
          '    AND IDCRMORDEMSERVICOPRODUTO = ' + IntToStr(dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger));

    dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);

    dmOrdemServico.cdsOSProduto.GotoBookmark(Registro);

    if not dmOrdemServico.ExisteItemNaoProcessado(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger) then
    begin
      if Application.MessageBox('Todos os itens dessa ordem estão' + #13 +
                                'processados, deseja finalizar a mesma?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = ID_YES then
        frmVisaoOrdemServico.btFinalizarClick(Nil);
    end;
  end;
end;

procedure TfrmCadOrdemServico.btEditarApontamentoClick(Sender: TObject);
begin
  inherited;

  if (dmOrdemServico.cdsApontamento.IsEmpty) then
    Exit;

  dmOrdemServico.cdsApontamento.Edit;

  if frmCadOrdemServicoApontamento <> nil then
    frmCadOrdemServicoApontamento.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadOrdemServicoApontamento, frmCadOrdemServicoApontamento);
    frmCadOrdemServicoApontamento.ShowModal;
  end;

  if dmOrdemServico.cdsApontamento.State <> dsBrowse then
    dmOrdemServico.cdsApontamento.Cancel;
end;

procedure TfrmCadOrdemServico.btEditarClick(Sender: TObject);
begin
  inherited;

  if (dmOrdemServico.cdsOSProblema.IsEmpty) then
    Exit;

  if frmCadOrdemServicoProblema <> nil then
    frmCadOrdemServicoProblema.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadOrdemServicoProblema, frmCadOrdemServicoProblema);
    frmCadOrdemServicoProblema.ShowModal;
  end;

  if dmOrdemServico.cdsOSProblema.State <> dsBrowse then
    dmOrdemServico.cdsOSProblema.Cancel;
end;

procedure TfrmCadOrdemServico.btEditarProdutoClick(Sender: TObject);
begin
  inherited;

  if (dmOrdemServico.cdsOSProduto.IsEmpty) then
    Exit;

  if (dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'F') then
  begin
    Application.MessageBox('Não pode editar o item. Esta ordem está finalizada.','CRMi', MB_ICONWARNING);
    exit;
  end
  else if (dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'C') then
  begin
    Application.MessageBox('Não pode editar o item. Esta ordem está cancelada.','CRMi', MB_ICONWARNING);
    exit;
  end;

  with dmOrdemServico do
  begin
    cdsOSProduto.Edit;

    cdsCRMOsPrd.Close;
    sqlCRMOsPrd.Params[0].AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
    sqlCRMOsPrd.Params[1].AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
    sqlCRMOsPrd.Params[2].AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
    cdsCRMOsPrd.Open;

    cdsCRMOsPrd.Edit;
  end;

  if frmCadOrdemServicoProduto <> nil then
    frmCadOrdemServicoProduto.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadOrdemServicoProduto, frmCadOrdemServicoProduto);
    frmCadOrdemServicoProduto.ShowModal;
  end;

  if dmOrdemServico.cdsOSProduto.State <> dsBrowse then
    dmOrdemServico.cdsOSProduto.Cancel;
end;

procedure TfrmCadOrdemServico.btEstornarPagamentosClick(Sender: TObject);
begin
  with dmOrdemServico do
  begin
    if cdsOSProdutoSTATUSFINANCEIRO.AsString = 'S' then
    begin
      if not VerificaLancamentosBaixados(cdsOSProdutoCODCOLIGADA.AsInteger, cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger,
         cdsOSProdutoIDCRMORDEMSERVICO.AsInteger) then
      begin
        EstornarLancamentos(cdsOSProdutoCODCOLIGADA.AsInteger, cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger,
        cdsOSProdutoIDCRMORDEMSERVICO.AsInteger);
        Application.MessageBox('Pagamento Financeiro Estornado com Sucesso!','CRMi', MB_ICONWARNING);
      end
      else
        Application.MessageBox('Item selecionado possui lançamentos financeiros baixados!','CRMi', MB_ICONWARNING);
    end;

    cdsOSProduto.Close;
    cdsOSProduto.Open;
  end;
end;

procedure TfrmCadOrdemServico.btExcluirApontamentoClick(Sender: TObject);
var
  txt :string;
begin
  inherited;

  if (dmOrdemServico.cdsApontamento.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmOrdemServico.cdsApontamento do
  begin
    try
      txt := ' DELETE FROM CRMORDEMSERVICOAPONTAMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMORDEMSERVICOAPONTAMENTO = ' + dmOrdemServico.cdsApontamentoIDCRMORDEMSERVICOAPONTAMENTO.AsString;
      pExec(txt);

      dmOrdemServico.dtsOSProdutoDataChange(Nil, Nil);
    except
    end;
  end;
end;

procedure TfrmCadOrdemServico.btExcluirClick(Sender: TObject);
var
  txt :string;
begin
  inherited;

  if (dmOrdemServico.cdsOSProblema.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmOrdemServico.cdsOSProblema do
  begin
    try
      txt := ' DELETE FROM CRMORDEMSERVICOPROBLEMA ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMORDEMSERVICOPROBLEMA = ' + dmOrdemServico.cdsOSProblemaIDCRMORDEMSERVICOPROBLEMA.AsString;
      pExec(txt);

      dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);
    except
    end;
  end;
end;

procedure TfrmCadOrdemServico.btExcluirProdutoClick(Sender: TObject);
var
  txt :string;
begin
  inherited;

  if (dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'F') then
  begin
    Application.MessageBox('Não pode excluir o item. Esta ordem está finalizada.','CRMi', MB_ICONWARNING);
    exit;
  end
  else if (dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'C') then
  begin
    Application.MessageBox('Não pode excluir o item. Esta ordem está cancelada.','CRMi', MB_ICONWARNING);
    exit;
  end;

  if (dmOrdemServico.cdsOSProduto.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmOrdemServico.cdsOSProduto do
  begin
    try
      txt := ' DELETE FROM CRMORDEMSERVICOAPONTAMENTO' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMORDEMSERVICO = ' + dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICO.AsString +
             '    AND IDCRMORDEMSERVICOPRODUTO = ' + dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsString;
      pExec(txt);

      txt := ' DELETE FROM CRMORDEMSERVICOPRODUTO' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMORDEMSERVICOPRODUTO = ' + dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsString;
      pExec(txt);

      if FieldByName('IDCRMPLANOMANUTENCAO').AsInteger <> 0 then
      begin
        if (Application.MessageBox('Este item pertence a um plano. Ao excluí-lo todos' + #13 +
                                   'os itens associados do mesmo plano serão excluídos.' +#13+
                                   'Deseja excluir? ', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes) then
          dmOrdemServico.excluiItens_PlanoManutencao(FieldByName('CodColigada').ASInteger,
                                                     FieldByName('IDCRMORDEMSERVICO').asInteger,
                                                     FieldByName('IDCRMPLANOMANUTENCAO').AsInteger);
      end
      else
        dmOrdemServico.excluiItens_PlanoManutencao(FieldByName('CodColigada').ASInteger,
                                                   FieldByName('IDCRMORDEMSERVICO').asInteger,
                                                   FieldByName('IDCRMPLANOMANUTENCAO').AsInteger);

      dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);
    except
    end;
  end;
end;

procedure TfrmCadOrdemServico.btGerarFinanceiroClick(Sender: TObject);

  // verificando se os dados financeiros estão preenchidos.
  function dadosFinanceiros : boolean;
  begin
    with dmOrdemServico do
    begin
      result := true;

      cdsCRMOsPrd.Close;
      sqlCRMOsPrd.Params[0].AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
      sqlCRMOsPrd.Params[1].AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
      sqlCRMOsPrd.Params[2].AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
      cdsCRMOsPrd.Open;

      //plano financeiro
      if cdsCRMOsPrdCODTB1FLX.AsString = '' then
        result := false;

      // conta caixa
      if cdsCRMOsPrdCODCXA.AsString = '' then
        result := false;

      //fornecedor
      if cdsCRMOsPrdCODCFO.AsString = '' then
        result := false;
    end;
  end;

var
  sIdLan, erro : String;
begin
  with dmOrdemServico do
  begin
    if cdsOSProdutoGERAFINANCEIRO.AsInteger = 1 then
    begin

      if (cdsOSProdutoSTATUSFINANCEIRO.AsString = 'F') then
      begin
        // verificamos se o item possui parcelas lançadas.
        cdsOSParcelasFinan.Close;
        sqlOSParcelasFinan.ParamByName('CODCOLIGADA').AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
        sqlOSParcelasFinan.ParamByName('IDCRMORDEMSERVICOPRODUTO').AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
        sqlOSParcelasFinan.ParamByName('IDCRMORDEMSERVICO').AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
        cdsOSParcelasFinan.Open;
        if not (cdsOSParcelasFinan.IsEmpty) then
        begin
          // verificamos os dados financeiros do item que devem estar preenchidos.
          if dadosFinanceiros then
          begin
            if cdsOSParcelasFinanSOMA.Value = cdsOSProdutoVALOR.AsFloat then
            begin
              //buscamos o codtdo do produto.
              with dmPrincipal do
              begin
                sqlAux1.Close;
                sqlAux1.CommandText := ' SELECT CODTDO FROM CRMPRODUTO '+
                                       ' WHERE CODCOLPRD = '+ dmOrdemServico.cdsOSProdutoCODCOLIGADA.AsString +
                                       ' AND IDPRD ='+ dmOrdemServico.cdsOSProdutoIDPRD.AsString ;
                sqlAux1.Open;
                if not sqlAux1.IsEmpty then
                begin
                  sIdLan := InserirParcelas(sqlAux1.FieldByName('CODTDO').AsString);
                  if sIdLan <> '' then
                    Application.MessageBox(PChar('Pagamento Financeiro gerado com Sucesso!'), 'CRMi', MB_ICONINFORMATION);
                end
                else
                  Application.MessageBox(PChar('Não foi encontrado Tipo Financeiro no Produto. Revise o Cadastro do mesmo!'), 'CRMi', MB_ICONINFORMATION);
              end;
            end
            else
              Application.MessageBox(PChar('Valor da O.S está diferente dos valores das parcelas geradas!'), 'CRMi', MB_ICONINFORMATION);
          end
          else
            Application.MessageBox(PChar('Os Dados Financeiros do Item selecionado não estão preenchidos! '), 'CRMi', MB_ICONINFORMATION);
        end
        else
          Application.MessageBox(PChar('Não existem parcelas de pagamento para este item selecionado.'), 'CRMi', MB_ICONWARNING);
      end;

      cdsOSProduto.Close;
      sqlOsProduto.params[0].AsInteger := cdsOrdemServicoCODCOLIGADA.AsInteger;
      sqlOsProduto.params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
      cdsOSProduto.Open;
    end
    else
      Application.MessageBox(PChar('Item selecionado não está parametrizado para a geração de parcelas no financeiro!'), 'CRMi', MB_ICONINFORMATION);
  end;
end;

procedure TfrmCadOrdemServico.btInserirApontamento1Click(Sender: TObject);
begin
  inherited;

  if dmOrdemServico.cdsOrdemServico.State <> dsBrowse then
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Exit;

  dmOrdemServico.cdsApontamento.Insert;

  if frmCadOrdemServicoApontamento <> nil then
    frmCadOrdemServicoApontamento.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadOrdemServicoApontamento, frmCadOrdemServicoApontamento);
    frmCadOrdemServicoApontamento.ShowModal;
  end;
end;

procedure TfrmCadOrdemServico.btInserirClick(Sender: TObject);
begin
  inherited;

  if dmOrdemServico.cdsOrdemServico.State <> dsBrowse then
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Exit;

  dmOrdemServico.cdsOSProblema.Insert;

  if frmCadOrdemServicoProblema <> nil then
    frmCadOrdemServicoProblema.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadOrdemServicoProblema, frmCadOrdemServicoProblema);
    frmCadOrdemServicoProblema.ShowModal;
  end;
end;

procedure TfrmCadOrdemServico.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  PageControl2.ActivePageIndex := 0;
  dtDataAbertura.SetFocus;
end;

procedure TfrmCadOrdemServico.btnConfirmarClick(Sender: TObject);
begin
  if (dmOrdemServico.cdsOrdemServicoCLASSE.AsString = 'P') and
     (not dmOrdemServico.cdsOSProblema.IsEmpty) then
  begin
    PExec(' DELETE FROM CRMORDEMSERVICOPROBLEMA WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          '    AND IDCRMORDEMSERVICO = ' + dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsString);

    dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);
  end;

  inherited;
end;

procedure TfrmCadOrdemServico.btnEditarClick(Sender: TObject);
begin
  inherited;

  PageControl2.ActivePageIndex := 0;
  dtDataAbertura.SetFocus;
end;

procedure TfrmCadOrdemServico.btn_IDCRMOBJETOClick(Sender: TObject);
begin
  inherited;

  with dmOrdemServico do
  begin
    if (cdsOrdemServicoSTATUS.AsString = 'P') or (cdsOrdemServicoSTATUS.AsString = 'I') then
    begin
      if not (cdsOrdemServico.State in [dsInsert,dsEdit]) then cdsOrdemServico.Edit;
      AbreTelaPesquisaObjeto(cdsOrdemServico, ['IDCRMOBJETO','DESCRICAOOBJETO','CODCCUSTO', 'NUMEROFROTA'],['A.IDCRMOBJETO','A.DESCRICAO','A.CODCCUSTO', 'A.NUMEROFROTA']);
      dmOrdemServico.buscaNomeCentroCusto(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger,dmOrdemServico.cdsOrdemServicoCODCCUSTO.AsString);
    end;
  end;
end;

procedure TfrmCadOrdemServico.btProcessarClick(Sender: TObject);
var Registro : TBookmark;
    CODTMVBAIXAESTOQUEOFICINA, CODTMVSOLICITACAOCOMPRAOFICINA, CODTDOBAIXA, CODTDOSOLICITACAO : String;
    chv:integer;
begin
  CODTMVBAIXAESTOQUEOFICINA := SQLExecuteRetornoString('SELECT CODTMVBAIXAESTOQUEOFICINA FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fGetColigada), 'CODTMVBAIXAESTOQUEOFICINA');
  CODTDOBAIXA := SQLExecuteRetornoString('SELECT CODTDO FROM TTMVEXT WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND CODTMV = ' + QuotedStr(CODTMVBAIXAESTOQUEOFICINA), 'CODTDO');
  CODTMVSOLICITACAOCOMPRAOFICINA := SQLExecuteRetornoString('SELECT CODTMVSOLICITACAOCOMPRAOFICINA FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fGetColigada), 'CODTMVSOLICITACAOCOMPRAOFICINA');
  CODTDOSOLICITACAO := SQLExecuteRetornoString('SELECT CODTDO FROM TTMVEXT WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND CODTMV = ' + QuotedStr(CODTMVSOLICITACAOCOMPRAOFICINA), 'CODTDO');

  if dmOrdemServico.cdsOrdemServicoSTATUS.AsString <> 'I' then
  begin
    Application.MessageBox('Este item não pode ser processado, pois a ordem não está iniciada!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if (dmOrdemServico.cdsOSProdutoTIPOPRD.AsString = 'S') and (dmOrdemServico.cdsOSProdutoSTATUS.AsString <> 'F') then
  begin
    if (dmOrdemServico.cdsApontamento.IsEmpty) then
    begin
      Application.MessageBox('Este item é um serviço. Você precisa apontá-lo.', 'CRMi', MB_ICONWARNING);
      exit;
    end
    else
    begin
      PExec(' UPDATE CRMORDEMSERVICOPRODUTO SET STATUS = ''F'' WHERE CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOSProdutoCODCOLIGADA.AsInteger) +
                                         ' AND IDCRMORDEMSERVICOPRODUTO = ' + IntToStr(dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger));
    end;
  end
  else if dmOrdemServico.cdsOSProdutoSTATUS.AsString <> 'P' then
  begin
    Application.MessageBox('Este item já está processado ou cancelado!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if (CODTMVBAIXAESTOQUEOFICINA = '') {or (CODTDOBAIXA = '')} then
  begin
    Application.MessageBox('Favor parametrizar os tipos de documentos para os' + #13 +
                           'tipos de movimento de solicitação e/ou baixa de estoque!.', 'CRMi', MB_ICONWARNING);
    exit;
  end
  else if (CODTMVSOLICITACAOCOMPRAOFICINA = '') {or (CODTDOSOLICITACAO = '')} then
  begin
    Application.MessageBox('Favor parametrizar os tipos de movimento' + #13 +
                           'para solicitação e/ou baixa de estoque!.', 'CRMi', MB_ICONWARNING);
    exit;
  end
  else if dmOrdemServico.SaldoItem(dmOrdemServico.cdsOSProdutoIDPRD.AsInteger, dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger, dmOrdemServico.cdsOSProdutoCODLOC.AsString) < dmOrdemServico.cdsOSProdutoQUANTIDADE.AsFloat then
  begin
    if Application.MessageBox(PChar('Este item não possui saldo para baixa!' + #13 +
                                    'Deseja gerar a solicitação de compra?'), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
      Exit
    else
    begin
      Registro := dmOrdemServico.cdsOSProduto.GetBookmark;

      dmOrdemServico.BaixaEstoque(dmOrdemServico.cdsOSProdutoIDPRD.AsInteger, dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger, dmOrdemServico.cdsOSProdutoCODLOC.AsString, dmOrdemServico.cdsOSProdutoQUANTIDADE.AsFloat);

      PExec(' UPDATE CRMORDEMSERVICOPRODUTO SET STATUS = ''S'' ' +
            '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
            '    AND IDCRMORDEMSERVICOPRODUTO = ' + IntToStr(dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger));

      dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);

      dmOrdemServico.cdsOSProduto.GotoBookmark(Registro);

      dmOrdemServico.GeraMovimento(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger, SQLExecuteRetornoString('SELECT CODTMVSOLICITACAOCOMPRAOFICINA FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fGetColigada), 'CODTMVSOLICITACAOCOMPRAOFICINA'), 'S');

      Application.MessageBox('Processo concluído!', 'CRMi', MB_ICONINFORMATION);
    end;
  end
  else if Application.MessageBox(PChar('Confirma o processamento deste item?'), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    Registro := dmOrdemServico.cdsOSProduto.GetBookmark;

    dmOrdemServico.BaixaEstoque(dmOrdemServico.cdsOSProdutoIDPRD.AsInteger, dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger, dmOrdemServico.cdsOSProdutoCODLOC.AsString, dmOrdemServico.cdsOSProdutoQUANTIDADE.AsFloat);

    PExec(' UPDATE CRMORDEMSERVICOPRODUTO SET STATUS = ''B'' ' +
          '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          '    AND IDCRMORDEMSERVICOPRODUTO = ' + IntToStr(dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger));

    dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);

    dmOrdemServico.cdsOSProduto.GotoBookmark(Registro);

    dmOrdemServico.GeraMovimento(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger, SQLExecuteRetornoString('SELECT CODTMVBAIXAESTOQUEOFICINA FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fGetColigada), 'CODTMVBAIXAESTOQUEOFICINA'), 'B');

    Application.MessageBox('Processo concluído!', 'CRMi', MB_ICONINFORMATION);

    if not dmOrdemServico.ExisteItemNaoProcessado(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger) then
    begin
      if Application.MessageBox('Todos os itens dessa ordem estão' + #13 +
                                'processados, deseja finalizar a mesma?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = ID_YES then
        frmVisaoOrdemServico.btFinalizarClick(Nil);
    end;
  end;

  if mostraInfoEstoqueOS(fGetColigada, dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger, dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICO.AsInteger) then
  begin
    if not Assigned(TForm(frmVisaoProdutoLocInfo)) then
      Application.CreateForm(TfrmVisaoProdutoLocInfo, frmVisaoProdutoLocInfo);
    dmProdutoLocInfo.cdsPrdLocInfo.Close;
    dmProdutoLocInfo.substituiSQL_OS(fGetColigada, dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger, dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICO.AsInteger);
    dmProdutoLocInfo.cdsPrdLocInfo.Open;
    frmVisaoProdutoLocInfo.Show;
  end;

  chv := dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
  if chv > 0 then
  begin
    dmOrdemServico.cdsOSProduto.Close;
    dmOrdemServico.sqlOSProduto.Params[0].AsInteger := dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger;
    dmOrdemServico.sqlOSProduto.Params[1].AsInteger := dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
    dmOrdemServico.cdsOSProduto.Open;
    dmOrdemServico.cdsOSProduto.Locate('IDCRMORDEMSERVICOPRODUTO', chv, []);
  end;

end;

procedure TfrmCadOrdemServico.btVisualizarFinanceiroClick(Sender: TObject);
begin
  with dmOrdemServico do
  begin
    qryLancamentosOS.Close;
    qryLancamentosOS.Params[0].AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
    qryLancamentosOS.Params[1].AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
    qryLancamentosOS.Params[2].AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
    qryLancamentosOS.Open;

    qryFolhaOS.Close;
    qryFolhaOS.Params[0].AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
    qryFolhaOS.Params[1].AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
    qryFolhaOS.Params[2].AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
    qryFolhaOS.Open;
  end;

  Application.CreateForm(TfrmConsultaLancamentos, frmConsultaLancamentos);
  frmConsultaLancamentos.Show;
end;

procedure TfrmCadOrdemServico.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  btEditarClick(Nil);
end;

procedure TfrmCadOrdemServico.cxGridDBTableView1CanSelectRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  pFinanceiro.Enabled := dmOrdemServico.cdsOSProdutoGERAFINANCEIRO.AsInteger = 1;
end;

procedure TfrmCadOrdemServico.cxGridDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  btEditarProdutoClick(Nil);
end;

procedure TfrmCadOrdemServico.cxGridDBTableView2CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  btEditarApontamentoClick(Nil);
end;

procedure TfrmCadOrdemServico.cxGridDBTableView3CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  btEditarIndicadorClick(nil);
end;

procedure TfrmCadOrdemServico.cxGridDBTableView4CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  btnAbrirAnexoClick(self);
end;

procedure TfrmCadOrdemServico.dbedt_CODCCUSTOExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsOrdemServico, 'GCCUSTO','CODCCUSTO',['CODCCUSTO','NOMECENTROCUSTO'],['CODCCUSTO','NOME'],['Código','Nome'], '', Sender, false, True);

  dbedt_CODCCUSTO.Modified := false;
  dbedtCENTRO_NOME.Modified := false;
end;

procedure TfrmCadOrdemServico.dbedt_CODCFOExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsOrdemServico, 'FCFO','CODCFO',['CODCFO','NOMECLIENTE'],['CODCFO','NOME'],['Código','Nome'], '', Sender, false, True);

  dbedt_CODCFO.Modified := false;
  dbedt_NOME.Modified := false;
end;

procedure TfrmCadOrdemServico.dbedt_CODTB1FLXExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsOrdemServico, 'FTB1','CODTB1FLX',['CODTB1FLX','PLANOFINANCEIRO'],
   ['CODTB1FLX','DESCRICAO'],['Código','Nome'], '', Sender, false, True);

  dbedt_CODTB1FLX.Modified := false;
  dbedtCODTB1FLX_DESCRICAO.Modified := false;
end;

procedure TfrmCadOrdemServico.dbedt_IDCRMMAODEOBRAExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsOrdemServico, 'CRMMAODEOBRA','IDCRMMAODEOBRA',['IDCRMMAODEOBRA','NOMEMAODEOBRA'],
   ['IDCRMMAODEOBRA','NOME'],['Código','Nome'], '', Sender, false, True);

  dbedt_IDCRMMAODEOBRA.Modified := false;
  dbedtMAODEOBRA_NOME.Modified := false;
end;

procedure TfrmCadOrdemServico.dbedt_IDCRMOBJETOExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmOrdemServico.cdsOrdemServico, 'CRMOBJETO','IDCRMOBJETO',['IDCRMOBJETO','DESCRICAOOBJETO', 'CODCCUSTO', 'NUMEROFROTA', 'PLACA', 'CODFILIAL'],['IDCRMOBJETO','DESCRICAO','CODCCUSTO', 'NUMEROFROTA', 'PLACA', 'CODFILIAL'],['Código','Descrição', 'C.Custo','Número Frota', 'Placa', 'Filial'],
    '  ', Sender, false, True);
    dmOrdemServico.buscaNomeCentroCusto(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger,dmOrdemServico.cdsOrdemServicoCODCCUSTO.AsString);
  end;

  dbedt_IDCRMOBJETO.Modified := false;
  dbedt_NUMEROFROTA.Modified := false;
  dbedtObjetoOBJETO_DESCRICAO.Modified := false;
end;

procedure TfrmCadOrdemServico.dbrTipoChange(Sender: TObject);
begin
  inherited;

  dmOrdemServico.cdsOrdemServicoTIPOChange(Nil);
end;

procedure TfrmCadOrdemServico.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
//  if dmOrdemServico.ExisteIndicadorNaoAlterado then
//    Application.MessageBox('Atenção, existe(m) indicador(es) não atualizados!', 'CRMi', MB_ICONWARNING);

  inherited;
  frmCadOrdemServico := nil;
end;

procedure TfrmCadOrdemServico.FormCreate(Sender: TObject);
begin
  PageControl2.ActivePageIndex := 0;

  inherited;

  cdsPad := dmOrdemServico.cdsOrdemServico;
  dtDataAbertura.DropDownDate := DateOf(Now);
  dtDataProgramacao.DropDownDate := DateOf(Now);
  dtDataEncerramento.DropDownDate := DateOf(Now);

end;

procedure TfrmCadOrdemServico.FormKeyDown(Sender: TObject; var Key: Word;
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
  else if Key = VK_F8 then
  begin
    PageControl2.ActivePageIndex := 4;
    PageControl2Change(Nil);
  end
  else if Key = VK_F9 then
  begin
    PageControl2.ActivePageIndex := 5;
    PageControl2Change(Nil);
  end;
end;

procedure TfrmCadOrdemServico.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

  PageControl2.ActivePageIndex := 0;
  dtDataAbertura.SetFocus;

  dmOrdemServico.cdsOrdemServicoTIPOChange(Nil);
  dmOrdemServico.dtsOSProdutoDataChange(Nil, Nil);
end;

function TfrmCadOrdemServico.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

//  if Trim(dbNumeroOS.Text) = '' then
//    Erro := Erro + 'Nº Ordem' + #13;

  if Trim(lcbClasse.Text) = '' then
    Erro := Erro + 'Classe' + #13;

  if Trim(dbedt_IDCRMOBJETO.Text) = '' then
    Erro := Erro + 'Objeto' + #13
  else if (Trim(dbedt_CODCCUSTO.Text) = '') then
    Erro := Erro + 'Centro de Custo. Preencha o Centro de Custo no cadastro de Objetos' + #13;

  if Trim(lcbFilial.Text) = '' then
    Erro := Erro + 'Filial' + #13;

  if verificaAnexoObrigatorio then
  begin
    if dmOrdemServico.cdsAnexos.IsEmpty then
        Erro := Erro + 'Ordem de Serviço está sem documentos anexados.' + #13;
  end;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadOrdemServico.btnExcluirAnexoClick(Sender: TObject);
begin
  if (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes) then
  begin
    deletefile(dmOrdemServico.cdsAnexosCAMINHO.AsString);
    dmOrdemServico.cdsAnexos.Delete;
    if dmOrdemServico.cdsAnexos.ApplyUpdates(0) = 0 then
      Application.MessageBox('Anexo Excluído com sucesso.','CRMi', MB_OK);
  end;
end;

procedure TfrmCadOrdemServico.btnAddAnexoClick(Sender: TObject);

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
    sqlAux1.CommandText := ' SELECT CAMINHOANEXOS '+
                           ' FROM CRMPARAMETROS   '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada);
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      Destino := sqlAux1.FieldByName('CAMINHOANEXOS').AsString;
      with dmOrdemServico do
      begin
        cdsAnexos.Append;
        if OpenDialog1.Execute then
        begin
          Origem := OpenDialog1.FileName;
          Pasta := Destino +'\'+ cdsOrdemServicoIDCRMORDEMSERVICO.AsString;
          Destino := Destino +'\'+ cdsOrdemServicoIDCRMORDEMSERVICO.AsString
                     +'\'+ ExtractFileName(OpenDialog1.FileName);

          if not DirectoryExists(pasta) then
            ForceDirectories(pasta);

          CopyFile(PChar(Origem), PChar(Destino), False );
          //copiarArquivos(Origem, Destino, Pasta);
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

procedure TfrmCadOrdemServico.btnAbrirAnexoClick(Sender: TObject);
var
  caminho : String;
begin
  caminho := dmOrdemServico.cdsAnexosCAMINHO.AsString;
  ShellExecute(Application.HANDLE, 'open', PChar(ExtractFilePath(caminho)),nil,nil,SW_SHOWNORMAL);
end;

procedure TfrmCadOrdemServico.btEditarIndicadorClick(Sender: TObject);
begin
  inherited;
  if (dmOrdemServico.cdsOSIndicador.IsEmpty) then
    Exit;

  if (dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'F') then
  begin
    Application.MessageBox('Não pode editar a posição atual. Esta ordem está finalizada.','CRMi', MB_ICONWARNING);
    exit;
  end
  else if (dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'C') then
  begin
    Application.MessageBox('Não pode editar a posição atual. Esta ordem está cancelada.','CRMi', MB_ICONWARNING);
    exit;
  end;

  dmOrdemServico.cdsOSIndicador.Edit;

  if frmCadOrdemServicoIndicador <> nil then
    frmCadOrdemServicoIndicador.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadOrdemServicoIndicador, frmCadOrdemServicoIndicador);
    frmCadOrdemServicoIndicador.ShowModal;
  end;

  if dmOrdemServico.cdsOSIndicador.State <> dsBrowse then
    dmOrdemServico.cdsOSIndicador.Cancel;
end;

procedure TfrmCadOrdemServico.btInserirProdutoClick(Sender: TObject);
begin
  inherited;

  if dmOrdemServico.cdsOrdemServico.State <> dsBrowse then
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Exit;

  if (dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'F') then
  begin
    Application.MessageBox('Não pode incluir um item. Esta ordem está finalizada.','CRMi', MB_ICONWARNING);
    exit;
  end
  else if (dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'C') then
  begin
    Application.MessageBox('Não pode incluir um item. Esta ordem está cancelada.','CRMi', MB_ICONWARNING);
    exit;
  end;

  with dmOrdemServico do
  begin
    cdsOrdemServico.Edit;

    cdsOSProduto.Insert;

    cdsCRMOsPrd.Close;
    cdsCRMOsPrd.Open;

    cdsCRMOsPrd.Append;
  end;

  if frmCadOrdemServicoProduto <> nil then
    frmCadOrdemServicoProduto.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadOrdemServicoProduto, frmCadOrdemServicoProduto);
    frmCadOrdemServicoProduto.ShowModal;
  end;
end;

procedure TfrmCadOrdemServico.PageControl2Change(Sender: TObject);
begin
  inherited;

  if PageControl2.ActivePageIndex = 0 then
    dtDataAbertura.SetFocus
  else if PageControl2.ActivePageIndex = 4 then
    dbmObs.SetFocus;
end;

procedure TfrmCadOrdemServico.pCancelar;
begin
  inherited;

  with dmOrdemServico.cdsOrdemServico do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadOrdemServico.pEditar;
begin
  inherited;

  with dmOrdemServico.cdsOrdemServico do
    if (FieldByName('IDCRMORDEMSERVICO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadOrdemServico.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmOrdemServico.cdsOrdemServico do
    if (FieldByName('IDCRMORDEMSERVICO').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMORDEMSERVICOINDICADOR ' +
             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada) +
             '    AND IDCRMORDEMSERVICO = ' + dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsString;
        pExec(txt);

        txt := ' DELETE FROM CRMORDEMSERVICOAPONTAMENTO ' +
               '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada) +
               '    AND IDCRMORDEMSERVICO = ' + dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsString;
        pExec(txt);

        txt := ' DELETE FROM CRMORDEMSERVICOPRODUTO ' +
               '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada) +
               '    AND IDCRMORDEMSERVICO = ' + dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsString;
        pExec(txt);

        txt := ' DELETE FROM CRMORDEMSERVICOPROBLEMA ' +
               '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada) +
               '    AND IDCRMORDEMSERVICO = ' + dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsString;
        pExec(txt);

        txt := ' DELETE FROM CRMORDEMSERVICO ' +
               '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada) +
               '    AND IDCRMORDEMSERVICO = ' + dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsString;
        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadOrdemServico.pGravar: boolean;
begin
  result := false;
  with dmOrdemServico.cdsOrdemServico do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadOrdemServico.pNovo;
begin
  inherited;

  with dmOrdemServico.cdsOrdemServico do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadOrdemServico.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmOrdemServico.cdsOrdemServico do
  begin
    chv := FieldByName('IDCRMORDEMSERVICO').AsInteger;
    Close;
    Open;
    Locate('IDCRMORDEMSERVICO', chv, []);
  end;
end;

procedure TfrmCadOrdemServico.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A10002.Enabled;
  btnEditar.Enabled := frmprincipal.A10003.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actOrdemServico.Enabled;
  btnExcluir.Enabled := frmprincipal.A10004.Enabled;
  btnConfirmar.Enabled := frmprincipal.A10001.Enabled;
  pFinanceiro.Visible := frmprincipal.A10006.Enabled;
//  pFolha.Visible := frmprincipal.A10007.Enabled;
  btnAddAnexo.Enabled := frmPrincipal.A10008.Enabled;
  btnExcluirAnexo.Enabled := frmPrincipal.A10010.Enabled;
  btnAbrirAnexo.Enabled := frmPrincipal.A10011.Enabled;
end;

procedure TfrmCadOrdemServico.tsAnexoShow(Sender: TObject);
begin
  with dmOrdemServico do
  begin
    cdsAnexos.Close;
    sqlAnexos.ParamByName('CODCOLIGADA').AsInteger := cdsOrdemServicoCODCOLIGADA.AsInteger;
    sqlAnexos.ParamByName('IDCRMORDEMSERVICO').AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
    cdsAnexos.Open;
  end;
end;

function TfrmCadOrdemServico.verificaAnexoObrigatorio: boolean;
begin
  with dmOrdemServico do
  begin
    result := false;
    if not cdsOSProduto.IsEmpty then
    begin
      cdsOSProduto.First;
      while not cdsOSProduto.Eof do
      begin
        if cdsOSProdutoOBRIGATORIOANEXO.AsInteger = 1 then
          result := true;

        cdsOSProduto.Next;
      end;
    end;
  end;
end;

function TfrmCadOrdemServico.verificaFinanceiro : boolean;
var
  qAux : TSQLQuery;
begin
  with dmOrdemServico do
  begin
    if cdsOSProdutoSTATUSFINANCEIRO.AsString = 'S' then
    begin
      qAux := TSQLQuery.Create(nil);
      qAux.SQLConnection := dmPrincipal.Conn;
      qAux.SQL.Add(' SELECT XX.* FROM ( '+
                   '  SELECT A.IDLAN, '+
                   '  (SELECT X.STATUSLAN '+
                   '   FROM FLAN X '+
                   '   WHERE X.CODCOLIGADA = A.CODCOLIGADA AND '+
                   '   X.IDLAN = A.IDLAN) STATUSLAN '+
                   '  FROM CRMOSFINANCEIRO A '+
                   '  WHERE A.CODCOLIGADA ='+ IntToStr(fGetColigada) +
                   '  AND A.IDCRMORDEMSERVICOPRODUTO ='+ IntToStr(cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger) +
                   '  AND A.IDCRMORDEMSERVICO ='+ IntToStr(cdsOSProdutoIDCRMORDEMSERVICO.AsInteger) +
                   ') XX '+
                   ' WHERE XX.STATUSLAN = 1 ');
      qAux.Open;
      if not qAux.IsEmpty then
        result := true
      else
        result := false;

      qAux.Free;
    end;
  end;
end;

end.
