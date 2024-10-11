unit untCadAbastecimento;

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
  dxSkinsDefaultPainters, dxSkinscxPCPainter, Vcl.Mask, JvDateTimePicker,
  JvDBDateTimePicker;

type
  TfrmCadAbastecimento = class(TfrmBaseCad)
    pcDados: TPageControl;
    tsIndentificacao: TTabSheet;
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbNumeroDocumento: TDBEdit;
    Label16: TLabel;
    dtDataEmissao: TJvDBDateTimePicker;
    Label8: TLabel;
    dbedt_IDCRMOBJETO: TDBEdit;
    dbedtObjeto_DESCRICAO: TDBEdit;
    Label32: TLabel;
    dbedt_CODCFO: TDBEdit;
    dbedtFORNECEDOR_NOME: TDBEdit;
    Label3: TLabel;
    dbedt_CHAPA: TDBEdit;
    dbedt_NOME: TDBEdit;
    Label10: TLabel;
    dbedt_IDCRMCOMBUSTIVEL: TDBEdit;
    dbedtCOMBUSTIVEL_DESCRICAO: TDBEdit;
    Label11: TLabel;
    dbQtd: TDBEdit;
    Label12: TLabel;
    dbValorTotal: TDBEdit;
    Label13: TLabel;
    dbPrecoUnitario: TDBEdit;
    tsDadosCompl: TTabSheet;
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
    lbAviso: TLabel;
    tsIndicadores: TTabSheet;
    Panel3: TPanel;
    lbl_IDCRMINDICADORUSO1: TLabel;
    lbl_DESCRICAOINDICADOR1: TLabel;
    lbl_UNDINDICADOR1: TLabel;
    lbl_POSICAOATUALINDICADORUSO1: TLabel;
    dbe_IDCRMINDICADORUSO1: TDBEdit;
    dbe_DESCRICAOINDICADOR1: TDBEdit;
    dbe_UNDINDICADOR1: TDBEdit;
    dbe_POSICAOATUALINDICADORUSO1: TDBEdit;
    dbe_IDCRMINDICADORUSO2: TDBEdit;
    lbl_IDCRMINDICADORUSO2: TLabel;
    lbl_DESCRICAOINDICADOR2: TLabel;
    dbe_DESCRICAOINDICADOR2: TDBEdit;
    dbe_UNDINDICADOR2: TDBEdit;
    lbl_UNDINDICADOR2: TLabel;
    dbe_POSICAOATUALINDICADORUSO2: TDBEdit;
    lbl_POSICAOATUALINDICADORUSO2: TLabel;
    dbe_IDCRMINDICADORUSO3: TDBEdit;
    lbl_IDCRMINDICADORUSO3: TLabel;
    lbl_DESCRICAOINDICADOR3: TLabel;
    dbe_DESCRICAOINDICADOR3: TDBEdit;
    dbe_UNDINDICADOR3: TDBEdit;
    lbl_UNDINDICADOR3: TLabel;
    dbe_POSICAOATUALINDICADORUSO3: TDBEdit;
    lbl_POSICAOATUALINDICADORUSO3: TLabel;
    dbe_IDCRMINDICADORUSO4: TDBEdit;
    lbl_IDCRMINDICADORUSO4: TLabel;
    lbl_DESCRICAOINDICADOR4: TLabel;
    dbe_DESCRICAOINDICADOR4: TDBEdit;
    dbe_UNDINDICADOR4: TDBEdit;
    lbl_UNDINDICADOR4: TLabel;
    dbe_POSICAOATUALINDICADORUSO4: TDBEdit;
    lbl_POSICAOATUALINDICADORUSO4: TLabel;
    dbe_IDCRMINDICADORUSO5: TDBEdit;
    lbl_IDCRMINDICADORUSO5: TLabel;
    lbl_DESCRICAOINDICADOR5: TLabel;
    dbe_DESCRICAOINDICADOR5: TDBEdit;
    dbe_UNDINDICADOR5: TDBEdit;
    lbl_UNDINDICADOR5: TLabel;
    dbe_POSICAOATUALINDICADORUSO5: TDBEdit;
    lbl_POSICAOATUALINDICADORUSO5: TLabel;
    dbe_POSICAOINICIALINDICADORUSO1: TDBEdit;
    dbe_POSICAOINICIALINDICADORUSO2: TDBEdit;
    dbe_POSICAOINICIALINDICADORUSO3: TDBEdit;
    dbe_POSICAOINICIALINDICADORUSO4: TDBEdit;
    dbe_POSICAOINICIALINDICADORUSO5: TDBEdit;
    lbl_POSICAOINICIALINDICADORUSO1: TLabel;
    lbl_POSICAOINICIALINDICADORUSO2: TLabel;
    lbl_POSICAOINICIALINDICADORUSO3: TLabel;
    lbl_POSICAOINICIALINDICADORUSO4: TLabel;
    lbl_POSICAOINICIALINDICADORUSO5: TLabel;
    lbl_MEDIAINDICADORUSO1: TLabel;
    lbl_MEDIAINDICADORUSO2: TLabel;
    lbl_MEDIAINDICADORUSO3: TLabel;
    lbl_MEDIAINDICADORUSO4: TLabel;
    lbl_MEDIAINDICADORUSO5: TLabel;
    dbe_MEDIAINDICADORUSO1: TDBEdit;
    dbe_MEDIAINDICADORUSO2: TDBEdit;
    dbe_MEDIAINDICADORUSO3: TDBEdit;
    dbe_MEDIAINDICADORUSO4: TDBEdit;
    dbe_MEDIAINDICADORUSO5: TDBEdit;
    dbe_CODLOC: TDBEdit;
    dbe_DESCRICAOLOCALESTOQUE: TDBEdit;
    Label4: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure dbedt_IDCRMOBJETOExit(Sender: TObject);
    procedure dbedt_CHAPAExit(Sender: TObject);
    procedure dbedt_CODCFOExit(Sender: TObject);
    procedure dbedt_IDCRMCOMBUSTIVELExit(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure dbQtdExit(Sender: TObject);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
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
    procedure phabilita_desabilitaIndicadores;
  end;

var
  frmCadAbastecimento: TfrmCadAbastecimento;

implementation

{$R *.dfm}

uses untPrincipal, udmAbastecimento, udmPrincipal, untFuncoes;

{ TfrmCadAbastecimento }

procedure TfrmCadAbastecimento.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  phabilita_desabilitaIndicadores;
  pcDados.ActivePage := tsIndentificacao;
  dbNumeroDocumento.SetFocus;
end;

procedure TfrmCadAbastecimento.btnAnteriorClick(Sender: TObject);
begin
  inherited;
  if dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO1.IsNull then
    tsIndicadores.TabVisible := false;
  phabilita_desabilitaIndicadores;
end;

procedure TfrmCadAbastecimento.btnEditarClick(Sender: TObject);
begin
  inherited;
  if PageControl1.ActivePageIndex = 0 then
    dbNumeroDocumento.SetFocus;
end;

procedure TfrmCadAbastecimento.btnExcluirClick(Sender: TObject);
begin
  if dmAbastecimento.cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger <> dmAbastecimento.UltimoAbastecimentoObjeto(dmAbastecimento.cdsAbastecimentoIDCRMOBJETO.AsInteger) then
  begin
    Application.MessageBox(PChar('Atenção, este Abastecimento não é o último do Objeto.'), 'CRMi', MB_ICONWARNING);
    exit;
  end;
  inherited;
end;

procedure TfrmCadAbastecimento.btnPrimeiroClick(Sender: TObject);
begin
  inherited;
  if dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO1.IsNull then
    tsIndicadores.TabVisible := false;
  phabilita_desabilitaIndicadores;
end;

procedure TfrmCadAbastecimento.btnProximoClick(Sender: TObject);
begin
  inherited;
  if dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO1.IsNull then
    tsIndicadores.TabVisible := false;
  phabilita_desabilitaIndicadores;
end;

procedure TfrmCadAbastecimento.btnUltimoClick(Sender: TObject);
begin
  inherited;
  if dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO1.IsNull then
    tsIndicadores.TabVisible := false;
  phabilita_desabilitaIndicadores;
end;

procedure TfrmCadAbastecimento.dbedt_CHAPAExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmAbastecimento.cdsAbastecimento, 'PFUNC','CHAPA',['CHAPA','NOMECHAPA'],['CHAPA','NOME'],['Chapa','Nome'], '', Sender, false, True);

  dbedt_CHAPA.Modified := false;
  dbedt_NOME.Modified := false;
