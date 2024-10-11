unit untPrincipal;

interface

uses Windows, Forms, Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer,
  cxEdit, ImgList, Controls, Classes, ActnList, ActnMan, ComCtrls, StdCtrls,
  ActnCtrls, Ribbon, ToolWin, ActnMenus, RibbonActnMenus,
  RibbonLunaStyleActnCtrls, jpeg, cxImage, ExtCtrls, StdActns,
  PlatformDefaultStyleActnCtrls, System.Actions,
  Vcl.RibbonObsidianStyleActnCtrls, Vcl.ScreenTips, Vcl.Graphics, Data.FMTBcd,
  Data.SqlExpr, Data.DB,Datasnap.Provider,
  Datasnap.DBClient,DBXcommon,
  DBCtrls, frxClass,dxSkinTheAsphaltWorld,dxBar, cxClasses, dxRibbon,
  dxBarApplicationMenu, Vcl.Menus, dxGDIPlusClasses,dxRibbonForm,ShellApi,
  dxSkinsdxRibbonPainter, dxBarExtDBItems, dxBarExtItems,Variants,
  dxRibbonSkins, dxSkinsCore, dxSkinsdxBarPainter, dxSkiniMaginary, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Buttons, dxSkinOffice2013White,
  cxPC, dxSkinscxPCPainter, cxPCdxBarPopupMenu, dxTabbedMDI;

