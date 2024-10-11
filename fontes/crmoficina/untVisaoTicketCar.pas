unit untVisaoTicketCar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, dxGDIPlusClasses, JvExControls,
  JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Datasnap.DBClient, System.StrUtils, Data.SqlExpr, ComObj, System.Math,
  Vcl.Mask, Vcl.DBCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Data.FMTBcd, Datasnap.Provider;

type
  TfrmVisaoTicketCar = class(TfrmBase)
    pFundo: TPanel;
    pTopo: TPanel;
    GroupBox1: TGroupBox;
    edtCaminho: TEdit;
    btnAbrir: TJvXPButton;
    OpenDialog1: TOpenDialog;
    btnCarregar: TJvXPButton;
    cdsDados: TClientDataSet;
    cdsDadosKMATUAL: TIntegerField;
    cdsDadosQTDE: TFloatField;
    cdsDadosPLACA: TStringField;
    cdsDadosVALOR: TFloatField;
    cxGrid5: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    dtsDados: TDataSource;
    cdsDadosCOMBUSTIVEL: TStringField;
    btnFinalizar: TJvXPButton;
    cdsDadosDATATRANSACAO: TStringField;
    cdsDadosVALORUNIT: TFloatField;
    cdsDadosNUMNOTA: TIntegerField;
    cxGridDBTableView4DATATRANSACAO: TcxGridDBColumn;
    cxGridDBTableView4KMATUAL: TcxGridDBColumn;
    cxGridDBTableView4QTDE: TcxGridDBColumn;
    cxGridDBTableView4PLACA: TcxGridDBColumn;
    cxGridDBTableView4VALOR: TcxGridDBColumn;
    cxGridDBTableView4COMBUSTIVEL: TcxGridDBColumn;
    cxGridDBTableView4VALORUNIT: TcxGridDBColumn;
    cxGridDBTableView4NUMNOTA: TcxGridDBColumn;
    ProgressBar1: TProgressBar;
    cdsDadosCARTAORESERVA: TIntegerField;
    cxGridDBTableView4RATEADO: TcxGridDBColumn;
    Label1: TLabel;
    cdsRateio: TClientDataSet;
    cdsRateioIDCRMOBJETO: TIntegerField;
    cdsRateioQUANTIDADE: TFloatField;
    cdsRateioVALORTOTAL: TFloatField;
    pRateio: TJvCaptionPanel;
    Panel1: TPanel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    pRateioInserir: TPanel;
    cdsRateioDESCRICAO: TStringField;
    cdsRateioPREFIXO: TStringField;
    cdsRateioPLACA: TStringField;
    dtsRateio: TDataSource;
    cxGridDBTableView1QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView1VALORTOTAL: TcxGridDBColumn;
    cxGridDBTableView1DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1PREFIXO: TcxGridDBColumn;
    cxGridDBTableView1PLACA: TcxGridDBColumn;
    dbedt_IDCRMOBJETO: TDBEdit;
    dbedtObjetoOBJETO_DESCRICAO: TDBEdit;
    Label8: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    DBEdit_Qtde: TDBEdit;
    DBEdit_valor: TDBEdit;
    Label2: TLabel;
    Label3: TLabel;
    Panel3: TPanel;
    btInserir: TJvXPButton;
    btEditar: TJvXPButton;
    btExcluir: TJvXPButton;
    btSair: TJvXPButton;
    cdsDadosID: TIntegerField;
    cdsRateioID: TIntegerField;
    Label4: TLabel;
    DBEdit1: TDBEdit;
    Label6: TLabel;
    cdsDadosRATEADO: TIntegerField;
    edtRestante: TEdit;
    cdsDadosEXISTEPLACA: TIntegerField;
    cxGridDBTableView4EXISTEPLACA: TcxGridDBColumn;
    Label5: TLabel;
    rgTipo: TRadioGroup;
    sqlImportacao: TSQLDataSet;
    dspImportacao: TDataSetProvider;
    cdsImportacao: TClientDataSet;
    dtsImportacao: TDataSource;
    sqlImportacaoCODCOLIGADA: TFMTBCDField;
    sqlImportacaoIDCRMIMPORTACAO: TFMTBCDField;
    sqlImportacaoDATAIMPORTACAO: TSQLTimeStampField;
    sqlImportacaoUSUARIOIMPORTACAO: TWideStringField;
    cdsImportacaoCODCOLIGADA: TFMTBCDField;
    cdsImportacaoIDCRMIMPORTACAO: TFMTBCDField;
    cdsImportacaoDATAIMPORTACAO: TSQLTimeStampField;
    cdsImportacaoUSUARIOIMPORTACAO: TWideStringField;
    btnEstornar: TJvXPButton;
    procedure btnAbrirClick(Sender: TObject);
    procedure btnCarregarClick(Sender: TObject);
    procedure btnFinalizarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGridDBTableView4CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure dbedt_IDCRMOBJETOExit(Sender: TObject);
    procedure cxGridDBTableView4CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btInserirClick(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cdsRateioAfterInsert(DataSet: TDataSet);
    procedure btSairClick(Sender: TObject);
    procedure cdsImportacaoAfterInsert(DataSet: TDataSet);
    procedure btnEstornarClick(Sender: TObject);
  private
    { Private declarations }
    Dados : TStringList;
    procedure atualizaIndicadorUso(idCrmObjeto, kmAtual : integer);
    function retornaObjeto(placa : String) : integer;
    function verificaPlacas:boolean;

    procedure ticketCar;
    procedure goodCard;

    function removeNumeros(Const Texto : String) : String;
  public
    { Public declarations }
  end;

var
  frmVisaoTicketCar: TfrmVisaoTicketCar;

implementation

uses udmPrincipal, untFuncoes, untPrincipal, untVisaoImportacoes;

{$R *.dfm}

procedure TfrmVisaoTicketCar.atualizaIndicadorUso(idCrmObjeto, kmAtual : integer);
var
  sqlAux : TSQLQuery;
  IdCrmObjetoIndicadorUso : integer;
  tipo : String;
begin
  //primeiro vericamos se o objeto já possui indicador.
  if kmAtual > 0 then
  begin
    sqlAux := TSQLQuery.Create(nil);
    sqlAux.SQLConnection := dmPrincipal.Conn;
    sqlAux.Close;
    sqlAux.CommandText := ' SELECT IDCRMOBJETOINDICADORUSO '+
                          ' FROM CRMOBJETOINDICADORUSO     '+
                          ' WHERE IDCRMINDICADORUSO = 1    '+
                          ' AND CODCOLIGADA ='+ IntToStr(fGetColigada) +
                          ' AND IDCRMOBJETO ='+ IntToStr(idCrmObjeto);
    sqlAux.Open;
    if not sqlAux.IsEmpty then
    begin
      pExec(' UPDATE CRMOBJETOINDICADORUSO SET POSICAOATUALINDICADORUSO ='+ IntToStr(kmAtual) +
            ' WHERE CODCOLIGADA = '+ IntToStr(fGetColigada) +
            ' AND IDCRMOBJETOINDICADORUSO ='+ sqlAux.FieldByName('IDCRMOBJETOINDICADORUSO').AsString );
    end
    else
    begin
      if rgTipo.ItemIndex = 0 then
        tipo := 'TICKET CAR'
      else
        tipo := 'GOOD CARD';

      pExec('INSERT INTO CRMOBJETOINDICADORUSO ( IDCRMOBJETOINDICADORUSO, '+
                                               ' CODCOLIGADA,             '+
                                               ' IDCRMOBJETO,             '+
                                               ' IDCRMINDICADORUSO,       '+
                                               ' DESCRICAO,               '+
                                               ' ATIVO,                   '+
                                               ' USUARIOCRIACAO,          '+
                                               ' DATACRIACAO,             '+
                                               ' POSICAOATUALINDICADORUSO) VALUES ( '+
                                               IntToStr(GeraCodigo('IDCRMOBJETOINDICADORUSO', fGetColigada)) +', '+
                                               IntToStr(fGetColigada) +', '+
                                               IntToStr(idCrmObjeto) +', 1, '+
                                               QuotedStr(tipo) +', '+
                                               QuotedStr('S') +', '+
                                               QuotedStr(fGetNomeUsuario) +', '+
                                              {DATACRIACAO}'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY', Now)) + ',''DD/MM/YYYY''), ' +
                                               IntToStr(kmAtual) +' )');
    end;
    sqlAux.Free;
  end;