end;

procedure TfrmCadAbastecimento.dbedt_CODCFOExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
    Pesquisa(dmAbastecimento.cdsAbastecimento, 'FCFO','CODCFO',['CODCFO','NOMEFORNECEDOR'],['CODCFO','NOME'],['Código','Nome'], '', Sender, false, True);

  dbedt_CODCFO.Modified := false;
  dbedtFORNECEDOR_NOME.Modified := false;
end;

procedure TfrmCadAbastecimento.dbedt_IDCRMCOMBUSTIVELExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmAbastecimento.cdsAbastecimento, 'CRMCOMBUSTIVEL','IDCRMCOMBUSTIVEL',['IDCRMCOMBUSTIVEL','DESCRICAOCOMBUSTIVEL','IDPRDCOMBUSTIVEL'],['IDCRMCOMBUSTIVEL','DESCRICAO','IDPRD'],['Código','Descrição'], '', Sender, false, True);
    with dmAbastecimento do
    begin
      if (cdsAbastecimentoCODFILIAL.AsInteger <> 0) and (cdsAbastecimentoIDPRDCOMBUSTIVEL.AsInteger <> 0) then
      begin
        dbe_CODLOC.Text := '%';
        Pesquisa(dmAbastecimento.cdsAbastecimento, 'TLOC','CODLOC',['CODLOC','DESCRICAOLOCALESTOQUE'],['CODLOC','NOME'],['Código','Descrição'], ' AND CODFILIAL = ' + IntToStr(cdsAbastecimentoCODFILIAL.asInteger) + ' ', dbe_CODLOC, false, True);
      end;
    end;
  end;

  dbedt_IDCRMCOMBUSTIVEL.Modified := false;
  dbedtCOMBUSTIVEL_DESCRICAO.Modified := false;