type
  TfrmPrincipal = class(TdxRibbonForm)
    StatusBar1: TStatusBar;
    imgMenu: TcxImageList;
    actPrincipal: TActionManager;
    A001: TAction;
    A00101: TAction;
    A00102: TAction;
    A00103: TAction;
    A00104: TAction;
    A00105: TAction;
    A00106: TAction;
    A002: TAction;
    A00201: TAction;
    A00202: TAction;
    A00203: TAction;
    A00204: TAction;
    A00205: TAction;
    A003: TAction;
    A00305: TAction;
    actTrocaUsu: TAction;
    actTrocaEmpresa: TAction;
    actTrocaSenha: TAction;
    actSair: TAction;
    A004: TAction;
    A020: TAction;
    A02001: TAction;
    A02002: TAction;
    A02003: TAction;
    A02004: TAction;
    A02005: TAction;
    A02006: TAction;
    A02007: TAction;
    A02008: TAction;
    A02009: TAction;
    actRibbon: TActionManager;
    WindowClose1: TWindowClose;
    WindowCascade1: TWindowCascade;
    WindowTileHorizontal1: TWindowTileHorizontal;
    WindowTileVertical1: TWindowTileVertical;
    WindowMinimizeAll1: TWindowMinimizeAll;
    WindowArrange1: TWindowArrange;
    SmallImages: TImageList;
    SmallDisabledImages: TImageList;
    LargeDisabledImages: TImageList;
    LargeImages: TImageList;
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    dxBarLargeButton1: TdxBarLargeButton;
    dxBarLargeButton10: TdxBarLargeButton;
    dxBarManager1Bar5: TdxBar;
    dxBarManager1Bar6: TdxBar;
    dxBarManager1Bar7: TdxBar;
    dxBarLargeButton15: TdxBarLargeButton;
    dxBarLargeButton16: TdxBarLargeButton;
    dxBarLargeButton17: TdxBarLargeButton;
    dxBarLargeButton18: TdxBarLargeButton;
    dxBarLargeButton19: TdxBarLargeButton;
    dxBarButton2: TdxBarButton;
    dxBarButton3: TdxBarButton;
    dxBarButton5: TdxBarButton;
    dxBarButton7: TdxBarButton;
    dxBarButton8: TdxBarButton;
    dxBarLargeButton20: TdxBarLargeButton;
    dxBarApplicationMenu1: TdxBarApplicationMenu;
    dxBarLargeButton22: TdxBarLargeButton;
    dxBarLargeButton23: TdxBarLargeButton;
    dxBarLargeButton24: TdxBarLargeButton;
    dxBarManager1Bar8: TdxBar;
    Image24: TcxImageList;
    mImport: TMemo;
    memDetalhes: TMemo;
    ribMenu: TdxRibbon;
    dxRibbon1Tab3: TdxRibbonTab;
    dxRibbon1Tab4: TdxRibbonTab;
    ribMenuTab1: TdxRibbonTab;
    A005: TAction;
    A00501: TAction;
    A00502: TAction;
    A00503: TAction;
    A00504: TAction;
    A00505: TAction;
    SNImages: TImageList;
    ribMenuTab4: TdxRibbonTab;
    ribMenuTab2: TdxRibbonTab;
    dxBarManager1Bar2: TdxBar;
    dxBarButton1: TdxBarButton;
    dxBarLargeButton2: TdxBarLargeButton;
    A006: TAction;
    A00601: TAction;
    A00602: TAction;
    A00603: TAction;
    A00604: TAction;
    A00605: TAction;
    dxBarLargeButton3: TdxBarLargeButton;
    A007: TAction;
    A00701: TAction;
    A00702: TAction;
    A00703: TAction;
    A00704: TAction;
    A00705: TAction;
    dxBarLargeButton4: TdxBarLargeButton;
    A008: TAction;
    A00801: TAction;
    A00802: TAction;
    A00803: TAction;
    A00804: TAction;
    A00805: TAction;
    dxBarLargeButton5: TdxBarLargeButton;
    dxBarManager1Bar3: TdxBar;
    dxBarButton4: TdxBarButton;
    dxBarLargeButton6: TdxBarLargeButton;
    A009: TAction;
    A00901: TAction;
    A00902: TAction;
    A00903: TAction;
    A00904: TAction;
    A00905: TAction;
    A010: TAction;
    A01001: TAction;
    A01002: TAction;
    A01003: TAction;
    A01004: TAction;
    A01005: TAction;
    dxBarLargeButton7: TdxBarLargeButton;
    A011: TAction;
    A01101: TAction;
    A01102: TAction;
    A01103: TAction;
    A01104: TAction;
    A01105: TAction;
    dxBarLargeButton8: TdxBarLargeButton;
    A012: TAction;
    A01201: TAction;
    A01202: TAction;
    A01203: TAction;
    A01204: TAction;
    A01205: TAction;
    dxBarLargeButton9: TdxBarLargeButton;
    A013: TAction;
    A01301: TAction;
    A01302: TAction;
    A01303: TAction;
    A01304: TAction;
    A01305: TAction;
    dxBarLargeButton11: TdxBarLargeButton;
    A014: TAction;
    A01401: TAction;
    A01402: TAction;
    A01403: TAction;
    A01404: TAction;
    A01405: TAction;
    dxBarLargeButton12: TdxBarLargeButton;
    A015: TAction;
    A01501: TAction;
    A01502: TAction;
    A01503: TAction;
    A01504: TAction;
    A01505: TAction;
    dxBarLargeButton13: TdxBarLargeButton;
    A016: TAction;
    A01601: TAction;
    A01602: TAction;
    A01603: TAction;
    A01604: TAction;
    A01605: TAction;
    dxBarLargeButton14: TdxBarLargeButton;
    dxBarManager1Bar4: TdxBar;
    dxBarLargeButton21: TdxBarLargeButton;
    A017: TAction;
    A01701: TAction;
    A01702: TAction;
    A01703: TAction;
    A01704: TAction;
    A01705: TAction;
    A100: TAction;
    A10001: TAction;
    A10002: TAction;
    A10003: TAction;
    A10004: TAction;
    A10005: TAction;
    A101: TAction;
    A10101: TAction;
    A10102: TAction;
    A10103: TAction;
    A10104: TAction;
    A10105: TAction;
    dxBarLargeButton25: TdxBarLargeButton;
    dxBarLargeButton26: TdxBarLargeButton;
    A102: TAction;
    dxBarLargeButton27: TdxBarLargeButton;
    A018: TAction;
    A01801: TAction;
    A01802: TAction;
    A01803: TAction;
    A01804: TAction;
    A01805: TAction;
    dxBarManager1Bar9: TdxBar;
    dxBarLargeButton28: TdxBarLargeButton;
    dxBarManager1Bar10: TdxBar;
    A019: TAction;
    A01901: TAction;
    A01902: TAction;
    A01903: TAction;
    A01904: TAction;
    A01905: TAction;
    A021: TAction;
    A02101: TAction;
    A02102: TAction;
    A02103: TAction;
    A02104: TAction;
    A02105: TAction;
    A022: TAction;
    A02201: TAction;
    A02202: TAction;
    A02203: TAction;
    A02204: TAction;
    A02205: TAction;
    A023: TAction;
    A02301: TAction;
    A02302: TAction;
    A02303: TAction;
    A02304: TAction;
    A02305: TAction;
    dxBarLargeButton29: TdxBarLargeButton;
    dxBarLargeButton30: TdxBarLargeButton;
    dxBarLargeButton31: TdxBarLargeButton;
    dxBarLargeButton32: TdxBarLargeButton;
    A024: TAction;
    A02401: TAction;
    A02402: TAction;
    A02403: TAction;
    A02404: TAction;
    A02405: TAction;
    dxBarLargeButton33: TdxBarLargeButton;
    dxBarLargeButton34: TdxBarLargeButton;
    A025: TAction;
    A02501: TAction;
    A02502: TAction;
    A02503: TAction;
    A02504: TAction;
    A02505: TAction;
    A103: TAction;
    dxBarLargeButton35: TdxBarLargeButton;
    dxBarManager1Bar11: TdxBar;
    dxBarButton6: TdxBarButton;
    A200: TAction;
    dxBarLargeButton36: TdxBarLargeButton;
    A026: TAction;
    dxBarLargeButton37: TdxBarLargeButton;
    A210: TAction;
    dxBarLargeButton38: TdxBarLargeButton;
    dxBarLargeButton39: TdxBarLargeButton;
    A027: TAction;
    A02701: TAction;
    A02702: TAction;
    A02703: TAction;
    A02704: TAction;
    A02705: TAction;
    dxBarLargeButton40: TdxBarLargeButton;
    dxTabbedMDIManager1: TdxTabbedMDIManager;
    A10006: TAction;
    A10007: TAction;
    A10008: TAction;
    A10009: TAction;
    A10010: TAction;
    A10011: TAction;
    dxBarManager1Bar12: TdxBar;
    dxBarLargeButton41: TdxBarLargeButton;
    A104: TAction;
    A10401: TAction;
    dxBarManager1Bar13: TdxBar;
    dxBarLargeButton42: TdxBarLargeButton;
    A105: TAction;
    dxBarManager1Bar14: TdxBar;
    dxBarLargeButton43: TdxBarLargeButton;
    A028: TAction;
    A02801: TAction;
    A02802: TAction;
    A02803: TAction;
    A02804: TAction;
    A02805: TAction;
    A029: TAction;
    A02901: TAction;
    A02902: TAction;
    A02903: TAction;
    A02904: TAction;
    A02905: TAction;
    dxBarManager1Bar15: TdxBar;
    dxBarLargeButton44: TdxBarLargeButton;
    A030: TAction;
    A03001: TAction;
    A03002: TAction;
    A03003: TAction;
    A03004: TAction;
    A03005: TAction;
    dxBarLargeButton45: TdxBarLargeButton;
    A02906: TAction;
    A02907: TAction;
    A031: TAction;
    A03101: TAction;
    A03102: TAction;
    A03103: TAction;
    A03104: TAction;
    A03105: TAction;
    dxBarLargeButton46: TdxBarLargeButton;
    dxBarLargeButton47: TdxBarLargeButton;
    Shape1: TShape;
    imgCRM: TImage;
    A106: TAction;
    A10601: TAction;
    A10602: TAction;
    A10603: TAction;
    A10604: TAction;
    A10605: TAction;
    dxBarManager1Bar16: TdxBar;
    dxBarLargeButton48: TdxBarLargeButton;
    dxBarLargeButton49: TdxBarLargeButton;
    A107: TAction;
    A10701: TAction;
    A10702: TAction;
    A10703: TAction;
    A10704: TAction;
    A10705: TAction;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure A001Execute(Sender: TObject);
    procedure A002Execute(Sender: TObject);
    procedure A003Execute(Sender: TObject);
    procedure imgCRMClick(Sender: TObject);
    procedure actSairExecute(Sender: TObject);
    procedure actTrocaEmpresaExecute(Sender: TObject);
    procedure actTrocaSenhaExecute(Sender: TObject);
    procedure actTrocaUsuExecute(Sender: TObject);
    procedure A004Execute(Sender: TObject);
    procedure A020Execute(Sender: TObject);
    procedure cdsFolderReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure dxBarLookupCombo3KeyValueChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure dxBarButton35Click(Sender: TObject);
    procedure dxBarButton30Click(Sender: TObject);
    procedure dxBarButton8Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure A005Execute(Sender: TObject);
    procedure A006Execute(Sender: TObject);
    procedure A007Execute(Sender: TObject);
    procedure A008Execute(Sender: TObject);
    procedure A009Execute(Sender: TObject);
    procedure A010Execute(Sender: TObject);
    procedure A011Execute(Sender: TObject);
    procedure A012Execute(Sender: TObject);
    procedure A013Execute(Sender: TObject);
    procedure A014Execute(Sender: TObject);
    procedure A015Execute(Sender: TObject);
    procedure A016Execute(Sender: TObject);
    procedure A100Execute(Sender: TObject);
    procedure A101Execute(Sender: TObject);
    procedure A017Execute(Sender: TObject);
    procedure A102Execute(Sender: TObject);
    procedure A018Execute(Sender: TObject);
    procedure A019Execute(Sender: TObject);
    procedure A021Execute(Sender: TObject);
    procedure A023Execute(Sender: TObject);
    procedure A022Execute(Sender: TObject);
    procedure A024Execute(Sender: TObject);
    procedure A025Execute(Sender: TObject);
    procedure A103Execute(Sender: TObject);
    procedure A200Execute(Sender: TObject);
    procedure A026Execute(Sender: TObject);
    procedure A210Execute(Sender: TObject);
    procedure A027Execute(Sender: TObject);
    procedure A104Execute(Sender: TObject);
    procedure A105Execute(Sender: TObject);
    procedure A028Execute(Sender: TObject);
    procedure A029Execute(Sender: TObject);
    procedure A030Execute(Sender: TObject);
    procedure A031Execute(Sender: TObject);
    procedure A106Execute(Sender: TObject);
    procedure A107Execute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    trocandoEmpresa,flag_comp_Enter,flag_comp,flag_cancela:boolean;
    TipoMov,Motivo :String;
    IdMotivo,Filial :Integer;

    Procedure pSetaAmbiente;
    Procedure pSetaDireitosMenus;
    Function fGetVersao(Par :String):String;

  end;

