unit untCadOrdemServicoProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db,
  Vcl.ComCtrls, sqlExpr, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvExComCtrls, JvDateTimePicker, JvDBDateTimePicker,
  cxImageComboBox;

type
  TfrmCadOrdemServicoProduto = class(TForm)
    Panel2: TPanel;
    Label4: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pcPrincipal: TPageControl;
    tsDados: TTabSheet;
    tsCondPagamento: TTabSheet;
    pnlTrabalho: TPanel;
    Label32: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    rbProduto: TRadioButton;
    dbedt_CODIGOPRD: TDBEdit;
    dbedt_DESCRICAO: TDBEdit;
    dbedt_codund: TDBEdit;
    dbedtcodund_descricao: TDBEdit;
    dbQtd: TDBEdit;
    rbPlano: TRadioButton;
    dbedt_IDCRMPLANOMANUTENCAO: TDBEdit;
    dbedtPLANO_DESCRICAO: TDBEdit;
    dbedt_CODLOC: TDBEdit;
    dbedtLOCALESTOQUE_NOME: TDBEdit;
    btSaldo: TJvXPButton;
    pcFinanceiro: TPageControl;
    tsFinanceiro: TTabSheet;
    tsFolha: TTabSheet;
    GroupBox6: TGroupBox;
    Label27: TLabel;
    GroupBox7: TGroupBox;
    edtNumParcelas: TDBEdit;
    GroupBox8: TGroupBox;
    dtDataVencimento: TJvDBDateTimePicker;
    btnSimularParcelas: TJvXPButton;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    btnConfirmarParcelas: TJvXPButton;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    GroupBox2: TGroupBox;
    edtNumParcelasFolha: TDBEdit;
    GroupBox3: TGroupBox;
    dtDataVencimentoFolha: TJvDBDateTimePicker;
    btnSimularParcelasFolha: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    btnConfirmarParcelasFolha: TJvXPButton;
    cxGridDBTableView1IDPARC: TcxGridDBColumn;
    cxGridDBTableView1PERCENTUAL: TcxGridDBColumn;
    cxGridDBTableView1VENCIMENTO: TcxGridDBColumn;
    cxGrid2DBTableView1IDPARC: TcxGridDBColumn;
    cxGrid2DBTableView1VENCIMENTO: TcxGridDBColumn;
    tsDadosFinan: TTabSheet;
    dbedt_CODCXA: TDBEdit;
    dbedtcodcxa_descricao: TDBEdit;
    Label8: TLabel;
    dbedt_CODTB1FLX: TDBEdit;
    dbedtcodtb1flx_descricao: TDBEdit;
    Label7: TLabel;
    dbValor: TDBEdit;
    Label9: TLabel;
    Label10: TLabel;
    dbedt_CODCFO: TDBEdit;
    dbedtcodcfo_nomefantasia: TDBEdit;
    cxGrid2DBTableView1STATUS: TcxGridDBColumn;
    cxGridDBTableView1STATUS: TcxGridDBColumn;
    tsFuncionarios: TTabSheet;
    Panel1: TPanel;
    btnAddFunc: TJvXPButton;
    btnExcluirFunc: TJvXPButton;
    pFolha: TPanel;
    Label13: TLabel;
    btGerarFolha: TJvXPButton;
    btEstornarFolha: TJvXPButton;
    Bevel2: TBevel;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    pCadastroFunc: TPanel;
    dbedt_CHAPA: TDBEdit;
    dbedtPFUNC_NOME: TDBEdit;
    Label11: TLabel;
    btnSalvarFunc: TJvXPButton;
    btnCancelarFunc: TJvXPButton;
    cxGridDBTableView2CHAPA: TcxGridDBColumn;
    cxGridDBTableView2STATUS: TcxGridDBColumn;
    cxGridDBTableView2NOME: TcxGridDBColumn;
    cxGrid2DBTableView1VALOR: TcxGridDBColumn;
    Label12: TLabel;
    dbedt_CODTBORCAMENTO: TDBEdit;
    dbedtCODTBORCAMENTO_DESCRICAO: TDBEdit;
    dbchkSemDesconto: TDBCheckBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure BloqueiaComponentes;
    procedure dbedt_CODIGOPRDExit(Sender: TObject);
    procedure dbedt_IDCRMPLANOMANUTENCAOExit(Sender: TObject);
    procedure VerificaStatus;
    procedure rbProdutoClick(Sender: TObject);
    procedure rbPlanoClick(Sender: TObject);
    function fValidaCampos: Boolean;
    procedure dbedt_CODLOCExit(Sender: TObject);
    procedure btn_IDCRMOBJETOClick(Sender: TObject);
    procedure btnConfirmarParcelasClick(Sender: TObject);
    procedure btnConfirmarParcelasFolhaClick(Sender: TObject);
    procedure btnSimularParcelasClick(Sender: TObject);
    procedure btnSimularParcelasFolhaClick(Sender: TObject);
    procedure db(Sender: TObject);
    procedure dbedt_CODCXAExit(Sender: TObject);
    procedure dbedt_CODCFOExit(Sender: TObject);
    procedure tsDadosFinanShow(Sender: TObject);
    procedure tsFinanceiroShow(Sender: TObject);
    procedure dbedt_CHAPAExit(Sender: TObject);
    procedure btnAddFuncClick(Sender: TObject);
    procedure btnExcluirFuncClick(Sender: TObject);
    procedure btnSalvarFuncClick(Sender: TObject);
    procedure btnCancelarFuncClick(Sender: TObject);
    procedure btGerarFolhaClick(Sender: TObject);
    procedure btEstornarFolhaClick(Sender: TObject);
    procedure dbedt_CODTBORCAMENTOExit(Sender: TObject);
  private
    { Private declarations }
    procedure pSimularParcelas(Tipo : integer);
    procedure pCarregaCondPgto;
  public
    { Public declarations }
  end;

var
  frmCadOrdemServicoProduto: TfrmCadOrdemServicoProduto;

implementation

{$R *.dfm}

uses untFuncoes, udmOrdemServico, udmPrincipal, untVisaoSaldoEstoqueProduto,
     uEmail;