end;

procedure TfrmCadAbastecimento.dbedt_IDCRMOBJETOExit(Sender: TObject);
begin
  inherited;

  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmAbastecimento.cdsAbastecimento, 'CRMOBJETO','IDCRMOBJETO',['IDCRMOBJETO','DESCRICAOOBJETO','CODFILIAL'],['IDCRMOBJETO','DESCRICAO','CODFILIAL'],['Código','Descrição'], ' AND IDCRMOBJETO IN (SELECT DISTINCT IDCRMOBJETO FROM CRMOBJETOINDICADORUSO WHERE NVL(ATIVO,''N'') = ''S'') ', Sender, false, True);
    with dmAbastecimento do
    begin
      if (cdsAbastecimentoCODFILIAL.AsInteger <> 0) and (cdsAbastecimentoIDPRDCOMBUSTIVEL.AsInteger <> 0) then
      begin
        dbe_CODLOC.Text := '%';
        Pesquisa(dmAbastecimento.cdsAbastecimento, 'TLOC','CODLOC',['CODLOC','DESCRICAOLOCALESTOQUE'],['CODLOC','NOME'],['Código','Descrição'], ' AND CODFILIAL = ' + IntToStr(cdsAbastecimentoCODFILIAL.asInteger) + ' ', dbe_CODLOC, false, True);
      end;
    end;

  end;

  dbedt_IDCRMOBJETO.Modified := false;
  dbedtObjeto_DESCRICAO.Modified := false;
end;

