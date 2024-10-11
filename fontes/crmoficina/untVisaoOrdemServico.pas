unit untVisaoOrdemServico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  Vcl.ExtCtrls, cxImageComboBox, Vcl.ImgList, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxNavigator, Data.FMTBcd, frxClass,
  frxExportPDF, Data.SqlExpr, frxDBSet;

type
  TfrmVisaoOrdemServico = class(TfrmBaseVisao)
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cxGrid1DBTableView1Column9: TcxGridDBColumn;
    cxGrid1DBTableView1Column10: TcxGridDBColumn;
    cxGrid1DBTableView1Column11: TcxGridDBColumn;
    cxGrid1DBTableView1Column12: TcxGridDBColumn;
    cxGrid1DBTableView1Column13: TcxGridDBColumn;
    cxGrid1DBTableView1Column14: TcxGridDBColumn;
    cxGrid1DBTableView1Column15: TcxGridDBColumn;
    Splitter1: TSplitter;
    Panel4: TPanel;
    btProcessar: TJvXPButton;
    btCancelar: TJvXPButton;
    Panel5: TPanel;
    Panel6: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    btFinalizar: TJvXPButton;
    ImageList1: TImageList;
    cxGridDBTableView1Column6: TcxGridDBColumn;
    btIniciar: TJvXPButton;
    btImprimir: TJvXPButton;
    cxGrid1DBTableView1Column8: TcxGridDBColumn;
    cxGrid1DBTableView1Column16: TcxGridDBColumn;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    btEstornar: TJvXPButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btProcessarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btFinalizarClick(Sender: TObject);
    procedure btIniciarClick(Sender: TObject);
    procedure btImprimirClick(Sender: TObject);
    procedure btEstornarClick(Sender: TObject);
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
    //--
    Procedure pAbrirTela;

  end;

var
  frmVisaoOrdemServico: TfrmVisaoOrdemServico;

implementation

{$R *.dfm}

uses udmOrdemServico, untCadOrdemServico, untFuncoes, untPrincipal,
  udmProdutoLocInfo, untVisaoProdutoLocInfo;

procedure TfrmVisaoOrdemServico.btCancelarClick(Sender: TObject);
var Registro : TBookmark;
begin
  if dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'C' then
  begin
    Application.MessageBox('Esta ordem não pode ser cancelada!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'F' then
  begin
    Application.MessageBox('Esta ordem está finalizada!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if (not dmOrdemServico.cdsOSProduto.IsEmpty) and (not dmOrdemServico.ExisteItemNaoProcessado(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger)) then
  begin
    Application.MessageBox('Esta ordem não pode ser cancelada pois todos os itens foram processados!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if Application.MessageBox(PChar('Confirma o cancelamento da Ordem de Serviço Nº ' + dmOrdemServico.cdsOrdemServicoNUMEROS.AsString + '?'), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    pExec(' UPDATE CRMORDEMSERVICOPRODUTO SET STATUS = ''C'' WHERE CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger) +
               '    AND IDCRMORDEMSERVICO = ' + IntToStr(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger));

    pExec(' UPDATE CRMORDEMSERVICO SET STATUS = ''C'', DATAENCERRAMENTO = (SELECT SYSDATE FROM DUAL) WHERE CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger) +
               '    AND IDCRMORDEMSERVICO = ' + IntToStr(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger));

    Registro := dmOrdemServico.cdsOrdemServico.GetBookmark;
    btnAtualizarClick(Nil);
    dmOrdemServico.cdsOrdemServico.GotoBookmark(Registro);
  end;
end;

procedure TfrmVisaoOrdemServico.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadOrdemServico <> nil then
    frmCadOrdemServico.Close;

  frmVisaoOrdemServico := nil;
  FreeAndNil(dmOrdemServico);
end;

procedure TfrmVisaoOrdemServico.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmOrdemServico, dmOrdemServico);
  cdsPad := dmOrdemServico.cdsOrdemServico;
  sqlPad := dmOrdemServico.sqlOrdemServico;
  Tabela := 'CRMORDEMSERVICO';
end;

procedure TfrmVisaoOrdemServico.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmOrdemServico.cdsOrdemServico.Open;
end;