procedure TfrmCadOrdemServicoProduto.BloqueiaComponentes;
begin
  if rbProduto.Checked then
  begin
    dbedt_CODIGOPRD.Enabled := True;
    dbedt_CODIGOPRD.Color := clInfoBk;
    dbedt_DESCRICAO.Enabled := True;
    dbedt_DESCRICAO.Color := clInfoBk;

    dbedt_codund.Enabled := True;
    dbedt_codund.Color := clInfoBk;
    dbedtcodund_descricao.Enabled := True;
    dbedtcodund_descricao.Color := clInfoBk;

    dbQtd.Enabled := True;
    dbQtd.Color := clInfoBk;

    dbedt_CODLOC.Enabled := True;
    dbedt_CODLOC.Color := clInfoBk;
    dbedtLOCALESTOQUE_NOME.Enabled := True;
    dbedtLOCALESTOQUE_NOME.Color := clInfoBk;

    dbedt_CODIGOPRD.SetFocus;

    dbedt_IDCRMPLANOMANUTENCAO.Enabled := False;
    dbedt_IDCRMPLANOMANUTENCAO.Color := clBtnFace;
    dbedtPLANO_DESCRICAO.Enabled := False;
    dbedtPLANO_DESCRICAO.Color := clBtnFace
  end
  else
  begin
    dbedt_IDCRMPLANOMANUTENCAO.Enabled := True;
    dbedt_IDCRMPLANOMANUTENCAO.Color := clInfoBk;
    dbedtPLANO_DESCRICAO.Enabled := True;
    dbedtPLANO_DESCRICAO.Color := clInfoBk;

    dbedt_IDCRMPLANOMANUTENCAO.SetFocus;

    dbedt_CODIGOPRD.Enabled := False;
    dbedt_CODIGOPRD.Color := clBtnFace;
    dbedt_DESCRICAO.Enabled := False;
    dbedt_DESCRICAO.Color := clBtnFace;

    dbedt_codund.Enabled := False;
    dbedt_codund.Color := clBtnFace;
    dbedtcodund_descricao.Enabled := False;
    dbedtcodund_descricao.Color := clBtnFace;

    dbQtd.Enabled := False;
    dbQtd.Color := clBtnFace;

    dbedt_CODLOC.Enabled := False;
    dbedt_CODLOC.Color := clBtnFace;
    dbedtLOCALESTOQUE_NOME.Enabled := False;
    dbedtLOCALESTOQUE_NOME.Color := clBtnFace;
  end;
end;

procedure TfrmCadOrdemServicoProduto.btEstornarFolhaClick(Sender: TObject);

  function verificaAprovado : boolean;
  begin
    with dmPrincipal, sqlAux1 do
    begin
      close;
      CommandText := ' SELECT STATUS FROM CRMAPROVACAORH '+
                     ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                     ' AND IDCRMORDEMSERVICO = '+ dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsString +
                     ' AND IDCRMORDEMSERVICOPRODUTO = '+ dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsString;
      open;
      if (fieldByName('STATUS').AsString = 'A') or (fieldByName('STATUS').AsString = 'C') then
        result := false
      else
        result := true;
    end;
  end;


begin
  with dmOrdemServico do
  begin
    if cdsOsFuncSTATUS.AsInteger = 1 then
    begin
      if verificaAprovado then
      begin
        Application.MessageBox('Existem Descontos já aprovados nesse item, favor consultar o Depto. de RH','CRMi', MB_ICONWARNING);
        exit;
      end;

      pExec(' DELETE FROM CRMAPROVACAORH WHERE CODCOLIGADA =' + IntToStr(fGetColigada) +
            ' AND IDCRMORDEMSERVICO = '+ cdsOrdemServicoIDCRMORDEMSERVICO.AsString +
            ' AND IDCRMORDEMSERVICOPRODUTO = '+ cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsString);

      cdsOsFunc.First;
      while not cdsOsFunc.Eof do
      begin
        cdsOsFunc.Edit;
        cdsOsFuncSTATUS.AsInteger := 0;
        cdsOsFunc.Post;

        cdsOsFunc.Next;
      end;

      Application.MessageBox('Solicitação de Desconto estornada com Sucesso!','CRMi', MB_ICONINFORMATION);

    end;

    cdsOSProduto.Close;
    cdsOSProduto.Open;
    cdsOSProduto.Edit;
  end;

end;

procedure TfrmCadOrdemServicoProduto.btGerarFolhaClick(Sender: TObject);
var
  erro, funcionarios : String;
  email : TEmail;
begin
  btnConfirmar.Enabled := false;
  try
    with dmOrdemServico do
    begin
      if (cdsOsFuncSTATUS.AsInteger = 0) then
      begin
        funcionarios := '';
        cdsOsFunc.First;
        while not cdsOsFunc.Eof do
        begin
          //DADOS SÃO INSERIDOS NA TABELA DE APROVAÇÃO DO RH.
          pExec('INSERT INTO CRMAPROVACAORH ( CODCOLIGADA, '+
                                            ' IDCRMAPROVACAO, '+
                                            ' IDCRMORDEMSERVICO, '+
                                            ' IDCRMORDEMSERVICOPRODUTO, '+
                                            ' STATUS, '+
                                            ' CHAPA) VALUES ('+
                               {CODCOLIGADA}IntToStr(fGetColigada) +', '+
                            {IDCRMAPROVACAO}IntToStr(GeraCodigoRM('IDCRMAPROVACAO','T', fGetColigada)) +', '+
                         {IDCRMORDEMSERVICO}cdsOrdemServicoIDCRMORDEMSERVICO.AsString +', '+
                  {IDCRMORDEMSERVICOPRODUTO}cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsString +', '+
                                    {STATUS}QuotedStr('A') +', '+
                                     {CHAPA}QuotedStr(cdsOsFuncCHAPA.AsString) +') ');

          cdsOsFunc.Edit;
          cdsOsFuncSTATUS.AsInteger := 1;
          cdsOsFunc.Post;

          funcionarios := funcionarios + ', '+ cdsOsFuncNOME.AsString;

          cdsOsFunc.Next;
        end;

        //ENVIAMOS UM E-MAIL PARA O DEPTO. DE RH AVISANDO DA APROVAÇÃO PENDENTE.
        if cdsClasseOSWORKFLOWRH.AsString <> '' then
        begin
          email := TEmail.Create(cdsClasseOSWORKFLOWRH.AsString, //destinatario
                                 'CRMi Frota nº'+ cdsOrdemServicoNUMEROS.AsString, //assunto
                                 ' Existem novos funcionários aguardando aprovação de desconto: '+ sLineBreak + sLineBreak +
                                 ' Item :'+ cdsOSProdutoDESCRICAOPRODUTO.AsString + sLineBreak +
                                 ' Funcionários: '+ funcionarios + sLineBreak +
                                 ' Quantidade: '+ FormatFloat('##,###,###0.00', cdsOSProdutoQUANTIDADE.AsFloat) +  sLineBreak +
                                 ' Valor: R$'+ FormatFloat('##,###,###0.00', cdsOSProdutoVALOR.AsFloat) + sLineBreak +
                                 slineBreak + slineBreak +
                                 ' Ordem de Serviço Realizada por:'+ cdsOrdemServicoNOMEMAODEOBRA.AsString );
          email.Conexao := dmPrincipal.Conn;
          email.Coligada := fGetColigada;
          erro := email.EnviarEmail;
          email.Free;
          if erro <> '' then
            Application.MessageBox(PChar('Erro ao Enviar Email! Motivo :'+ erro), 'CRMi', MB_ICONERROR);
        end;

        Application.MessageBox(PChar('Solicitação de desconto encaminhada ao Departamento de RH com Sucesso!'), 'CRMi', MB_ICONINFORMATION);

       {   erro := InserirFolhaPgto;
          if erro <> '' then
            Application.MessageBox(PChar(erro), 'CRMi', MB_ICONWARNING)
          else
          begin



            Application.MessageBox(PChar('Folha de Pagamento gerado com Sucesso!'), 'CRMi', MB_ICONINFORMATION);
          end;}
      end
      else
        Application.MessageBox(PChar('Solicitação de desconto já encaminhado ao Departamento de RH.'), 'CRMi', MB_ICONINFORMATION);
    end;
  finally
    btnConfirmar.Enabled := true;
  end;