end;

procedure TfrmVisaoTicketCar.btEditarClick(Sender: TObject);
begin
  cdsRateio.Edit;
  pRateio.Visible := true;
  if dbedt_IDCRMOBJETO.CanFocus then
    dbedt_IDCRMOBJETO.SetFocus;
end;

procedure TfrmVisaoTicketCar.btExcluirClick(Sender: TObject);
var
  AIndex : integer;
  AValue: variant;
begin
  cdsRateio.Delete;
  pRateio.Visible := true;

  AIndex := cxGridDBTableView1.DataController.Summary.FooterSummaryItems.IndexOfItemLink(cxGridDBTableView1VALORTOTAL);
  AValue :=  cxGridDBTableView1.DataController.Summary.FooterSummaryValues[AIndex];
  if AValue = null then
    edtRestante.Text := FormatFloat('##,###,###0.00', cdsDadosVALOR.AsFloat - 0)
  else
    edtRestante.Text := FormatFloat('##,###,###0.00', cdsDadosVALOR.AsFloat - AValue);
end;

procedure TfrmVisaoTicketCar.btInserirClick(Sender: TObject);
begin
  cdsRateio.Append;
  pRateioInserir.Visible := true;
  if dbedtObjetoOBJETO_DESCRICAO.CanFocus then
    dbedtObjetoOBJETO_DESCRICAO.SetFocus;