var
  frmPrincipal: TfrmPrincipal;

{*******************************************************************************
   MUDAR SEMPRE AQUI PARA CONTROLE DE VERSÃO DO APLICATIVO E SCRIPT PARA
   ATUALIZAR O B.D. E CONTROLAR VERSÃO DO BANCO.
*******************************************************************************}
//Const
//  VersaoAplicativo :String = '1.0.0.0';
//  VersaoBDAbilitado :String = '1.0.0.0';
{******************************************************************************}

implementation

uses udmPrincipal, untLogin, untVisaoUsuarios, untSetaEmpresa, SysUtils,
  untVisaoPerfil, untVisaoAcessos, untFuncoes, untTrocaSenha,untParametros,
  untGeradorRel,udmParametros, untVisaoProblema, untVisaoProduto,
  untVisaoTipoObjeto, untVisaoObjeto, untVisaoFuncao, untVisaoMaodeObra,
  untVisaoOleo, untVisaoModeloObjeto, untVisaoLocalEstoque,
  untVisaoTipoCompartimento, untVisaoFabricante, untVisaoPlanoManutencao,
  untVisaoOrdemServico, untVisaoAbastecimento, untVisaoCombustivel,
  untVisaoManutencaoPreventiva, untVisaoMarcaPneu, untVisaoTipoPneu,
  untVisaoDimensaoPneu, untVisaoDesenhoPneu, untVisaoTipoAvariaPneu,
  untVisaoPneu, untVisaoEixo, untVisaoControlePneu, untVisaoProdutoLocInfo,
  untVisaoIndicadorUso, untVisaoIndicadorPlanoOS, untVisaoClasseOS,
  untVisaoAprovacaoRH, untVisaoTicketCar, untVisaoMotivo,
  untVisaoAcertoDespesa, untVisaoTipoDespesa, untVisaoTipoRecapagem,
  untVisaoCoeficiente, untVisaoMan;