end;

procedure TfrmCadOrdemServicoProduto.btnAddFuncClick(Sender: TObject);
begin
  dmOrdemServico.cdsOsFunc.Append;

  pCadastroFunc.Visible := true;
  if dbedt_CHAPA.CanFocus then
    dbedt_CHAPA.SetFocus;
end;

procedure TfrmCadOrdemServicoProduto.btnCancelarClick(Sender: TObject);
begin
  with dmOrdemServico.cdsOSProduto do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
      frmCadOrdemServicoProduto.Close;
    end
    else
      frmCadOrdemServicoProduto.Close;
end;

procedure TfrmCadOrdemServicoProduto.btnCancelarFuncClick(Sender: TObject);
begin
  dmOrdemServico.cdsOsFunc.Cancel;
  pCadastroFunc.Visible := false;
end;

procedure TfrmCadOrdemServicoProduto.btnConfirmarClick(Sender: TObject);

  function ProdutoJaCadastrado: Boolean;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT * FROM CRMORDEMSERVICOPRODUTO ' +
                             '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                             '    AND IDPRD = ' + IntToStr(dmOrdemServico.cdsOSProdutoIDPRD.AsInteger) +
                             '    AND IDCRMORDEMSERVICO = ' + IntToStr(dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICO.AsInteger) +
                             '    AND IDCRMPLANOMANUTENCAO = 0 ' +
                             '    AND IDCRMORDEMSERVICOPRODUTO <> ' + IntToStr(dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger);
      sqlAux1.Open;

      Result := not sqlAux1.IsEmpty;
    end;
  end;

var ItemJaExistente : Boolean;
    CodColigada, IdOrdemServicoProduto, numOS:Integer;
    wNumOS:PWideChar;
    mensagem:string;
    sqlAux: TSQLDataSet;