end;

procedure TfrmVisaoTicketCar.btnAbrirClick(Sender: TObject);
begin
  if OpenDialog1.Execute then
    edtCaminho.Text := OpenDialog1.FileName;
end;

procedure TfrmVisaoTicketCar.btnCancelarClick(Sender: TObject);
begin
  cdsRateio.Cancel;
  pRateio.Visible := false;
  pRateioInserir.Visible := false;
end;

procedure TfrmVisaoTicketCar.btnCarregarClick(Sender: TObject);
var
  arq: TextFile; { declarando a variável "arq" do tipo arquivo texto }
  linha: string;
  Valores: TStringList;
  i, x: Integer;
begin
  cdsDados.Close;
  cdsDados.Open;

  Dados := TStringList.Create;

  // Associa a variável do programa "arq" ao arquivo externo
  AssignFile(arq, edtCaminho.Text);

  {$I-}         // desativa a diretiva de Input
  Reset(arq);   // [ 3 ] Abre o arquivo texto para leitura
  {$I+}         // ativa a diretiva de Input

  if (IOResult <> 0) // verifica o resultado da operação de abertura
  then
    exit
  else
  begin
    // verifica se o ponteiro de arquivo atingiu a marca de final de arquivo
    while (not eof(arq)) do
    begin
      readln(arq, linha); // [ 6 ] Lê uma linha do arquivo
      if linha <> '' then
        Dados.Add(linha)
    end;

    CloseFile(arq); // [ 8 ] Fecha o arquivo texto aberto
  end;

  //após isso iremos dividir a string em uma array;
  ProgressBar1.Visible := true;
  ProgressBar1.Position := 0;
  ProgressBar1.Max := Dados.Count;

  if rgTipo.ItemIndex = 0 then
    ticketcar
  else goodCard;


  Dados.Free;

  ProgressBar1.Visible := false;

  cdsDados.First;
end;

procedure TfrmVisaoTicketCar.btnConfirmarClick(Sender: TObject);
var
  AIndex : integer;
  AValue: variant;
begin
  if cdsRateioIDCRMOBJETO.AsInteger = 0 then
  begin
    Application.MessageBox(PChar('Objeto não informado!'), 'CRMi', MB_ICONWARNING);
    exit;
  end;

  if cdsRateioQUANTIDADE.AsFloat = 0 then
  begin
    Application.MessageBox(PChar('Quantidade não informada!'), 'CRMi', MB_ICONWARNING);
    exit;
  end;

  if cdsRateioVALORTOTAL.AsFloat = 0 then
  begin
    Application.MessageBox(PChar('Valor não informadado'), 'CRMi', MB_ICONWARNING);
    exit;
  end;

  if  (cdsRateioVALORTOTAL.AsCurrency > StrToCurr(StringReplace(edtRestante.Text, '.', '', [rfReplaceAll, rfIgnoreCase]))) then
  begin
    Application.MessageBox(PChar('Valor informado é maior que o valor restante!'), 'CRMi', MB_ICONWARNING);
    exit;
  end;

  if (cdsRateio.State in [dsEdit, dsInsert]) then
  begin
    cdsRateio.Post;
    pRateioInserir.Visible := false;
  end;

  AIndex := cxGridDBTableView1.DataController.Summary.FooterSummaryItems.IndexOfItemLink(cxGridDBTableView1VALORTOTAL);
  AValue :=  cxGridDBTableView1.DataController.Summary.FooterSummaryValues[AIndex];

  edtRestante.Text := FormatFloat('##,###,###0.00', cdsDadosVALOR.AsFloat - AValue)
end;

procedure TfrmVisaoTicketCar.btnEstornarClick(Sender: TObject);
begin
  Application.CreateForm(TfrmVisaoImportacoes, frmVisaoImportacoes);
  frmVisaoImportacoes.Show;
end;