{$R *.dfm}

procedure TfrmPrincipal.A003Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoAcessos,frmVisaoAcessos);
end;

procedure TfrmPrincipal.A004Execute(Sender: TObject);
begin
// if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmParametros,frmParametros);
end;

procedure TfrmPrincipal.A005Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoProblema, frmVisaoProblema);
end;

procedure TfrmPrincipal.A006Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoProduto, frmVisaoProduto);
end;

procedure TfrmPrincipal.A007Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoTipoObjeto, frmVisaoTipoObjeto);
end;

procedure TfrmPrincipal.A008Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoObjeto, frmVisaoObjeto);
end;

procedure TfrmPrincipal.A009Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoFuncao, frmVisaoFuncao);
end;

procedure TfrmPrincipal.A010Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoMaodeObra, frmVisaoMaodeObra);
end;

procedure TfrmPrincipal.A011Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoOleo, frmVisaoOleo);
end;

procedure TfrmPrincipal.A012Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoModeloObjeto, frmVisaoModeloObjeto);
end;

procedure TfrmPrincipal.A013Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoLocalEstoque, frmVisaoLocalEstoque);
end;

procedure TfrmPrincipal.A014Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoTipoCompartimento, frmVisaoTipoCompartimento);
end;

procedure TfrmPrincipal.A015Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoFabricante, frmVisaoFabricante);
end;