begin
  if not fValidaCampos then
    Exit;

  with dmOrdemServico.cdsOSProduto do
  begin
    if rbPlano.Checked then
    begin
       if Application.MessageBox('Confirma o lançamento do(s) produto(s) do Plano informado?', 'CRMi', MB_ICONQUESTION + MB_YESNOCANCEL) = idYes then
       begin
         ItemJaExistente := False;

         with dmOrdemServico do
         begin
          numOS := buscaOSnaoFinalizadaPlano(cdsOrdemServicoCODCOLIGADA.AsInteger,
                                             cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger,
                                             StrToInt(dbedt_IDCRMPLANOMANUTENCAO.Text),
                                             cdsOrdemServicoIDCRMOBJETO.AsInteger);
          if numOS <> 0 then
          begin
            mensagem := ' Este Plano não pode ser incluído.' + #13 + 'A Ordem de Serviço ' + IntToStr(NumOS) + ' já possui este Plano.';
            Application.MessageBox(PWideChar(mensagem),'CRMi', MB_ICONWARNING);
            exit;
          end;
         end;

         with dmPrincipal do
         begin
          if dmOrdemServico.ExisteItemSemSaldoPlano(StrToInt(dbedt_IDCRMPLANOMANUTENCAO.Text)) then
          begin
            mensagem := 'Este Plano não pode ser incluído' + #13 +
                        'pois não possui saldo em estoque.';

            Application.MessageBox(PWideChar(mensagem),'CRMi', MB_ICONWARNING);
            exit;
          end;
           sqlAux := TSQLDataSet.Create(nil);
           sqlAux.SQLConnection := dmPrincipal.Conn;
           sqlAux.Close;
           sqlAux.CommandText := ' SELECT * FROM CRMPLANOMANUTENCAOPRODUTO WHERE IDCRMPLANOMANUTENCAO = ' + dbedt_IDCRMPLANOMANUTENCAO.Text + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
           sqlAux.Open;

           while not sqlAux.Eof do
           begin
             if dmOrdemServico.cdsOSProduto.Locate('CODCOLIGADA;IDCRMORDEMSERVICO;IDPRD;IDCRMPLANOMANUTENCAO',
                VarArrayOf([dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsString, dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsString, sqlAux.FieldByName('IDPRD').AsString, sqlAux.FieldByName('IDCRMPLANOMANUTENCAO').AsString]), [loCaseInsensitive, loPartialKey]) then
               ItemJaExistente := True
             else
             begin
               sqlAux2.Close;
               sqlAux2.CommandText := ' INSERT INTO CRMORDEMSERVICOPRODUTO(CODCOLIGADA, ' +
                                      '                                    IDCRMORDEMSERVICOPRODUTO, ' +
                                      '                                    IDCRMORDEMSERVICO, ' +
                                      '                                    IDPRD, ' +
                                      '                                    STATUS, ' +
                                      '                                    CODUND, ' +
                                      '                                    CODLOC, ' +
                                      '                                    CUSTOMEDIO, ' +
                                      '                                    QUANTIDADE, ' +
                                      '                                    DATACRIACAO, ' +
                                      '                                    USUARIOCRIACAO, ' +
                                      '                                    DATAALTERACAO, ' +
                                      '                                    USUARIOALTERACAO, ' +
                                      '                                    IDCRMPLANOMANUTENCAO) ' +
                                      '                                    VALUES ( ' +
                                                                           IntToStr(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger) + ', ' +
                                                                           IntToStr(GeraCodigo('IDCRMORDEMSERVICOPRODUTO')) + ', ' +
                                                                           dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsString + ', ' +
                                                                           sqlAux.FieldByName('IDPRD').AsString + ', ' +
                                                                           QuotedStr('P') + ', ' +
                                                                           QuotedStr(sqlAux.FieldByName('CODUND').AsString) + ', ' +
                                                                           QuotedStr(sqlAux.FieldByName('CODLOC').AsString) + ', ' +
                                                                           FormataFloatSQL(fGetCustoMedioProduto(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger, dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger, sqlAux.FieldByName('IDPRD').AsInteger, sqlAux.FieldByName('CODLOC').AsString)) + ', ' +
                                                                           FormataFloatSQL(sqlAux.FieldByName('QUANTIDADE').AsFloat) + ', ' +
                                                                           'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                                           QuotedStr(fGetNomeUsuario) + ', ' +
                                                                           'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                                           QuotedStr(fGetNomeUsuario) + ', ' +
                                                                           sqlAux.FieldByName('IDCRMPLANOMANUTENCAO').AsString + ')';
               pExec(sqlAux2.CommandText);
             end;

             sqlAux.Next;
           end;
           sqlAux.First;
         end;

         frmCadOrdemServicoProduto.Close;

         if (not sqlAux.Eof) and (not dmOrdemServico.cdsOSIndicador.Locate('CODCOLIGADA;IDCRMPLANOMANUTENCAO', VarArrayOf([fGetColigada, sqlAux.FieldByName('IDCRMPLANOMANUTENCAO').AsInteger]), [loCaseInsensitive, loPartialKey])) then
           dmOrdemServico.insereIndicadorOrdemServico(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger,
                                                      dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger,
                                                      dmOrdemServico.cdsOrdemServicoIDCRMOBJETO.AsInteger,
                                                      sqlAux.FieldByName('IDCRMPLANOMANUTENCAO').AsInteger);

         dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);
         if ItemJaExistente then
           Application.MessageBox('Atenção, existe(m) item(ns) deste Plano já lançado(s) na Ordem atual!', 'CRMi', MB_ICONWARNING);

         Application.MessageBox('Processo de lançamento de plano finalizado!', 'CRMi', MB_ICONINFORMATION);
         sqlAux.Close;
         sqlAux.Free;
       end;
    end
    else
    begin
      if ProdutoJaCadastrado then
      begin
        Application.MessageBox('Atenção, item já lançado na Ordem atual!', 'CRMi', MB_ICONWARNING);
        Exit;
      end;

      FieldByName('CUSTOMEDIO').AsFloat := fGetCustoMedioProduto(FieldByName('CODCOLIGADA').AsInteger, dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger, FieldByName('IDPRD').AsInteger, FieldByName('CODLOC').AsString);
      FieldByName('IDCRMPLANOMANUTENCAO').AsInteger := 0;
      Post;

      if not dmOrdemServico.cdsOSIndicador.Locate('CODCOLIGADA;IDCRMPLANOMANUTENCAO', VarArrayOf([fGetColigada, 0]), [loCaseInsensitive, loPartialKey]) then
        dmOrdemServico.insereIndicadorOrdemServico(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger,
                                                   dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger,
                                                   dmOrdemServico.cdsOrdemServicoIDCRMOBJETO.AsInteger,0);

      CodColigada := dmOrdemServico.cdsOSProdutoCodColigada.AsInteger;
      idOrdemServicoProduto := dmOrdemServico.cdsOsProdutoIDCRMORDEMSERVICOPRODUTO.ASINTEGER;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao incluir/editar registro')
      else
      begin
        dmOrdemServico.atualizaStatusServico(CodColigada, idOrdemServicoProduto);
        frmCadOrdemServicoProduto.Close;
        dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);
      end;

      dmOrdemServico.cdsCRMOsPrd.ApplyUpdates(0);

      dmOrdemServico.cdsOsFunc.ApplyUpdates(0);
    end;
  end;
end;

procedure TfrmCadOrdemServicoProduto.btnConfirmarParcelasClick(Sender: TObject);
begin
  with dmOrdemServico do
  begin
    if not (cdsOSParcelasFinan.IsEmpty) then
    begin
      cdsOSParcelasFinan.First;
      while not cdsOSParcelasFinan.eof do
      begin
        cdsOSParcelasFinan.Edit;
        cdsOSParcelasFinanSTATUS.AsInteger := 1;
        cdsOSParcelasFinan.Post;

        cdsOSParcelasFinan.Next;
      end;

      cdsOSParcelasFinan.ApplyUpdates(0);

      Application.MessageBox('Parcelas Salvas com Sucesso!', 'CRM', mb_ok + MB_ICONINFORMATION);
    end;
  end;
end;

procedure TfrmCadOrdemServicoProduto.btnConfirmarParcelasFolhaClick(
  Sender: TObject);
begin
  with dmOrdemServico do
  begin
    if not (cdsOSParcelasFolha.IsEmpty) then
    begin
      cdsOSParcelasFolha.First;
      while not cdsOSParcelasFolha.eof do
      begin
        cdsOSParcelasFolha.Edit;
        cdsOSParcelasFolhaSTATUS.AsInteger := 1;
        cdsOSParcelasFolha.Post;

        cdsOSParcelasFolha.Next;
      end;

      cdsOSParcelasFolha.ApplyUpdates(0);

      Application.MessageBox('Parcelas Salvas com Sucesso!', 'CRM', mb_ok + MB_ICONINFORMATION);
    end;
  end;