procedure TfrmVisaoTicketCar.btnFinalizarClick(Sender: TObject);

  function retornaCombustivel(combustivel : String): integer;
  var
    sqlAux : TSQLQuery;
  begin
    sqlAux := TSQLQuery.Create(nil);
    sqlAux.SQLConnection := dmPrincipal.Conn;
    sqlAux.Close;
    sqlAux.CommandText := ' SELECT IDCRMCOMBUSTIVEL '+
                          ' FROM CRMCOMBUSTIVEL     '+
                          ' WHERE CODCOLIGADA = 0   '+
                          ' AND TRIM(DESCRICAO) = UPPER('+QuotedStr(combustivel)+')';
    sqlAux.Open;
    if not sqlAux.IsEmpty then
      result := sqlAux.FieldByName('IDCRMCOMBUSTIVEL').AsInteger
    else
      result := 0;
    sqlAux.Free;
  end;

  function retornaKmAtual(idcrmObjeto : integer):double;
  var
    sqlAux : TSQLQuery;
  begin
    sqlAux := TSQLQuery.Create(nil);
    sqlAux.SQLConnection := dmPrincipal.Conn;
    sqlAux.Close;
    sqlAux.CommandText := ' SELECT POSICAOATUALINDICADORUSO '+
                          ' FROM CRMOBJETOINDICADORUSO      '+
                          ' WHERE IDCRMINDICADORUSO = 1     '+
                          ' AND CODCOLIGADA ='+ IntToStr(fGetColigada) +
                          ' AND IDCRMOBJETO ='+ IntToStr(idcrmObjeto);
    sqlAux.Open;
    if not sqlAux.IsEmpty then
      result := sqlAux.FieldByName('POSICAOATUALINDICADORUSO').AsFloat
    else
      result := 0;
  
    sqlAux.Free;
  end;  

  procedure AlimentaCombustivel(placa : String; Qtde, ValorTotal : Double; idImportacao : integer);
  var
    idcrmAbastecimento, idcrmObjeto, idcrmCombustivel : integer;
    posicaoInicial, media, diferenca : Double;
    numeroDocumento : String;
    sqlAux : TSQLQuery;
  begin
    idcrmObjeto := retornaObjeto(placa);
    if idcrmObjeto > 0 then
    begin
      idcrmCombustivel := retornaCombustivel(cdsDadosCOMBUSTIVEL.AsString);
      if idcrmCombustivel > 0 then
      begin
        posicaoInicial := retornaKmAtual(idcrmObjeto);
        media := (cdsDadosKMATUAL.AsInteger - posicaoInicial);
        if media > 0 then
          media := media/Qtde;
        idcrmAbastecimento := GeraCodigo('IDCRMABASTECIMENTO', fGetColigada);

        if rgTipo.ItemIndex = 0 then
          numeroDocumento := 'TICKETCAR-'+ IntToStr(idcrmAbastecimento)
        else
          numeroDocumento := 'GOODCARD-'+ IntToStr(idcrmAbastecimento);

        pExec(' INSERT INTO CRMABASTECIMENTO (CODCOLIGADA,                  '+
                                            ' IDCRMABASTECIMENTO,           '+
                                            ' DATA,                         '+
                                            ' NUMERODOCUMENTO,              '+
                                            ' IDCRMOBJETO,                  '+
                                            ' IDCRMCOMBUSTIVEL,             '+
                                            ' PRECOUNITARIO,                '+
                                            ' QUANTIDADE,                   '+
                                            ' VALORTOTAL,                   '+
                                            ' DATACRIACAO,                  '+
                                            ' USUARIOCRIACAO,               '+
                                            ' NUMERONOTA,                   '+
                                            ' IDCRMINDICADORUSO1,           '+
                                            ' POSICAOINICIALINDICADORUSO1,  '+
                                            ' POSICAOATUALINDICADORUSO1,    '+
                                            ' IDCRMIMPORTACAO,              '+
                                            ' MEDIAINDICADORUSO1 ) VALUES ( '+
                               {CODCOLIGADA}IntToStr(fGetColigada) +', '+
                        {IDCRMABASTECIMENTO}IntToStr(idcrmAbastecimento) +', '+
                                      {DATA}'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY', cdsDadosDATATRANSACAO.AsDateTime)) + ',''DD/MM/YYYY''), ' +
                           {NUMERODOCUMENTO}QuotedStr(numeroDocumento) +', '+
                               {IDCRMOBJETO}IntToStr(idcrmObjeto) +', '+
                          {IDCRMCOMBUSTIVEL}IntToStr(idcrmCombustivel) +', '+
                             {PRECOUNITARIO}StringReplace(cdsDadosVALORUNIT.AsString, ',', '.', [rfReplaceAll, rfIgnoreCase] ) +', '+
                                {QUANTIDADE}StringReplace(FloatToStr(Qtde), ',', '.', [rfReplaceAll, rfIgnoreCase] ) +', '+
                                {VALORTOTAL}StringReplace(FloatToStr(ValorTotal), ',', '.', [rfReplaceAll, rfIgnoreCase] ) +', '+
                               {DATACRIACAO}'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY', Now)) + ',''DD/MM/YYYY''), ' +
                            {USUARIOCRIACAO}QuotedStr(fGetNomeUsuario) +', '+
                                {NUMERONOTA}IntToStr(cdsDadosNUMNOTA.AsInteger) +', '+
                        {IDCRMINDICADORUSO1}'1, '+
               {POSICAOINICIALINDICADORUSO1}FloatToStr(posicaoInicial) +', '+
                 {POSICAOATUALINDICADORUSO1}cdsDadosKMATUAL.AsString +', '+
                            {IDCRMIMPORACAO}IntToStr(idImportacao) +', '+
                        {MEDIAINDICADORUSO1}StringReplace(FloatToStr(media), ',', '.',[rfReplaceAll,rfIgnoreCase]) +') ');


        //APÓS ABASTECER IREMOS ATUALIZAR OS INDICADORES DO PNEU.
        CriaQuery(sqlAux);
        sqlAux.CommandText := ' SELECT IDCRMPNEU   '+
                              ' FROM CRMPNEU       '+
                              ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                              ' AND IDCRMOBJETO ='+ IntToStr(idcrmObjeto) +
                              ' AND NVL(ESTEPEATIVO,0) = 0 ';
        sqlAux.Open;
        if not sqlAux.IsEmpty then
        begin
          sqlAux.First;
          diferenca := cdsDadosKMATUAL.AsFloat - posicaoInicial;
          while not sqlAux.Eof do
          begin
            pExec(' INSERT INTO CRMPNEUINDICADOR (CODCOLIGADA, '+
                  ' IDCRMPNEU, '+
                  ' IDCRMPNEUINDICADOR, '+
                  ' IDCRMIMPORTACAO, '+
                  ' KM) VALUES (' +
                  IntToStr(fGetColigada) +', '+
                  sqlAux.FieldByName('IDCRMPNEU').AsString +', '+
                  IntToStr(GeraCodigo('IDCRMPNEUINDICADOR', fGetColigada))+', '+
                  intToStr(idImportacao) +', '+
                  FloatToStr(diferenca) +')' );

            sqlAux.Next;
          end;
        end;
        sqlAux.Free;


      end
      else
        ShowMessage('Combustivel Invalido:' + cdsDadosCOMBUSTIVEL.AsString);
    end
    else
      ShowMessage('Objeto Não encontrado:' + placa);
  end;