procedure TfrmPrincipal.A016Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoPlanoManutencao, frmVisaoPlanoManutencao);
end;

procedure TfrmPrincipal.A017Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoCombustivel, frmVisaoCombustivel);
end;

procedure TfrmPrincipal.A018Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoMarcaPneu, frmVisaoMarcaPneu);
end;

procedure TfrmPrincipal.A019Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoTipoPneu, frmVisaoTipoPneu);
end;

procedure TfrmPrincipal.A020Execute(Sender: TObject);
begin
  pAbreCadastro(TfrmGeradorRel,frmGeradorRel);
end;

procedure TfrmPrincipal.A021Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoDimensaoPneu, frmVisaoDimensaoPneu);
end;

procedure TfrmPrincipal.A022Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoDesenhoPneu, frmVisaoDesenhoPneu);
end;

procedure TfrmPrincipal.A023Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoTipoAvariaPneu, frmVisaoTipoAvariaPneu);
end;

procedure TfrmPrincipal.A024Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoPneu, frmVisaoPneu);
end;

procedure TfrmPrincipal.A025Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoEixo, frmVisaoEixo);
end;

procedure TfrmPrincipal.A026Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoIndicadorUso, frmVisaoIndicadorUso);
end;

procedure TfrmPrincipal.A027Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoClasseOS, frmVisaoClasseOS);
end;

procedure TfrmPrincipal.A028Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoMotivo, frmVisaoMotivo);
end;

procedure TfrmPrincipal.A029Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoAcertoDespesa, frmVisaoAcertoDespesa);
end;

procedure TfrmPrincipal.A030Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoTipoDespesa, frmVisaoTipoDespesa);
end;

procedure TfrmPrincipal.A031Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoTipoRecapagem, frmVisaoTipoRecapagem);
end;

procedure TfrmPrincipal.A100Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoOrdemServico, frmVisaoOrdemServico);
end;

procedure TfrmPrincipal.A101Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoAbastecimento, frmVisaoAbastecimento);
end;

procedure TfrmPrincipal.A102Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoManutencaoPreventiva, frmVisaoManutencaoPreventiva);
end;

procedure TfrmPrincipal.A103Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoControlePneu, frmVisaoControlePneu);
end;

procedure TfrmPrincipal.A104Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoAprovacaoRH, frmVisaoAprovacaoRH);
end;