end;

procedure TfrmCadOrdemServicoProduto.btnExcluirFuncClick(Sender: TObject);
begin
  dmOrdemServico.cdsOsFunc.Delete;
end;

procedure TfrmCadOrdemServicoProduto.btnSalvarFuncClick(Sender: TObject);
begin
  with dmOrdemServico do
  begin
    if cdsOsFunc.State in ([dsEdit, dsInsert]) then
      cdsOsFunc.Post;
  end;
  pCadastroFunc.Visible := false;
  btGerarFolhaClick(nil);
end;

procedure TfrmCadOrdemServicoProduto.btnSimularParcelasClick(Sender: TObject);
begin
  if dmOrdemServico.cdsCRMOsPrdPARCFINANCEIRO.AsInteger = 0 then
  begin
    Application.MessageBox('O Número de Parcelas não foi informado!','CRM',mb_ok + MB_ICONWARNING);
    exit;
  end;

  if dmOrdemServico.cdsCRMOsPrdVENCFINANCEIRO.AsDateTime = 0 then
  begin
    Application.MessageBox('O Primeiro Vencimento não foi informado!','CRM',mb_ok + MB_ICONWARNING);
    exit;
  end;

  pSimularParcelas(1);
end;

procedure TfrmCadOrdemServicoProduto.btnSimularParcelasFolhaClick(
  Sender: TObject);
begin
  if dmOrdemServico.cdsCRMOSprdPARCFOLHA.AsInteger = 0 then
  begin
    Application.MessageBox('O Número de Parcelas não foi informado!','CRM',mb_ok + MB_ICONWARNING);
    exit;
  end;

  if dmOrdemServico.cdsCRMOSPrdVENCFOLHA.AsDateTime = 0 then
  begin
    Application.MessageBox('O Primeiro Vencimento não foi informado!','CRM',mb_ok + MB_ICONWARNING);
    exit;
  end;

  pSimularParcelas(2);
end;

procedure TfrmCadOrdemServicoProduto.btn_IDCRMOBJETOClick(Sender: TObject);
begin
  if Trim(dbedt_DESCRICAO.Text) = '' then
  begin
    Application.MessageBox('Favor informar o item!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  Application.CreateForm(TfrmVisaoSaldoEstoqueProduto, frmVisaoSaldoEstoqueProduto);

  with frmVisaoSaldoEstoqueProduto do
  begin
    p_Coligada := fGetColigada;
    p_Filial := dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger;
    p_IdPrd := dmOrdemServico.cdsOSProdutoIDPRD.AsInteger;
    p_LocalEstoque := '';
//    p_LocalEstoque := dmOrdemServico.cdsOSProdutoCODLOC.AsString;
  end;

  frmVisaoSaldoEstoqueProduto.ShowModal;
end;

procedure TfrmCadOrdemServicoProduto.dbedt_CODCFOExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsCRMOsPrd, 'FCFO','CODCFO',['CODCFO','CODCFONOME', 'CODCOLCFO'],
    ['CODCFO','NOME', 'CODCOLIGADA'],['Código','Nome', 'Cód. Coligada'],
    ' AND ATIVO =  1 AND PAGREC IN (2,3)', Sender, false, false);

  dbedt_CODCFO.Modified := false;
  dbedtcodcfo_nomefantasia.Modified := false;
end;

procedure TfrmCadOrdemServicoProduto.dbedt_CODCXAExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsCRMOsPrd, 'FCXA','CODCXA',['CODCXA','CODCXADESC', 'CODCOLCXA'],['CODCXA','DESCRICAO', 'CODCOLIGADA'],['Código','Descrição', 'Cód. Coligada'],
    ' AND CODCOLIGADA = ' + dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsString, Sender, false, false);

  dbedt_CODCXA.Modified := false;
  dbedtcodcxa_descricao.Modified := false;

end;

procedure TfrmCadOrdemServicoProduto.dbedt_CODIGOPRDExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    if Pesquisa(dmOrdemServico.cdsOSProduto, 'TPRD','CODIGOPRD',['CODIGOPRD','DESCRICAOPRODUTO', 'IDPRD', 'CODTBORCAMENTO', 'CODCOLTBORCAMENTO'],
    ['CODIGOPRD','DESCRICAO', 'IDPRD', 'CODTBORCAMENTO', 'CODCOLTBORCAMENTO'],['Código','Descrição', 'ID', 'Cod. Natureza', ' '], 'AND INATIVO = 0', Sender, false, True) <> '' then
      dmOrdemServico.buscaUnidade;

  dbedt_CODIGOPRD.Modified := false;
  dbedt_DESCRICAO.Modified := false;

  pCarregaCondPgto;
end;

procedure TfrmCadOrdemServicoProduto.dbedt_CODLOCExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsOSProduto, 'TLOC','CODLOC',['CODLOC','NOMELOCALESTOQUE'],['CODLOC','NOME'],['Código','Nome'], ' AND CODFILIAL = ' + dmOrdemServico.cdsOrdemServicoCODFILIAL.AsString +
    ' AND CODLOC IN (SELECT CODLOC FROM TPRDLOC WHERE CODCOLIGADA = ' + dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsString + ' AND CODFILIAL = ' + dmOrdemServico.cdsOrdemServicoCODFILIAL.AsString + ' AND IDPRD = ' + dmOrdemServico.cdsOSProdutoIDPRD.AsString + ')', Sender, false, false);

  dbedt_CODLOC.Modified := false;
  dbedtLOCALESTOQUE_NOME.Modified := false;
end;

procedure TfrmCadOrdemServicoProduto.dbedt_CODTBORCAMENTOExit(
  Sender: TObject);
begin

  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsCRMOsPrd, 'TTBORCAMENTO','CODTBORCAMENTO',['CODTBORCAMENTO','CODTBORCAMENTODESC', 'CODCOLTBORCAMENTO'],
   ['CODTBORCAMENTO','DESCRICAO', 'CODCOLIGADA'],['Código','Nome', 'Coligada'], 'AND INATIVO = 0', Sender, false, True);

  dbedt_CODTBORCAMENTO.Modified := false;
  dbedtCODTBORCAMENTO_DESCRICAO.Modified := false;

end;