procedure TfrmVisaoOrdemServico.btEstornarClick(Sender: TObject);
var
  Registro : TBookMark;
begin
  if dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'F' then
  begin
    PExec(' UPDATE CRMORDEMSERVICO SET STATUS = ''P'', DATAENCERRAMENTO = NULL WHERE CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger) +
               '    AND IDCRMORDEMSERVICO = ' + IntToStr(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger));

    Registro := dmOrdemServico.cdsOrdemServico.GetBookmark;
    btnAtualizarClick(Nil);
    dmOrdemServico.cdsOrdemServico.GotoBookmark(Registro);
    Application.MessageBox(PChar('Ordem de Serviço Nº ' + dmOrdemServico.cdsOrdemServicoNUMEROS.AsString
    + ' Estornada com Sucesso!'), 'CRMi', MB_ICONINFORMATION);
  end;
end;

procedure TfrmVisaoOrdemServico.btFinalizarClick(Sender: TObject);
var Registro : TBookMark;
begin
  if dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'F' then
  begin
    Application.MessageBox('Ordem já finalizada!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if dmOrdemServico.cdsOrdemServicoSTATUS.AsString <> 'I' then
  begin
    Application.MessageBox('Esta ordem não pode ser finalizada!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if dmOrdemServico.cdsOSProduto.IsEmpty then
  begin
    Application.MessageBox('Esta ordem não pode ser finalizada, não há itens cadastrados.', 'CRMi', MB_ICONWARNING);
    exit;
  end
  {else if dmOrdemServico.ExisteItemNaoProcessado(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger) then
  begin
    Application.MessageBox('Esta ordem não pode ser finalizada, existe(m) item(ns) pendente(s)!', 'CRMi', MB_ICONWARNING);
    Exit;
  end}
  else if dmOrdemServico.cdsOrdemServicoIDCRMMAODEOBRA.AsString = '' then
  begin
    Application.MessageBox('Esta ordem não tem Responsável, não pode ser finalizada.','CRMi', MB_ICONWARNING);
    exit;
  end
  else if Application.MessageBox(PChar('Confirma a finalização da Ordem de Serviço Nº ' + dmOrdemServico.cdsOrdemServicoNUMEROS.AsString + '?'), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    PExec(' UPDATE CRMORDEMSERVICO SET STATUS = ''F'', DATAENCERRAMENTO = (SELECT SYSDATE FROM DUAL) WHERE CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger) +
               '    AND IDCRMORDEMSERVICO = ' + IntToStr(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger));

    Registro := dmOrdemServico.cdsOrdemServico.GetBookmark;
    btnAtualizarClick(Nil);
    dmOrdemServico.cdsOrdemServico.GotoBookmark(Registro);

    if Application.MessageBox(PChar('Ordem de Serviço Nº ' + dmOrdemServico.cdsOrdemServicoNUMEROS.AsString + ' finalizada! Deseja imprimir?'), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      btImprimirClick(Nil);
  end;
end;

procedure TfrmVisaoOrdemServico.btImprimirClick(Sender: TObject);
var SQLAux : String;
    ImprimeCheckList : Boolean;
begin
  with dmOrdemServico do
  begin
    sqlRelOS.Close;
    sqlRelOS.Params[0].AsInteger := cdsOrdemServicoCODCOLIGADA.AsInteger;
    sqlRelOS.Params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
    sqlRelOS.Open;

    sqlRelOSItem.Close;
    sqlRelOSItem.Params[0].AsInteger := cdsOrdemServicoCODCOLIGADA.AsInteger;
    sqlRelOSItem.Params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
    sqlRelOSItem.Open;

    sqlRelOSPlano.Close;
    sqlRelOSPlano.Params[0].AsInteger := cdsOrdemServicoCODCOLIGADA.AsInteger;
    sqlRelOSPlano.Params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
    sqlRelOSPlano.Open;

    sqlRelOSApontamento.Close;
    sqlRelOSApontamento.Params[0].AsInteger := cdsOrdemServicoCODCOLIGADA.AsInteger;
    sqlRelOSApontamento.Params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
    sqlRelOSApontamento.Open;
  end;
end;

procedure TfrmVisaoOrdemServico.btIniciarClick(Sender: TObject);
var Registro : TBookMark;
begin
  if (dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'P') or
     (dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'S') then
  begin

    if Application.MessageBox(PChar('Confirma o início da Ordem de Serviço Nº ' + dmOrdemServico.cdsOrdemServicoNUMEROS.AsString + '?'), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      pExec(' UPDATE CRMORDEMSERVICO SET STATUS = ''I'' WHERE CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger) +
                 '    AND IDCRMORDEMSERVICO = ' + IntToStr(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger));

      Registro := dmOrdemServico.cdsOrdemServico.GetBookmark;
      btnAtualizarClick(Nil);
      dmOrdemServico.cdsOrdemServico.GotoBookmark(Registro);

      Application.MessageBox('Processo concluído!', 'CRMi', MB_ICONINFORMATION);
    end;
  end;
end;

procedure TfrmVisaoOrdemServico.btProcessarClick(Sender: TObject);
var Registro : TBookmark;
    CODTMVBAIXAESTOQUEOFICINA, CODTMVSOLICITACAOCOMPRAOFICINA, CODTDOBAIXA, CODTDOSOLICITACAO : String;
begin
  CODTMVSOLICITACAOCOMPRAOFICINA := SQLExecuteRetornoString('SELECT CODTMVSOLICITACAOCOMPRAOFICINA FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fGetColigada), 'CODTMVSOLICITACAOCOMPRAOFICINA');

  if  dmOrdemServico.cdsOSProduto.IsEmpty then
  begin
    Application.MessageBox('Esta ordem não pode ser processada, não há itens cadastrados.', 'CRMi', MB_ICONWARNING);
    exit;
  end else
  if  dmOrdemServico.cdsOrdemServicoSTATUS.AsString = 'S' then
  begin
    Application.MessageBox('Esta ordem já está sendo processada.', 'CRMi', MB_ICONWARNING);
    exit;
  end
  else if (CODTMVSOLICITACAOCOMPRAOFICINA = '') {or (CODTDOSOLICITACAO = '') }then
  begin
    Application.MessageBox('Favor parametrizar os tipos de movimento' + #13 +
                           'para solicitação e/ou baixa de estoque!.', 'CRMi', MB_ICONWARNING);
    exit;
  end
  else if Application.MessageBox(PChar('Confirma o processamento da Ordem de Serviço Nº ' + dmOrdemServico.cdsOrdemServicoNUMEROS.AsString + '?'), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    Registro := dmOrdemServico.cdsOrdemServico.GetBookmark;

    dmOrdemServico.ProcessaOrdemServico(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger);

    PExec(' UPDATE CRMORDEMSERVICO SET STATUS = ''S'' '+
          ' WHERE CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger) +
          ' AND IDCRMORDEMSERVICO = ' + IntToStr(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger));

    btnAtualizarClick(Nil);
    dmOrdemServico.cdsOrdemServico.GotoBookmark(Registro);

    Application.MessageBox('Ordem Processada com Sucesso!', 'CRMi', MB_ICONQUESTION);

  end;
end;

procedure TfrmVisaoOrdemServico.pAbrirTela;
begin
  if frmCadOrdemServico <> nil then
    frmCadOrdemServico.Show
  else
  begin
    Application.CreateForm(TfrmCadOrdemServico, frmCadOrdemServico);
    frmCadOrdemServico.Show;
  end;
end;

procedure TfrmVisaoOrdemServico.pEditar;
begin
  inherited;

  if (dmOrdemServico.cdsOrdemServico.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmOrdemServico.cdsOrdemServico.State <> dsBrowse then
    frmCadOrdemServico.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoOrdemServico.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmOrdemServico.cdsOrdemServico do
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
  end;
end;

procedure TfrmVisaoOrdemServico.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoOrdemServico.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmOrdemServico.cdsOrdemServico do
  begin
    if Active then
      chv := FieldByName('IDCRMORDEMSERVICO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMORDEMSERVICO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoOrdemServico.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A10002.Enabled;
  btnEditar.Enabled := frmprincipal.A10003.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actOrdemServico.Enabled;
  btnExcluir.Enabled := frmprincipal.A10004.Enabled;
  Panel1.Enabled := frmprincipal.A10001.Enabled;
end;

end.