procedure TfrmPrincipal.A105Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoTicketCar, frmVisaoTicketCar);
end;

procedure TfrmPrincipal.A106Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoCoeficiente, frmVisaoCoeficiente);
end;

procedure TfrmPrincipal.A107Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoMan, frmVisaoMan);
end;

procedure TfrmPrincipal.A200Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoProdutoLocInfo, frmVisaoProdutoLocInfo);
end;

procedure TfrmPrincipal.A210Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoIndicadorPlanoOS, frmVisaoIndicadorPlanoOS);
end;

procedure TfrmPrincipal.actSairExecute(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmPrincipal.actTrocaEmpresaExecute(Sender: TObject);
begin
  trocandoEmpresa := True;

  if frmSetaEmpresa = nil then
    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
  frmSetaEmpresa.ShowModal;
end;

procedure TfrmPrincipal.actTrocaSenhaExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmTrocaSenha, frmTrocaSenha);
  frmTrocaSenha.userName := dmprincipal.cdsUsuario.FieldByName('NOME').AsString;
  frmTrocaSenha.userPass := dmprincipal.cdsUsuario.FieldByName('USERNAME').AsString;
  frmTrocaSenha.userID   := dmPrincipal.cdsUsuario.FieldByName('IDCRMUSUARIO').AsString;
  frmTrocaSenha.Caption := 'Trocar Senha';
  frmTrocaSenha.ShowModal;
end;

procedure TfrmPrincipal.actTrocaUsuExecute(Sender: TObject);
var
  i, result :Integer;
begin
  for i := 0 to Screen.FormCount-1 do
  begin
    if Screen.Forms[ i ] <> self then
      Screen.Forms[ i ].Close;
  end;

  frmLogin := TfrmLogin.Create(Self);
  result := frmLogin.ShowModal;

  if result = 7 then
    try
      frmLogin.Close;
      Application.Terminate;
    except
    end
  else
  begin
    frmLogin.close;
    //frmPrincipal.Show;

    frmPrincipal.trocandoEmpresa := false;
{    if dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString <> '' then
    begin
      dmPrincipal.dxSkinController1.SkinName := dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString;
      frmPrincipal.ribMenu.ColorSchemeName := dmPrincipal.dxSkinController1.SkinName;
    end;    }

    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
    frmSetaEmpresa.ShowModal;
    dmPrincipal.pAbreFormAtrasados;
    dmPrincipal.pAbreFormPedProg
  end;
  pSetaAmbiente;
  //Release;// hide the active form
end;

procedure TfrmPrincipal.cdsFolderReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
   showmessage(E.Message);
end;

procedure TfrmPrincipal.dxBarButton30Click(Sender: TObject);
begin
  if ribMenu.ShowTabGroups  then
    ribMenu.ShowTabGroups := False
  else
    ribMenu.ShowTabGroups := True;
end;

procedure TfrmPrincipal.dxBarButton35Click(Sender: TObject);
begin
  ShellExecute(Handle, 'OPEN', 'calc.exe', nil, nil, sw_shownormal);
end;

procedure TfrmPrincipal.dxBarButton8Click(Sender: TObject);
begin
  if ribMenu.ShowTabGroups  then
    ribMenu.ShowTabGroups := False
  else
    ribMenu.ShowTabGroups := True;
end;

procedure TfrmPrincipal.dxBarLookupCombo3KeyValueChange(Sender: TObject);
begin
 { dmPrincipal.dxSkinController1.SkinName := dxBarLookupCombo3.Text;
  ribMenu.ColorSchemeName := dxBarLookupCombo3.Text;
  SQLExecute('UPDATE CRMUSUARIO SET SKIN = ' + QuotedStr(dxBarLookupCombo3.Text) +
             ' WHERE IDCRMUSUARIO = ' + IntToStr(fGetUsuario));      }
end;

function TfrmPrincipal.fGetVersao(Par: String): String;
var
 qAux :TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.SQL.Add(' SELECT VERSAOBD FROM CRMVERSAO2 ');
  qAux.Open;

  if (Par = 'A') then
    Result := VersaoExe
  else if (Par = 'B') then
    Result := qAux.Fields[0].AsString
  else
  begin
    Result := '';
    raise Exception.Create('Parâmetro inválido.');
  end;
  qAux.Close;
  FreeAndNil(qAux);