procedure TfrmCadOrdemServicoProduto.db(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsCRMOsPrd, 'FTB1','CODTB1FLX',['CODTB1FLX','CODTB1FLXDESC'],['CODTB1FLX','DESCRICAO'],['Código','Descrição'],
    ' AND CODCOLIGADA = ' + dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsString, Sender, false, false);

  dbedt_CODTB1FLX.Modified := false;
  dbedtcodtb1flx_descricao.Modified := false;
end;

procedure TfrmCadOrdemServicoProduto.dbedt_CHAPAExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsOSFunc, 'PFUNC','CHAPA',['CODCOLIGADA','CHAPA', 'NOME'],
    ['CODCOLIGADA','CHAPA', 'NOME'],['Coligada','Chapa', 'Nome'], 'AND CODSITUACAO <> ''D'' ', Sender, false, True);

  dbedt_CHAPA.Modified := false;
  dbedtPFUNC_NOME.Modified := false;
end;

procedure TfrmCadOrdemServicoProduto.dbedt_IDCRMPLANOMANUTENCAOExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsOSProduto, 'CRMPLANOMANUTENCAO','IDCRMPLANOMANUTENCAO',['IDCRMPLANOMANUTENCAO','DESCRICAOPLANOMANUTENCAO'],['IDCRMPLANOMANUTENCAO','DESCRICAO'],['Código','Descrição'],
    ' AND IDCRMTIPOOBJETO = ' + SQLExecuteRetornoString('SELECT IDCRMTIPOOBJETO FROM CRMOBJETO WHERE ((CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger) + ') OR (CODCOLIGADA = 0)) AND IDCRMOBJETO = ' + IntToStr(dmOrdemServico.cdsOrdemServicoIDCRMOBJETO.AsInteger), 'IDCRMTIPOOBJETO') +
    ' AND IDCRMMODELOOBJETO = ' + SQLExecuteRetornoString('SELECT IDCRMMODELOOBJETO FROM CRMOBJETO WHERE ((CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger) + ') OR (CODCOLIGADA = 0)) AND IDCRMOBJETO = ' + IntToStr(dmOrdemServico.cdsOrdemServicoIDCRMOBJETO.AsInteger), 'IDCRMMODELOOBJETO') +
    ' AND NVL(CODUND, '' '') <> '' '' AND CODFILIAL = ' + dmOrdemServico.cdsOrdemServicoCODFILIAL.AsString, Sender, false, false);

  dbedt_IDCRMPLANOMANUTENCAO.Modified := false;
  dbedtPLANO_DESCRICAO.Modified := false;
end;

procedure TfrmCadOrdemServicoProduto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmOrdemServico do
  begin
    cdsOSProduto.Close;
    sqlOSProduto.Params[0].AsInteger := fGetColigada;
    sqlOSProduto.Params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
    cdsOSProduto.Open;
  end;

  frmCadOrdemServicoProduto := Nil;
  Action := caFree;
end;

procedure TfrmCadOrdemServicoProduto.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

procedure TfrmCadOrdemServicoProduto.FormShow(Sender: TObject);
begin
  pcFinanceiro.TabIndex := 0;
  pcPrincipal.TabIndex := 0;

  VerificaStatus;
  BloqueiaComponentes;
  pCarregaCondPgto;

  with dmOrdemServico do
  begin
    cdsOsFunc.Close;
    sqlOsFunc.Params[0].AsInteger := cdsOrdemServicoCODCOLIGADA.AsInteger;
    sqlOsFunc.Params[1].AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
    sqlOsFunc.Params[2].AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
    cdsOsFunc.Open;
  end;

end;