procedure TfrmCadAbastecimento.dbQtdExit(Sender: TObject);
begin
  inherited;
  {if TDBEdit(Sender).Modified then
    with dmAbastecimento do
    begin
      if (cdsAbastecimentoCODFILIAL.AsInteger <> 0) and (cdsAbastecimentoIDPRDCOMBUSTIVEL.AsInteger <> 0) and (cdsAbastecimentoQUANTIDADE.AsFloat <> 0) then
      begin
        dbe_CODLOC.Text := '%';
        Pesquisa(dmAbastecimento.cdsAbastecimento, 'TLOC','CODLOC',['CODLOC','DESCRICAOLOCALESTOQUE'],['CODLOC','NOME'],['Código','Descrição'], ' AND CODFILIAL = ' + IntToStr(cdsAbastecimentoCODFILIAL.asInteger) +
                                                                                                                                                ' AND (SELECT COUNT(*) FROM TPRDLOC WHERE IDPRD = ' + IntToStr(cdsAbastecimentoIDPRDCOMBUSTIVEL.AsInteger) +
                                                                                                                                                ' AND SALDOFISICO2 >= ' + FloatToStr(cdsAbastecimentoQUANTIDADE.AsFloat) +
                                                                                                                                                ' AND TPRDLOC.CODLOC = TLOC.CODLOC AND TPRDLOC.CODCOLIGADA = TLOC.CODCOLIGADA AND TPRDLOC.CODFILIAL = TLOC.CODFILIAL) >= 1 ', dbe_CODLOC, false, True);
      end;
    end; }
end;

procedure TfrmCadAbastecimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadAbastecimento := nil;
end;

procedure TfrmCadAbastecimento.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmAbastecimento.cdsAbastecimento;
  pcDados.ActivePage := tsIndentificacao;
  if dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO1.IsNull then
    tsIndicadores.TabVisible := false;
  phabilita_desabilitaIndicadores;
end;

procedure TfrmCadAbastecimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;

  if Key = VK_F4 then
    pcDados.ActivePageIndex := 0
  else if (Key = VK_F5) and (tsIndicadores.TabVisible) then
    pcDados.ActivePageIndex := 1
  else if Key = VK_F6 then
    pcDados.ActivePageIndex := 2;

end;

procedure TfrmCadAbastecimento.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

//  dmAbastecimento.cdsAbastecimento.Open;
//  dmAbastecimento.cdsAbastecimento.Locate('IDCRMABASTECIMENTO',
//  dmAbastecimento.cdsAbastecimento.FieldByName('IDCRMABASTECIMENTO').AsInteger, []);

  dbNumeroDocumento.SetFocus;

  dmAbastecimento.dtsAbastecimentoDataChange(Nil, Nil);
end;

function TfrmCadAbastecimento.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbNumeroDocumento.Text) = '' then
    Erro := Erro + 'Nº Documento' + #13;

  if dtDataEmissao.Date = 0 then
    Erro := Erro + 'Data' + #13;

  if dbedt_IDCRMOBJETO.Text = '' then
    Erro := Erro + 'Objeto' + #13;

  if dbedt_NOME.Text = '' then
    Erro := Erro + 'Motorista' + #13;

  if dbedtCOMBUSTIVEL_DESCRICAO.Text = '' then
    Erro := Erro + 'Combustível' + #13;