var
  idTarifa, idImportacao : integer;
begin
  //vamos alimentar a tabela CRMABASTECIMENTO.
  if not verificaPlacas then
  begin
    if (Application.MessageBox('Existem veículos não cadastrados no sistema, deseja continuar ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
      exit;
  end;

  cdsDados.Last;
  ProgressBar1.Visible := true;
  ProgressBar1.Position := 0;
  ProgressBar1.Max := cdsDados.RecordCount;
  if not cdsDados.IsEmpty then
  begin
    cdsDados.First;

    // VAMOS ALIMENTAR A TABELA DE IMPORTAÇÃO.
    cdsImportacao.Close;
    cdsImportacao.Open;

    cdsImportacao.Append;
    idImportacao := cdsImportacaoIDCRMIMPORTACAO.AsInteger;
    cdsImportacao.Post;
    cdsImportacao.ApplyUpdates(0);

    while not cdsDados.Eof do
    begin
      if (cdsDadosEXISTEPLACA.AsInteger = 1) then
      begin

        if cdsDadosCOMBUSTIVEL.AsString <> 'Cartão Ativo' then
        begin
          if (cdsDadosKMATUAL.AsString <> '') and (cdsDadosQTDE.AsFloat > 0) then
          begin
            if cdsDadosCARTAORESERVA.AsInteger = 1 then
            begin
              cdsRateio.Filter := 'ID ='+ cdsDadosID.AsString;
              cdsRateio.Filtered := true;
              cdsRateio.First;
              while not cdsRateio.Eof do
              begin
                AlimentaCombustivel(cdsRateioPLACA.AsString,
                                    cdsRateioQUANTIDADE.AsFloat,
                                    cdsRateioVALORTOTAL.AsFloat,
                                    idImportacao);
                cdsRateio.Next;
              end;
            end
            else
            begin
              AlimentaCombustivel(cdsDadosPLACA.AsString,
                                  cdsDadosQTDE.AsFloat,
                                  cdsDadosVALOR.AsFloat,
                                  idImportacao);

              atualizaIndicadorUso(retornaObjeto(cdsDadosPLACA.AsString), cdsDadosKMATUAL.AsInteger);
            end;
          end;
        end
        else
        begin
          idTarifa := GeraCodigo('IDCRMABASTECIMENTO', fGetColigada);

          pExec(' INSERT INTO CRMTARIFAS(CODCOLIGADA,         '+
                '                        IDTARIFA,            '+
                '                        DATATRANSACAO,       '+
                '                        VALOR,               '+
                '                        TIPOTARIFA,          '+
                '                        IDCRMIMPORTACAO,     '+
                '                        NUMERONOTA) VALUES ( '+
                                         IntToStr(fGetColigada) +', '+
                                         IntToStr(idTarifa) +', '+
                  {DATA}'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY', cdsDadosDATATRANSACAO.AsDateTime)) + ',''DD/MM/YYYY''), ' +
                  {VALORTOTAL}StringReplace(cdsDadosVALOR.AsString, ',', '.', [rfReplaceAll, rfIgnoreCase] ) +', '+
                  {TIPOTARIFA}QuotedStr(cdsDadosCOMBUSTIVEL.AsString) +', '+
                  {IDCRMIMPORTACAO} IntToStr(idImportacao) +', '+
                  {NUMERONOTA}IntToStr(cdsDadosNUMNOTA.AsInteger) +')');


        end;//cartão ativo

      end;

      ProgressBar1.Position := ProgressBar1.Position + 1;

      cdsDados.Next;
    end;

  end;
  cdsDados.Close;

  ProgressBar1.Position := 0;
  ProgressBar1.Visible := false;

  Application.MessageBox('Integração Concluída com Sucesso!','CRMi', MB_OK);