function TfrmCadOrdemServicoProduto.fValidaCampos: Boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if rbProduto.Checked then
  begin
    if Trim(dbedt_CODIGOPRD.Text) = '' then
      Erro := Erro + 'Produto' + #13;

    if Trim(dbQtd.Text) = '' then
      Erro := Erro + 'Quantidade' + #13;

    // somente MULTAS
    //if Pos('MULTA',dmOrdemServico.cdsOrdemServicoCLASSE.AsString)>0 then
    if dmOrdemServico.cdsOrdemServicoDESCONTORH.AsInteger = 1 then
    begin

      if not dbchkSemDesconto.Checked then
      if dmOrdemServico.cdsOsFunc.Active then
      if dmOrdemServico.cdsOsFunc.RecordCount = 0 then
         Erro := 'Sem Desconto ou Apontar o Desconto para Funcionário';

      if not dbchkSemDesconto.Checked then
      if dmOrdemServico.cdsOsFunc.Active then
      if dmOrdemServico.cdsOsFuncSTATUS.AsInteger = 0 then
         Erro := 'Sem Desconto ou Apontar o Desconto para Funcionário';

    end;
    // cdsOsFuncSTATUS.AsInteger

  {  if Trim(dbedt_CODLOC.Text) = '' then
      Erro := Erro + 'Local Estoque' + #13;}
  end
  else
  begin
    if Trim(dbedt_IDCRMPLANOMANUTENCAO.Text) = '' then
      Erro := Erro + 'Plano Manutenção' + #13;
  end;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadOrdemServicoProduto.rbPlanoClick(Sender: TObject);
begin
  BloqueiaComponentes;
end;

procedure TfrmCadOrdemServicoProduto.rbProdutoClick(Sender: TObject);
begin
  BloqueiaComponentes;
end;

procedure TfrmCadOrdemServicoProduto.tsDadosFinanShow(Sender: TObject);
begin
if dbedt_CODCFO.CanFocus then
  dbedt_CODCFO.SetFocus;

  tsDadosFinan.Enabled := (dmOrdemServico.cdsOSProdutoSTATUSFINANCEIRO.AsString <> 'S');
end;

procedure TfrmCadOrdemServicoProduto.tsFinanceiroShow(Sender: TObject);
begin
  tsFinanceiro.Enabled := (dmOrdemServico.cdsOSProdutoSTATUSFINANCEIRO.AsString <> 'S');
end;

procedure TfrmCadOrdemServicoProduto.VerificaStatus;
begin
  if dmOrdemServico.cdsOSProduto.State = dsEdit then
  begin
    rbProduto.Checked;
    rbPlano.Enabled := False;
  end
  else
    rbPlano.Enabled := True;
end;

procedure TfrmCadOrdemServicoProduto.pCarregaCondPgto;

  procedure pGerarParcelasFinanceiras;
  var
    qAux2 : TSQLQuery;
  begin
    with dmOrdemServico do
    begin
      //buscamos as parcelas default do produto.
      qAux2 := TSQLQuery.Create(nil);
      qAux2.SQLConnection := dmPrincipal.Conn;
      qAux2.CommandText := ' SELECT * FROM CRMPARCELASFINAN '+
                           ' WHERE CODCOLPRD ='+ cdsOSProdutoCODCOLIGADA.AsString +
                           ' AND IDPRD ='+ cdsOSProdutoIDPRD.AsString;
      qAux2.Open;
      if not qAux2.IsEmpty  then
      begin
        qAux2.First;
        while not qAux2.Eof  do
        begin
          cdsOSParcelasFinan.Append;
          cdsOSParcelasFinanCODCOLIGADA.AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
          cdsOSParcelasFinanIDCRMORDEMSERVICOPRODUTO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
          cdsOSParcelasFinanIDCRMORDEMSERVICO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
          cdsOSParcelasFinanIDPARC.AsInteger := qAux2.FieldByName('IDPARC').AsInteger;
          cdsOSParcelasFinanPERCENTUAL.AsFloat := qAux2.FieldByName('PERCENTUAL').AsFloat;
          cdsOSParcelasFinanVENCIMENTO.AsDateTime := qAux2.FieldByName('VENCIMENTO').asDateTime;
          cdsOSParcelasFinanSTATUS.AsInteger := 0;
          cdsOSParcelasFinan.Post;

          qAux2.Next;
        end;
      end;
      qAux2.Free;
    end;
  end;

  procedure pGerarParcelasFolha;
  var
    qAux2 : TSQLQuery;
  begin
    with dmOrdemServico do
    begin
      //buscamos as parcelas default do produto.
      qAux2 := TSQLQuery.Create(nil);
      qAux2.SQLConnection := dmPrincipal.Conn;
      qAux2.CommandText := ' SELECT * FROM CRMPARCELASFOLHA '+
                           ' WHERE CODCOLPRD ='+ cdsOSProdutoCODCOLIGADA.AsString +
                           ' AND IDPRD ='+ cdsOSProdutoIDPRD.AsString;
      qAux2.Open;
      if not qAux2.IsEmpty  then
      begin
        qAux2.First;
        while not qAux2.Eof  do
        begin
          cdsOSParcelasFolha.Append;
          cdsOSParcelasFolhaCODCOLIGADA.AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
          cdsOSParcelasFolhaIDCRMORDEMSERVICOPRODUTO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
          cdsOSParcelasFolhaIDCRMORDEMSERVICO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
          cdsOSParcelasFolhaIDPARC.AsInteger := qAux2.FieldByName('IDPARC').AsInteger;
          cdsOSParcelasFolhaPERCENTUAL.AsFloat := qAux2.FieldByName('PERCENTUAL').AsFloat;
          cdsOSParcelasFolhaVENCIMENTO.AsDateTime := qAux2.FieldByName('VENCIMENTO').asDateTime;
          cdsOSParcelasFolhaSTATUS.AsInteger := 0;
          cdsOSParcelasFolha.Post;

          qAux2.Next;
        end;
      end;
      qAux2.Free;
    end;
  end;

var
  qAux : TSQLQuery;
begin
  with dmOrdemServico do
  begin
    pcPrincipal.Pages[1].TabVisible := false;
    pcFinanceiro.Pages[1].TabVisible := false;
    if cdsOSProdutoIDPRD.AsInteger > 0 then
    begin
      qAux := TSQLQuery.Create(nil);
      qAux.SQLConnection := dmPrincipal.Conn;

      // Verificamos se o produto informado possui integrações.
      qAux.CommandText := ' SELECT GERAFINANCEIRO, GERAFOLHA, PARCFINANCEIRO,    '+
                          ' PARCFOLHA, VENCFINANCEIRO, VENCFOLHA                 '+
                          ' FROM CRMPRODUTO                                      '+
                          ' WHERE CODCOLPRD = '+ cdsOSProdutoCODCOLIGADA.AsString +
                          ' AND IDPRD ='+ cdsOSProdutoIDPRD.AsString;
      qAux.Open;
      if not qAux.IsEmpty then
      begin
        pcPrincipal.Pages[1].TabVisible := True;
        // FINANCEIRO.
        if qAux.FieldByName('GERAFINANCEIRO').AsInteger = 1 then
        begin
          pcFinanceiro.Pages[0].TabVisible := true;

          //verificamos se já possui parcelas lançadas na o.s
          cdsOSParcelasFinan.Close;
          sqlOSParcelasFinan.Params[0].AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
          sqlOSParcelasFinan.Params[1].AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
          sqlOSParcelasFinan.Params[2].AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
          cdsOSParcelasFinan.Open;
          if cdsOSParcelasFinan.IsEmpty then
          begin
            pGerarParcelasFinanceiras; //caso não tenha buscamos do produto.
            cdsCRMOsPrdPARCFINANCEIRO.AsInteger := qAux.FieldByName('PARCFINANCEIRO').AsInteger;
            cdsCRMOsPrdVENCFINANCEIRO.AsDateTime := qAux.FieldByName('VENCFINANCEIRO').AsDateTime;
          end;

        end
        else
          pcFinanceiro.Pages[0].TabVisible := false;

        // FOLHA DE PAGAMENTO
        {if qAux.FieldByName('GERAFOLHA').AsInteger = 1 then
        begin
          pcFinanceiro.Pages[1].TabVisible := true;

          //verificamos se já possui parcelas lançadas na o.s
          cdsOSParcelasFolha.Close;
          sqlOSParcelasFolha.Params[0].AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
          sqlOSParcelasFolha.Params[1].AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
          sqlOSParcelasFolha.Params[2].AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
          cdsOSParcelasFolha.Open;

          if cdsOSParcelasFolha.IsEmpty then
          begin
            pGerarParcelasFolha; //caso não tenha buscamos do produto.
            cdsCRMOsPrdPARCFOLHA.AsInteger := qAux.FieldByName('PARCFOLHA').AsInteger;
            cdsCRMOsPrdVENCFOLHA.AsDateTime := qAux.FieldByName('VENCFOLHA').AsDateTime;
          end;
        end
        else
          pcFinanceiro.Pages[1].TabVisible := false;}
      end;
      qAux.Free;
    end;
  end;
end;

procedure TfrmCadOrdemServicoProduto.pSimularParcelas(Tipo : integer);
var
  percentual, soma : double;
  i : integer;
begin
  // FINANCEIRO
  if tipo = 1 then
  begin
    if dmOrdemServico.cdsCRMOsPrdPARCFINANCEIRO.AsInteger > 0 then
    begin
      if not dmOrdemServico.cdsOSParcelasFinan.IsEmpty then
      begin
        dmOrdemServico.cdsOSParcelasFinan.EmptyDataSet;
        with dmPrincipal do
        begin
          sqlAux1.Close;
          sqlAux1.CommandText := ' DELETE FROM CRMOSPARCELASFINAN '+
                                 ' WHERE CODCOLIGADA ='+ dmOrdemServico.cdsOSProdutoCODCOLIGADA.AsString +
                                 ' AND IDCRMORDEMSERVICOPRODUTO ='+ dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsString +
                                 ' AND IDCRMORDEMSERVICO = '+ dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICO.AsString;
          sqlAux1.ExecSQL(true);
        end;

      end;

      percentual := (100 / dmOrdemServico.cdsCRMOsPrdPARCFINANCEIRO.AsInteger);
      for i := 0 to Pred(dmOrdemServico.cdsCRMOsPrdPARCFINANCEIRO.AsInteger) do
      begin
        with dmOrdemServico do
        begin
          cdsOSParcelasFinan.Append;
          cdsOSParcelasFinanCODCOLIGADA.AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
          cdsOSParcelasFinanIDCRMORDEMSERVICOPRODUTO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
          cdsOSParcelasFinanIDCRMORDEMSERVICO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
          cdsOSParcelasFinanIDPARC.AsInteger := i + 1;
          cdsOSParcelasFinanPERCENTUAL.AsFloat := percentual;
          cdsOSParcelasFinanVENCIMENTO.AsDateTime := cdsCRMOsPrdVENCFINANCEIRO.AsDateTime;
          cdsOSParcelasFinanSTATUS.AsInteger := 0;
          if cdsOSProdutoVALOR.AsFloat > 0 then
            cdsOSParcelasFinanVALOR.AsFloat := (cdsOSProdutoVALOR.AsFloat * percentual)/100;
          cdsOSParcelasFinan.Post;
        end;
      end;

      // conferencia da diferença de centavos.
      soma := 0;
      with dmOrdemServico do
      begin
        cdsOSParcelasFinan.First;
        while not cdsOSParcelasFinan.Eof do
        begin
          soma := (Trunc(cdsOSParcelasFinanPERCENTUAL.AsFloat * 100) / 100)  + soma;
          cdsOSParcelasFinan.Next;
        end;

        cdsOSParcelasFinan.First;
        cdsOSParcelasFinan.Edit;
        cdsOSParcelasFinanPERCENTUAL.AsFloat := cdsOSParcelasFinanPERCENTUAL.AsFloat + (100 - soma);
        cdsOSParcelasFinan.Post;
      end;

    end;
  end;

  // FOLHA
  if tipo = 2 then
  begin
    dmOrdemServico.cdsOSParcelasFolha.Close;
    dmOrdemServico.sqlOSParcelasFolha.Params[0].AsInteger := dmOrdemServico.cdsOSProdutoCODCOLIGADA.AsInteger;
    dmOrdemServico.sqlOSParcelasFolha.Params[1].AsInteger := dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
    dmOrdemServico.sqlOSParcelasFolha.Params[2].AsInteger := dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
    dmOrdemServico.cdsOSParcelasFolha.Open;

    if dmOrdemServico.cdsCRMOSprdPARCFOLHA.AsInteger > 0 then
    begin
      if not dmOrdemServico.cdsOSParcelasFolha.IsEmpty then
      begin
        dmOrdemServico.cdsOSParcelasFolha.EmptyDataSet;
        with dmPrincipal do
        begin
          sqlAux1.Close;
          sqlAux1.CommandText := ' DELETE FROM CRMOSPARCELASFOLHA '+
                                 ' WHERE CODCOLIGADA ='+ dmOrdemServico.cdsOSProdutoCODCOLIGADA.AsString +
                                 ' AND IDCRMORDEMSERVICOPRODUTO ='+ dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsString +
                                 ' AND IDCRMORDEMSERVICO = '+ dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICO.AsString;
          sqlAux1.ExecSQL(true);
        end;

      end;

      percentual := (100 / dmOrdemServico.cdsCRMOSprdPARCFOLHA.AsInteger);
      for i := 0 to Pred(dmOrdemServico.cdsCRMOSprdPARCFOLHA.AsInteger) do
      begin
        with dmOrdemServico do
        begin
          cdsOSParcelasFolha.Append;
          cdsOSParcelasFolhaCODCOLIGADA.AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
          cdsOSParcelasFolhaIDCRMORDEMSERVICOPRODUTO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
          cdsOSParcelasFolhaIDCRMORDEMSERVICO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
          cdsOSParcelasFolhaIDPARC.AsInteger := i + 1;
          cdsOSParcelasFolhaPERCENTUAL.AsFloat := percentual;
          cdsOSParcelasFolhaVENCIMENTO.AsDateTime := cdsCRMOSprdVENCFOLHA.AsDateTime;
          cdsOSParcelasFolhaSTATUS.AsInteger := 0;
          cdsOSParcelasFolha.Post;
        end;
      end;

      // conferencia da diferença de centavos.
      soma := 0;
      with dmOrdemServico do
      begin
        cdsOSParcelasFolha.First;
        while not cdsOSParcelasFolha.Eof do
        begin
          soma := (Trunc(cdsOSParcelasFolhaPERCENTUAL.AsFloat * 100) / 100)  + soma;
          cdsOSParcelasFolha.Next;
        end;

        cdsOSParcelasFolha.First;
        cdsOSParcelasFolha.Edit;
        cdsOSParcelasFolhaPERCENTUAL.AsFloat := cdsOSParcelasFolhaPERCENTUAL.AsFloat + (100 - soma);
        cdsOSParcelasFolha.Post;
      end;

    end;
  end;

end;

end.