end;

procedure TfrmPrincipal.A002Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoPerfil,frmVisaoPerfil);
end;

procedure TfrmPrincipal.A001Execute(Sender: TObject);
begin
// if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoUsuarios,frmVisaoUsuarios);
end;

procedure TfrmPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  dmPrincipal.Conn.close;
  Application.Terminate;
end;

procedure TfrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
 I :Integer;
begin
   if (Abs(GetKeyState(VK_SHIFT)) <> 127) and (Abs(GetKeyState(VK_SHIFT)) <> 128) then
    IF Application.MessageBox('Deseja Realmente Sair do Sistema ?','CRM', mb_YesNo + MB_ICONQUESTION )= idYes then
    begin
      for  I := 0 to Screen.FormCount-1 do
      if Screen.Forms[I].Name <> 'frmPrincipal' then
        Screen.Forms[I].Close;
      Release;
    end
    else
      CanClose := false;
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
begin
  ribMenuTab1.Active := True;
end;

procedure TfrmPrincipal.FormResize(Sender: TObject);
begin
  imgCRM.Top := round(((self.Height - ribMenu.Height - StatusBar1.Height)/2) - (imgCRM.Height / 2)) + ribMenu.Height;
  imgCRM.Left := 0;
end;

procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
  frmPrincipal.Color := clWhite;
end;

procedure TfrmPrincipal.imgCRMClick(Sender: TObject);
begin
//  imgCRM.SendToBack;
end;

procedure TfrmPrincipal.pSetaAmbiente;
begin
  frmPrincipal.Caption := 'CRMi -'{Fixo}+
                 //    'BAS'+{nome sistema}
                     '   (Empresa: '+dmPrincipal.cdsEmpresa.FieldByName('NOMEFANTASIA').AsString+')';
  StatusBar1.Panels.Items[0].Text := 'CRMi';//Fixo
  StatusBar1.Panels.Items[1].Text := 'Versão: '+ VersaoExe + ' D';
  StatusBar1.Panels.Items[2].Text := 'BD: '+dmPrincipal.cdsVersao.FieldByName('VERSAOBD').AsString;
  StatusBar1.Panels.Items[3].Text := 'Base: '+dmPrincipal.Conn.ConnectionName;
  StatusBar1.Panels.Items[4].Text := 'Usuário: '+dmPrincipal.cdsUsuario.FieldByName('NOME').AsString;

  pSetaDireitosMenus;


  dmPrincipal.cdsParametros.Close;
  dmPrincipal.cdsParametros.Params[0].AsInteger := fGetColigada;
  dmPrincipal.cdsParametros.Open;
end;

procedure TfrmPrincipal.pSetaDireitosMenus;
var
  Component: TComponent;
  I: Integer;
  act :string;
  status :boolean;
begin
  if (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') then
    status := true
  else
    status := false;

  Component := frmprincipal.actPrincipal;
  for I := 0 to TActionManager(Component).ActionCount-1 do
    if TActionManager(Component).Actions[i] is TAction then
      If (TAction(TActionManager(Component).Actions[i]).Category <> 'Basico') then
        TAction(TActionManager(Component).Actions[i]).Enabled := status;

  if (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') then
    exit;

  with dmPrincipal.cdsDireitos do
  begin
    close;
    Params.ParamByName('PCOLIG').AsInteger := fGetColigada;
    Params.ParamByName('PUSU').AsInteger := fGetUsuario;
    Open;

    First;
    while not(Eof) do
    begin
      for I := 0 to TActionManager(Component).ActionCount-1 do
      begin
        if TActionManager(Component).Actions[i] is TAction then
        begin
          act := TAction(TActionManager(Component).Actions[i]).Name;
          If (Pos(act, FieldByName('MENUS').AsString) > 0) then
            TAction(TActionManager(Component).Actions[i]).Enabled := true;
        end;
      end;//for

      next;
    end;//while

  end;//with
end;

end.