end;

procedure TfrmVisaoTicketCar.btSairClick(Sender: TObject);
begin
  if StrToFloat(edtRestante.text) = 0 then
  begin
    pRateio.Visible := false;
    Application.MessageBox('Rateio Concluído com Sucesso!','CRMi', MB_OK);
    cdsDados.Edit;
    cdsDadosRATEADO.AsInteger := 1;
    cdsDados.Post;
  end
  else
    pRateio.Visible := false;
end;

procedure TfrmVisaoTicketCar.cdsImportacaoAfterInsert(DataSet: TDataSet);
begin
  cdsImportacaoCODCOLIGADA.AsInteger := fGetColigada;
  cdsImportacaoIDCRMIMPORTACAO.AsInteger := GeraCodigo('IDCRMIMPORTACAO', fGetColigada);
  cdsImportacaoDATAIMPORTACAO.AsDateTime := Now;
  cdsImportacaoUSUARIOIMPORTACAO.AsString := fGetNomeUsuario;
end;

procedure TfrmVisaoTicketCar.cdsRateioAfterInsert(DataSet: TDataSet);
begin
  cdsRateioID.AsInteger := cdsDadosID.AsInteger;
end;

procedure TfrmVisaoTicketCar.cxGridDBTableView4CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  AIndex : integer;
  AValue: variant;
begin
  if (cdsDadosCARTAORESERVA.AsInteger = 1) and (cdsDadosRATEADO.AsInteger = 0) then
  begin
    pRateio.Visible := true;
    cdsRateio.Filter :='ID ='+ cdsDadosID.AsString;
    cdsRateio.Filtered := true;

    AIndex := cxGridDBTableView1.DataController.Summary.FooterSummaryItems.IndexOfItemLink(cxGridDBTableView1VALORTOTAL);
    AValue :=  cxGridDBTableView1.DataController.Summary.FooterSummaryValues[AIndex];

    if AValue = null then
      edtRestante.Text := FormatFloat('##,###,###0.00', cdsDadosVALOR.AsFloat - 0)
    else
      edtRestante.Text := FormatFloat('##,###,###0.00', cdsDadosVALOR.AsFloat - AValue);
  end;
end;

procedure TfrmVisaoTicketCar.cxGridDBTableView4CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  //variavel do tipo de dado que você vai comparar
  Codigo, existePlaca: Integer;
begin

  if not AViewInfo.Selected then
  begin
    //a variavel recebe o valor da linha e da coluna
    Codigo := VarAsType( cxGridDBTableView4.ViewData.Records[AViewInfo.GridRecord.Index].Values[ cxGridDBTableView4RATEADO.Index], varInteger );
    existePlaca := VarAsType( cxGridDBTableView4.ViewData.Records[AViewInfo.GridRecord.Index].Values[ cxGridDBTableView4EXISTEPLACA.Index], varInteger );

    // eh feito o teste para verificar se o valor da variavel satisfaz a condição
    if codigo = 0 then
    //aqui eh alterada a cor da fonte da linha em que o cursor do grid esta posicionado
      ACanvas.Font.Color := clRed;

    if existePlaca = 0 then
      ACanvas.Brush.Color := clYellow;

  end;
end;

procedure TfrmVisaoTicketCar.dbedt_IDCRMOBJETOExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(cdsRateio, 'CRMOBJETO','IDCRMOBJETO',['IDCRMOBJETO','DESCRICAO', 'PREFIXO', 'PLACA'],
                                                  ['IDCRMOBJETO','DESCRICAO','PREFIXO', 'PLACA'],
                                                  ['Código','Descrição', 'Prefixo','Placa'],
                                                  '  ', Sender, false, True);
  end;