(*  if dbe_CODLOC.Text = '' then
    Erro := Erro + 'Local de Estoque' + #13;   *)

  if dbPrecoUnitario.Text = '' then
    Erro := Erro + 'Preço Unitário' + #13;

  if dbQtd.Text = '' then
    Erro := Erro + 'Quantidade' + #13;

  if (dbe_POSICAOATUALINDICADORUSO1.Visible) and (Trim(dbe_POSICAOATUALINDICADORUSO1.Text) = '') then
    Erro := Erro + 'Indicador Final 1' + #13;

  if (dbe_POSICAOATUALINDICADORUSO2.Visible) and (Trim(dbe_POSICAOATUALINDICADORUSO2.Text) = '') then
    Erro := Erro + 'Indicador Final 2' + #13;

  if (dbe_POSICAOATUALINDICADORUSO3.Visible) and (Trim(dbe_POSICAOATUALINDICADORUSO3.Text) = '') then
    Erro := Erro + 'Indicador Final 3' + #13;

  if (dbe_POSICAOATUALINDICADORUSO4.Visible) and (Trim(dbe_POSICAOATUALINDICADORUSO4.Text) = '') then
    Erro := Erro + 'Indicador Final 4' + #13;

  if (dbe_POSICAOATUALINDICADORUSO5.Visible) and (Trim(dbe_POSICAOATUALINDICADORUSO5.Text) = '') then
    Erro := Erro + 'Indicador Final 5' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end
  else if ((dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO1.AsInteger > 0) and (dmAbastecimento.cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat >= dmAbastecimento.cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat))
       or ((dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO2.AsInteger > 0) and (dmAbastecimento.cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat >= dmAbastecimento.cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat))
       or ((dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO3.AsInteger > 0) and (dmAbastecimento.cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat >= dmAbastecimento.cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat))
       or ((dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO4.AsInteger > 0) and (dmAbastecimento.cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat >= dmAbastecimento.cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat))
       or ((dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO5.AsInteger > 0) and (dmAbastecimento.cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat >= dmAbastecimento.cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat))
   then
  begin
    Application.MessageBox(PChar('Atenção, indicador final inválido!'), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadAbastecimento.phabilita_desabilitaIndicadores;
begin
  if dmAbastecimento.cdsAbastecimento.Active then
  begin

    if dmAbastecimento.cdsAbastecimento.State = dsInsert then
      dmAbastecimento.carregaIndicadoresObjeto;

    tsIndicadores.TabVisible                := not dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO1.IsNull;

    dbe_IDCRMINDICADORUSO1.Visible          := not dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO1.IsNull;
    lbl_IDCRMINDICADORUSO1.Visible          := dbe_IDCRMINDICADORUSO1.Visible;
    dbe_DESCRICAOINDICADOR1.Visible         := dbe_IDCRMINDICADORUSO1.Visible;
    lbl_DESCRICAOINDICADOR1.Visible         := dbe_IDCRMINDICADORUSO1.Visible;
    dbe_UNDINDICADOR1.Visible               := dbe_IDCRMINDICADORUSO1.Visible;
    lbl_UNDINDICADOR1.Visible               := dbe_IDCRMINDICADORUSO1.Visible;
    dbe_POSICAOINICIALINDICADORUSO1.Visible := dbe_IDCRMINDICADORUSO1.Visible;
    lbl_POSICAOINICIALINDICADORUSO1.Visible := dbe_IDCRMINDICADORUSO1.Visible;
    dbe_POSICAOATUALINDICADORUSO1.Visible   := dbe_IDCRMINDICADORUSO1.Visible;
    lbl_POSICAOATUALINDICADORUSO1.Visible   := dbe_IDCRMINDICADORUSO1.Visible;
    dbe_MEDIAINDICADORUSO1.Visible          := dbe_IDCRMINDICADORUSO1.Visible;
    lbl_MEDIAINDICADORUSO1.Visible          := dbe_IDCRMINDICADORUSO1.Visible;

    dbe_IDCRMINDICADORUSO2.Visible          := not dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO2.IsNull;
    lbl_IDCRMINDICADORUSO2.Visible          := dbe_IDCRMINDICADORUSO2.Visible;
    dbe_DESCRICAOINDICADOR2.Visible         := dbe_IDCRMINDICADORUSO2.Visible;
    lbl_DESCRICAOINDICADOR2.Visible         := dbe_IDCRMINDICADORUSO2.Visible;
    dbe_UNDINDICADOR2.Visible               := dbe_IDCRMINDICADORUSO2.Visible;
    lbl_UNDINDICADOR2.Visible               := dbe_IDCRMINDICADORUSO2.Visible;
    dbe_POSICAOINICIALINDICADORUSO2.Visible := dbe_IDCRMINDICADORUSO2.Visible;
    lbl_POSICAOINICIALINDICADORUSO2.Visible := dbe_IDCRMINDICADORUSO2.Visible;
    dbe_POSICAOATUALINDICADORUSO2.Visible   := dbe_IDCRMINDICADORUSO2.Visible;
    lbl_POSICAOATUALINDICADORUSO2.Visible   := dbe_IDCRMINDICADORUSO2.Visible;
    dbe_MEDIAINDICADORUSO2.Visible          := dbe_IDCRMINDICADORUSO2.Visible;
    lbl_MEDIAINDICADORUSO2.Visible          := dbe_IDCRMINDICADORUSO2.Visible;

    dbe_IDCRMINDICADORUSO3.Visible          := not dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO3.IsNull;
    lbl_IDCRMINDICADORUSO3.Visible          := dbe_IDCRMINDICADORUSO3.Visible;
    dbe_DESCRICAOINDICADOR3.Visible         := dbe_IDCRMINDICADORUSO3.Visible;
    lbl_DESCRICAOINDICADOR3.Visible         := dbe_IDCRMINDICADORUSO3.Visible;
    dbe_UNDINDICADOR3.Visible               := dbe_IDCRMINDICADORUSO3.Visible;
    lbl_UNDINDICADOR3.Visible               := dbe_IDCRMINDICADORUSO3.Visible;
    dbe_POSICAOINICIALINDICADORUSO3.Visible := dbe_IDCRMINDICADORUSO3.Visible;
    lbl_POSICAOINICIALINDICADORUSO3.Visible := dbe_IDCRMINDICADORUSO3.Visible;
    dbe_POSICAOATUALINDICADORUSO3.Visible   := dbe_IDCRMINDICADORUSO3.Visible;
    lbl_POSICAOATUALINDICADORUSO3.Visible   := dbe_IDCRMINDICADORUSO3.Visible;
    dbe_MEDIAINDICADORUSO3.Visible          := dbe_IDCRMINDICADORUSO3.Visible;
    lbl_MEDIAINDICADORUSO3.Visible          := dbe_IDCRMINDICADORUSO3.Visible;

    dbe_IDCRMINDICADORUSO4.Visible          := not dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO4.IsNull;
    lbl_IDCRMINDICADORUSO4.Visible          := dbe_IDCRMINDICADORUSO4.Visible;
    dbe_DESCRICAOINDICADOR4.Visible         := dbe_IDCRMINDICADORUSO4.Visible;
    lbl_DESCRICAOINDICADOR4.Visible         := dbe_IDCRMINDICADORUSO4.Visible;
    dbe_UNDINDICADOR4.Visible               := dbe_IDCRMINDICADORUSO4.Visible;
    lbl_UNDINDICADOR4.Visible               := dbe_IDCRMINDICADORUSO4.Visible;
    dbe_POSICAOINICIALINDICADORUSO4.Visible := dbe_IDCRMINDICADORUSO4.Visible;
    lbl_POSICAOINICIALINDICADORUSO4.Visible := dbe_IDCRMINDICADORUSO4.Visible;
    dbe_POSICAOATUALINDICADORUSO4.Visible   := dbe_IDCRMINDICADORUSO4.Visible;
    lbl_POSICAOATUALINDICADORUSO4.Visible   := dbe_IDCRMINDICADORUSO4.Visible;
    dbe_MEDIAINDICADORUSO4.Visible          := dbe_IDCRMINDICADORUSO4.Visible;
    lbl_MEDIAINDICADORUSO4.Visible          := dbe_IDCRMINDICADORUSO4.Visible;

    dbe_IDCRMINDICADORUSO5.Visible          := not dmAbastecimento.cdsAbastecimentoIDCRMINDICADORUSO5.IsNull;
    lbl_IDCRMINDICADORUSO5.Visible          := dbe_IDCRMINDICADORUSO5.Visible;
    dbe_DESCRICAOINDICADOR5.Visible         := dbe_IDCRMINDICADORUSO5.Visible;
    lbl_DESCRICAOINDICADOR5.Visible         := dbe_IDCRMINDICADORUSO5.Visible;
    dbe_UNDINDICADOR5.Visible               := dbe_IDCRMINDICADORUSO5.Visible;
    lbl_UNDINDICADOR5.Visible               := dbe_IDCRMINDICADORUSO5.Visible;
    dbe_POSICAOINICIALINDICADORUSO5.Visible := dbe_IDCRMINDICADORUSO5.Visible;
    lbl_POSICAOINICIALINDICADORUSO5.Visible := dbe_IDCRMINDICADORUSO5.Visible;
    dbe_POSICAOATUALINDICADORUSO5.Visible   := dbe_IDCRMINDICADORUSO5.Visible;
    lbl_POSICAOATUALINDICADORUSO5.Visible   := dbe_IDCRMINDICADORUSO5.Visible;
    dbe_MEDIAINDICADORUSO5.Visible          := dbe_IDCRMINDICADORUSO5.Visible;
    lbl_MEDIAINDICADORUSO5.Visible          := dbe_IDCRMINDICADORUSO5.Visible;

  end;
end;

procedure TfrmCadAbastecimento.pCancelar;
begin
  inherited;

  with dmAbastecimento.cdsAbastecimento do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadAbastecimento.pEditar;
begin
  inherited;

  with dmAbastecimento.cdsAbastecimento do
    if (FieldByName('IDCRMABASTECIMENTO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadAbastecimento.pExcluir;
var
  txt,CodLoc: string;
  CodColigada,CodFilial,IdPrd:Integer;
  Qtde:Real;
begin
  inherited;

  with dmAbastecimento.cdsAbastecimento do
    if (FieldByName('IDCRMABASTECIMENTO').AsInteger > 0) then
    begin
      Try
        CodColigada := FieldByName('CODCOLIGADA').AsInteger;
        CodFilial   := FieldByName('CodFilial').AsInteger;
        CodLoc      := FieldByName('CODLOC').AsString;
        IdPrd       := FieldByName('IDPRDCOMBUSTIVEL').AsInteger;
        Qtde        := FieldByName('QUANTIDADE').AsFloat;

        txt := ' delete ' + ' from CRMABASTECIMENTO ' + ' where CODCOLIGADA = ' +
          inttostr(fGetColigada) + ' ' + ' and IDCRMABASTECIMENTO = ' +
          dmAbastecimento.cdsAbastecimento.FieldByName('IDCRMABASTECIMENTO').AsString;
        pExec(txt);

        dmAbastecimento.estornoEstoque(CodColigada,
                                       CodFilial,
                                       IdPrd,
                                       CodLoc,
                                       Qtde);

        //dmAbastecimento.AtualizaIndicadorPneuObjeto(dmAbastecimento.cdsAbastecimentoIDCRMOBJETO.AsInteger, (dmAbastecimento.cdsAbastecimentoINDICADORUSO.AsInteger * -1));

        pExec(' DELETE FROM CRMABASTECIMENTOHISTORICO WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
                   '   AND IDCRMABASTECIMENTO = ' + IntToStr(dmAbastecimento.cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger));

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadAbastecimento.pGravar: boolean;
begin
  result := false;
  with dmAbastecimento.cdsAbastecimento do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    if not dmAbastecimento.cdsAbastecimentoATUALIZAESTOQUE.AsBoolean then
      dmAbastecimento.baixaEstoque(FieldByName('CODCOLIGADA').AsInteger,
                                   FieldByName('CODFILIAL').AsInteger,
                                   FieldByName('IDPRDCOMBUSTIVEL').AsInteger,
                                   FieldByName('IDCRMABASTECIMENTO').AsInteger,
                                   FieldByName('CODLOC').AsString,
                                   FieldByName('QUANTIDADE').AsFloat);
    result := true;
  end;
end;

procedure TfrmCadAbastecimento.pNovo;
begin
  inherited;

  with dmAbastecimento.cdsAbastecimento do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadAbastecimento.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmAbastecimento.cdsAbastecimento do
  begin
    chv := FieldByName('IDCRMABASTECIMENTO').AsInteger;
    Close;
    Open;
    Locate('IDCRMABASTECIMENTO', chv, []);
  end;
end;

procedure TfrmCadAbastecimento.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A10102.Enabled;
  btnEditar.Enabled := frmprincipal.A10103.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actAbastecimento.Enabled;
  btnExcluir.Enabled := frmprincipal.A10104.Enabled;
  btnConfirmar.Enabled := frmprincipal.A10101.Enabled;
end;

end.