end;

procedure TfrmVisaoTicketCar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmVisaoTicketCar := nil;
  action := caFree;
end;

procedure TfrmVisaoTicketCar.FormCreate(Sender: TObject);
begin
  inherited;
  cdsDados.CreateDataSet;
  cdsRateio.CreateDataSet;
  cdsRateio.Close;
  cdsRateio.Open;
end;

procedure TfrmVisaoTicketCar.FormShow(Sender: TObject);
begin
  if frmPrincipal.ribMenu.ShowTabGroups  then
    frmPrincipal.ribMenu.ShowTabGroups := False
end;

procedure TfrmVisaoTicketCar.goodCard;
var
  i : integer;
  transacao : TDateTime;
  numNota : String;
begin
  if InputQuery ('CRMi', 'Informe o nº da Nota: ', numNota) then
  begin
    for i := 0 to Dados.Count -1 do
    begin
     application.ProcessMessages;
     if (Copy(SplitString(Dados[i], ';')[0], 0, 5) <> 'RELAT') and
        (SplitString(Dados[i], ';')[0] <> 'VEÃ'#$008D'CULO') then
     begin
       if (Length(SplitString(Dados[i], ';')[0]) = 7) then
       begin
         cdsDados.Append;
         cdsDadosID.AsInteger := i;

         if SplitString(Dados[i], ';')[0] <> '' then
           cdsDadosPLACA.AsString := Copy(SplitString(Dados[i], ';')[0], 0, 3) +'-'+ Copy(SplitString(Dados[i], ';')[0], 4, 4);

         if SplitString(Dados[i], ';')[8] <> '' then
         begin
           transacao := StrToDateTime(SplitString(Dados[i], ';')[8]);
           cdsDadosDATATRANSACAO.AsString := FormatDateTime('dd/mm/yyyy hh:mm:ss', transacao);
         end;

         if StringReplace(
         StringReplace(
         StringReplace(SplitString(Dados[i], ';')[16], '.', '', [rfReplaceAll, rfIgnoreCase]),
         ',', '', [rfReplaceAll, rfIgnoreCase]), '-', '', [rfReplaceAll, rfIgnoreCase]) <> '' then
         cdsDadosKMATUAL.AsInteger := StrToInt(StringReplace(
         StringReplace(
         StringReplace(SplitString(Dados[i], ';')[16], '.', '', [rfReplaceAll, rfIgnoreCase]),
         ',', '', [rfReplaceAll, rfIgnoreCase]), '-', '', [rfReplaceAll, rfIgnoreCase]));

         if StringReplace(SplitString(Dados[i], ';')[25], '-', '', [rfReplaceAll, rfIgnoreCase]) <> '' then
           cdsDadosQTDE.AsFloat := StrToFloat(StringReplace (SplitString(Dados[i], ';')[25], '-', '', [rfReplaceAll, rfIgnoreCase]));

         if StringReplace(StringReplace(
           SplitString(Dados[i], ';')[23],'.', '', [rfReplaceAll, rfIgnoreCase] ), '-', '', [rfReplaceAll, rfIgnoreCase]) <> '' then
           cdsDadosVALOR.AsFloat := StrToFloat(StringReplace(StringReplace(
           SplitString(Dados[i], ';')[23],'.', '', [rfReplaceAll, rfIgnoreCase] ), '-', '', [rfReplaceAll, rfIgnoreCase]));

         if SplitString(Dados[i], ';')[21] <> '' then
           cdsDadosCOMBUSTIVEL.AsString := SplitString(Dados[i], ';')[21];

         if (cdsDadosQTDE.AsFloat > 0) and (cdsDadosVALOR.AsFloat > 0) then
            cdsDadosVALORUNIT.AsFloat := cdsDadosVALOR.AsFloat / cdsDadosQTDE.AsFloat;

         if (numNota <> '') then
           cdsDadosNUMNOTA.AsInteger := strToInt(numNota);

         if Copy(cdsDadosPLACA.AsString,0, 3) = 'AAA' then
         begin
           cdsDadosCARTAORESERVA.AsInteger := 1;
           cdsDadosRATEADO.AsInteger := 0;
           cdsDadosEXISTEPLACA.AsInteger := 1;
         end
         else
         begin
           //tratamento para as tarifas.
           if cdsDadosPLACA.AsString <> '' then
           begin
             if retornaObjeto(cdsDadosPLACA.AsString) > 0 then
               cdsDadosEXISTEPLACA.AsInteger := 1
             else
               cdsDadosEXISTEPLACA.AsInteger := 0;
           end
           else
             cdsDadosEXISTEPLACA.AsInteger := 1;

           cdsDadosCARTAORESERVA.AsInteger := 0;
           cdsDadosRATEADO.AsInteger := 1;
         end;

         cdsDados.Post;

         ProgressBar1.Position := ProgressBar1.Position + 1;
      end;
     end;
    end;
  end;
end;

function TfrmVisaoTicketCar.removeNumeros(const Texto: String): String;
var
  I: integer;
  S: string;
begin
  //
  // Remove numeros de uma string deixando apenas letras
  //
  S := '';
  for I := 1 To Length(Texto) Do
  begin
    if (Texto[I] in ['A'..'Z'])  then
    begin
      S := S + Copy(Texto, I, 1);
    end;
  end;

  result := S;
end;

function TfrmVisaoTicketCar.retornaObjeto(placa : String) : integer;
var
  sqlAux : TSQLQuery;
begin
  if placa <> '' then
  begin
    sqlAux := TSQLQuery.Create(nil);
    sqlAux.SQLConnection := dmPrincipal.Conn;
    sqlAux.Close;
    sqlAux.CommandText := ' SELECT IDCRMOBJETO '+
                          ' FROM CRMOBJETO     '+
                          ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                          ' AND PLACA = '+ QuotedStr(placa);
    sqlAux.Open;
    if not sqlAux.IsEmpty then
      result := sqlAux.FieldByName('IDCRMOBJETO').AsInteger
    else
      result := 0;
    sqlAux.Free;
  end
  else
    result := 0;
end;

procedure TfrmVisaoTicketCar.ticketCar;
var
  i : integer;
  transacao : TDateTime;
begin
  for i := 0 to Dados.Count -1 do
  begin
   if SplitString(Dados[i], ';')[0]= 'Sierra Guinchos' then
   begin
     cdsDados.Append;
     cdsDadosID.AsInteger := i;

     transacao := StrToDateTime(SplitString(Dados[i], ';')[12]);
     cdsDadosDATATRANSACAO.AsString := FormatDateTime('dd/mm/yyyy hh:mm:ss', transacao);

     if SplitString(Dados[i], ';')[19] <> '' then
     cdsDadosKMATUAL.AsInteger := StrToInt(SplitString(Dados[i], ';')[19]);

     if SplitString(Dados[i], ';')[17] <> '' then
       cdsDadosQTDE.AsFloat := StrToFloat(SplitString(Dados[i], ';')[17]);

     if SplitString(Dados[i], ';')[10] <> '' then
       cdsDadosPLACA.AsString := SplitString(Dados[i], ';')[10];

     if SplitString(Dados[i], ';')[18] <> '' then
       cdsDadosVALOR.AsFloat := StrToFloat(SplitString(Dados[i], ';')[18]);

     if SplitString(Dados[i], ';')[16] <> '' then
       cdsDadosCOMBUSTIVEL.AsString := SplitString(Dados[i], ';')[16];

     if (cdsDadosQTDE.AsFloat > 0) and (cdsDadosVALOR.AsFloat > 0) then
        cdsDadosVALORUNIT.AsFloat := cdsDadosVALOR.AsFloat / cdsDadosQTDE.AsFloat;

     if SplitString(Dados[i], ';')[4] <> '' then
       cdsDadosNUMNOTA.AsInteger := StrToInt(SplitString(Dados[i], ';')[4]);

     if Copy(cdsDadosPLACA.AsString,0, 3) = 'AAA' then
     begin
       cdsDadosCARTAORESERVA.AsInteger := 1;
       cdsDadosRATEADO.AsInteger := 0;
       cdsDadosEXISTEPLACA.AsInteger := 1;
     end
     else
     begin
       //tratamento para as tarifas.
       if cdsDadosPLACA.AsString <> '' then
       begin
         if retornaObjeto(cdsDadosPLACA.AsString) > 0 then
           cdsDadosEXISTEPLACA.AsInteger := 1
         else
           cdsDadosEXISTEPLACA.AsInteger := 0;
       end
       else
         cdsDadosEXISTEPLACA.AsInteger := 1;

       cdsDadosCARTAORESERVA.AsInteger := 0;
       cdsDadosRATEADO.AsInteger := 1;
     end;

     cdsDados.Post;

     ProgressBar1.Position := ProgressBar1.Position + 1;
   end;
  end;
end;

function TfrmVisaoTicketCar.verificaPlacas: boolean;
begin
  cdsDados.DisableControls;
  cdsDados.First;
  result := true;
  while not cdsDados.Eof do
  begin
    if cdsDadosEXISTEPLACA.AsInteger = 0 then
    begin
      result := false;
      cdsDados.EnableControls;
      exit;
    end;

    cdsDados.Next;
  end;
  cdsDados.EnableControls;
end;

end.
