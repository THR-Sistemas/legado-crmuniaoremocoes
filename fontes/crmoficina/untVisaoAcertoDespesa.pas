unit untVisaoAcertoDespesa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, Data.SqlExpr,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  Vcl.ExtCtrls, cxImageComboBox, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxNavigator, cxContainer, cxImage,
  Vcl.ImgList;

type
  TfrmVisaoAcertoDespesa = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMACERTODESPESA: TcxGridDBColumn;
    cxGrid1DBTableView1DATASOLICITACAO: TcxGridDBColumn;
    cxGrid1DBTableView1SALDOCONTACAIXA: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEUSUARIO: TcxGridDBColumn;
    cxGrid1DBTableView1FILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1MOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    Panel4: TPanel;
    GroupBox1: TGroupBox;
    cxImage1: TcxImage;
    cxImage2: TcxImage;
    cxImage3: TcxImage;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    btnAnalisar: TJvXPButton;
    cxImageList1: TcxImageList;
    btnAprovar: TJvXPButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnAnalisarClick(Sender: TObject);
    procedure btnAprovarClick(Sender: TObject);
  private
    { Private declarations }
    function InserirFinanceiro:boolean;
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
  frmVisaoAcertoDespesa: TfrmVisaoAcertoDespesa;

implementation

{$R *.dfm}

uses udmAcertoDespesa, untCadAcertoDespesa, untFuncoes, untPrincipal, uFLAN, udmPrincipal,
     uFLANRATCCU;

procedure TfrmVisaoAcertoDespesa.btnAnalisarClick(Sender: TObject);
var
  chv, i: integer;
begin
  if (Application.MessageBox('Deseja Realmente Analisar o(s) Acerto(s) selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes) then
  begin
    if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
    begin
      Application.MessageBox('Não Existem Registros Selecionados.', 'CRMi', MB_ICONWARNING or MB_OK);
      Exit;
    end;

    for i:= 0 to cxGrid1DBTableView1.DataController.GetSelectedCount -1 do
    begin
      cxGrid1DBTableView1.DataController.GetSelectedRowIndex(0);

      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDCRMACERTODESPESA.Index];
      dmAcertoDespesa.cdsAcertoDespesa.Locate('IDCRMACERTODESPESA', chv,[]);

      if dmAcertoDespesa.cdsAcertoDespesaSTATUS.AsString = 'A' then
      begin
        pExec(' UPDATE CRMACERTODESPESA SET STATUS = ''C''  '+
              ' WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
              ' AND IDCRMACERTODESPESA ='+ intToStr(chv) );
      end;
    end;
  end;
  pRefresh;
end;

procedure TfrmVisaoAcertoDespesa.btnAprovarClick(Sender: TObject);
var
  chv, i: integer;
begin
  if (Application.MessageBox('Deseja Realmente Aprovar o(s) Acerto(s) selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes) then
  begin
    if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
    begin
      Application.MessageBox('Não Existem Registros Selecionados.', 'CRMi', MB_ICONWARNING or MB_OK);
      Exit;
    end;

    for i:= 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDCRMACERTODESPESA.Index];
      dmAcertoDespesa.cdsAcertoDespesa.Locate('IDCRMACERTODESPESA', chv,[]);

      if dmAcertoDespesa.cdsAcertoDespesaSTATUS.AsString = 'C' then
      begin
        if InserirFinanceiro then
        begin
          pExec(' UPDATE CRMACERTODESPESA SET STATUS = ''F''  '+
                ' WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
                ' AND IDCRMACERTODESPESA ='+ intToStr(chv) );

          Application.MessageBox('Acerto de Despesa aprovado com sucesso!', 'CRMi', MB_ICONINFORMATION or MB_OK);
        end;
      end;
    end;
  end;
  pRefresh;
end;

procedure TfrmVisaoAcertoDespesa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadAcertoDespesa <> nil then
    frmCadAcertoDespesa.Close;

  frmVisaoAcertoDespesa := nil;
  FreeAndNil(dmAcertoDespesa);
end;

procedure TfrmVisaoAcertoDespesa.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmAcertoDespesa, dmAcertoDespesa);
  cdsPad := dmAcertoDespesa.cdsAcertoDespesa;
  sqlPad := dmAcertoDespesa.sqlAcertoDespesa;
  Tabela := 'CRMACERTODESPESA';
end;

procedure TfrmVisaoAcertoDespesa.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmAcertoDespesa.cdsAcertoDespesa.Open;
end;

function TfrmVisaoAcertoDespesa.InserirFinanceiro : boolean;
var
  Flan : TFlan;
  FlanRatCcu : TFlanRatCcu;
  sqlAux : TSQLQuery;
begin
  result := false;
  Flan := TFLAN.Create;
  sqlAux := TSQLQuery.Create(nil);
  sqlAux.SQLConnection := dmPrincipal.Conn;

  with dmAcertoDespesa do
  begin
    cdsAcertoDespesaItem.Close;
    sqlAcertoDespesaItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    sqlAcertoDespesaItem.ParamByName('IDCRMACERTODESPESA').AsInteger := cdsAcertoDespesaIDCRMACERTODESPESA.AsInteger;
    cdsAcertoDespesaItem.Open;

    cdsAcertoDespesaItem.First;
    while not cdsAcertoDespesaItem.Eof do
    begin
      if (cdsAcertoDespesaItemTIPODOCUMENTO.AsString <> 'NFE')then
      begin
        Flan.Idlan := GeraCodigoRM('IDLAN', 'F',fGetColigada);
        Flan.Codtdo := 'PAGTO';
        Flan.NumeroDocumento := 'ACD-'+ cdsAcertoDespesaItemIDCRMACERTODESPESA.AsString +'/'+ cdsAcertoDespesaItemSEQ.AsString;
        flan.Usuario := fGetNomeUsuario;
        flan.UsuarioCriacao := fGetNomeUsuario;
        flan.Pagrec := 2;
        flan.StatusLan := 0;
        flan.Nfoudup := 0;
        flan.Historico := 'ACERTO DE DESPESA GERADO PELO CRMi:'+ cdsAcertoDespesaItemTIPODESPESA.AsString;
        flan.DataCriacao := date;
        flan.DataEmissao := cdsAcertoDespesaItemDATADESPESA.AsDateTime;
        flan.DataVencimento := cdsAcertoDespesaItemDATADESPESA.AsDateTime;
        flan.DataPrevBaixa := cdsAcertoDespesaItemDATADESPESA.AsDateTime;
        flan.ValorOriginal := cdsAcertoDespesaItemVALORTOTAL.AsFloat;
        flan.valorServico := 0;
        flan.ValorJuros := 0;
        flan.ValorDesconto := 0;
        flan.SerieDocumento := '@@@';
        flan.CodFilial := cdsAcertoDespesaCODFILIAL.AsString;
        flan.Codtb1flx := cdsAcertoDespesaItemCODTB1FLX.AsString;
        flan.Tipocontabillan := 2;
        flan.CodMoeValorOriginal := 'R$';
        flan.InssEmOutraEmpresa := 0;
        flan.Reutilizacao := 0;
        flan.CodAplicacao := 'F';
        flan.BaixaAutorizada := 1;
        flan.LibAutorizada := 0;
        flan.NumBloqueios := 0;

        //Buscando dados relacionados no RM FCFO
        sqlAux.Close;
        sqlAux.SQL.Clear;
        sqlAux.SQL.Add(' SELECT CODCFO, CODCXA, CODCOLCXA, CODCOLCFO               '+
                       ' FROM FCFODEF                                              '+
                       ' WHERE CODCOLIGADA ='+ cdsAcertoDespesaCODCOLIGADA.AsString +
                       ' AND CODFILIAL ='+ cdsAcertoDespesaCODFILIAL.AsString       );
        sqlAux.Open;
        if not sqlAux.IsEmpty then
        begin
          flan.Codcolcfo := sqlAux.FieldByName('CODCOLCFO').AsInteger;
          flan.Codcfo := sqlAux.FieldByName('CODCFO').AsString;
          flan.Codcolcxa := sqlAux.FieldByName('CODCOLCXA').AsInteger;
          flan.Codcxa := sqlAux.FieldByName('CODCXA').AsString;
        end
        else
        begin
          Application.MessageBox(' Favor Preencher Defaults/Cliente Fornecedor no Cadastro de Clientes e Fornecedores em Anexo.'+
                                 ' O Campo Filial e Conta Caixa devem estar preenchidos!', 'CRMi', MB_ICONWARNING or MB_OK);
          exit;
        end;

        // rotina para Centro de custo, se for mais de 1 informado iremos alimentar a tabela de RATEIO.
        cdsAcertoItemCC.Close;
        sqlAcertoItemCC.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
        sqlAcertoItemCC.ParamByName('IDCRMACERTODESPESA').AsInteger := cdsAcertoDespesaIDCRMACERTODESPESA.AsInteger;
        sqlAcertoItemCC.ParamByName('SEQ').AsInteger := cdsAcertoDespesaItemSEQ.AsInteger;
        cdsAcertoItemCC.Open;
        cdsAcertoItemCC.Last;

        if cdsAcertoItemCC.RecordCount = 1 then
          flan.Codccusto := cdsAcertoItemCCCODCCUSTO.AsString;

        if flan.InsertDespesa then
        begin
          result := true;
          cdsAcertoDespesaItem.Edit;
          cdsAcertoDespesaItemIDLAN.AsInteger := flan.Idlan;
          cdsAcertoDespesaItem.Post;
          cdsAcertoDespesaItem.ApplyUpdates(0);

          //if cdsAcertoItemCC.RecordCount > 1 then
          //begin
            FlanRatCcu := TFlanRatCcu.Create;
            cdsAcertoItemCC.First;
            while not cdsAcertoItemCC.Eof do
            begin
              flanratccu.Conexao := dmPrincipal.Conn;
              FlanRatCcu.Codcoligada := cdsAcertoItemCCCODCOLIGADA.AsInteger;
              FlanRatCcu.Idlan := Flan.Idlan;
              FlanRatCcu.CodCcusto := cdsAcertoItemCCCODCCUSTO.AsString;
              FlanRatCcu.CodNatFinanceira := cdsAcertoDespesaItemCODTBORCAMENTO.AsString;
              FlanRatCcu.CodColNatFinanceira := cdsAcertoDespesaItemCODCOLTBORCAMENTO.AsInteger;
              FlanRatCcu.Valor := cdsAcertoItemCCVALOR.AsFloat;
              FlanRatCcu.Historico := '';
              FlanRatCcu.IdRatccu := GeraCodigoRM('IDRATCCU', 'F',fGetColigada);

              FlanRatCcu.Percentual := ((cdsAcertoDespesaItemVALORTOTAL.AsFloat - cdsAcertoItemCCVALOR.AsFloat)/
                                       cdsAcertoDespesaItemVALORTOTAL.AsFloat)*100;
              FlanRatCcu.Inserir;

              cdsAcertoItemCC.Next;
            end;
            flanRatCCu.Free;

          //end;

        end
        else
        begin
          Application.MessageBox('Erro ao gerar lançamento financeiro.', 'CRMi', MB_ICONERROR or MB_OK);
          exit;
        end;
      end
      else
        result := true;
      cdsAcertoDespesaItem.Next;
    end;
  end;
  sqlAux.free;

end;

procedure TfrmVisaoAcertoDespesa.pAbrirTela;
begin
  if frmCadAcertoDespesa <> nil then
    frmCadAcertoDespesa.Show
  else
  begin
    Application.CreateForm(TfrmCadAcertoDespesa, frmCadAcertoDespesa);
    frmCadAcertoDespesa.Show;
  end;
end;

procedure TfrmVisaoAcertoDespesa.pEditar;
begin
  inherited;

  if (dmAcertoDespesa.cdsAcertoDespesa.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmAcertoDespesa.cdsAcertoDespesa.State <> dsBrowse then
    frmCadAcertoDespesa.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoAcertoDespesa.pExcluir;
var
  txt :string;
begin
  inherited;
  if dmAcertoDespesa.cdsAcertoDespesaSTATUS.AsString = 'A'  then
  begin
    with dmAcertoDespesa.cdsAcertoDespesa do
    begin
      Try

        txt := ' DELETE FROM CRMACERTOITEMCC ' +
               '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+
               '    AND IDCRMACERTODESPESA = ' + dmAcertoDespesa.cdsAcertoDespesaIDCRMACERTODESPESA.AsString;
        pExec(txt);

        txt := ' DELETE FROM CRMACERTODESPESAITEM ' +
               '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+
               '    AND IDCRMACERTODESPESA = ' + dmAcertoDespesa.cdsAcertoDespesaIDCRMACERTODESPESA.AsString;
        pExec(txt);

        txt := ' DELETE FROM CRMACERTODESPESA ' +
               '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+
               '    AND IDCRMACERTODESPESA = ' + dmAcertoDespesa.cdsAcertoDespesaIDCRMACERTODESPESA.AsString;
        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
    end;
  end;
end;

procedure TfrmVisaoAcertoDespesa.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoAcertoDespesa.pRefresh;
var
  chv, todos :Integer;
  sql : String;
begin
  inherited;

  chv := -1;

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := 'SELECT NVL(VISUALIZAACERTOS,0)VISUALIZAACERTOS FROM CRMUSUARIO '+
                           ' WHERE IDCRMUSUARIO ='+IntToStr(fGetUsuario);
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
      todos := sqlAux1.FieldByName('VISUALIZAACERTOS').AsInteger;
  end;

  sql := ' SELECT A.*, B.NOME NOMEUSUARIO, C.NOMEFANTASIA FILIAL, D.DESCRICAO MOTIVO '+
         ' FROM CRMACERTODESPESA A '+
         ' INNER JOIN CRMUSUARIO B ON A.IDCRMUSUARIOSOLICITANTE = B.IDCRMUSUARIO '+
         ' INNER JOIN GFILIAL C ON C.CODCOLIGADA = A.CODCOLFILIAL '+
         '                      AND C.CODFILIAL = A.CODFILIAL '+
         ' INNER JOIN CRMMOTIVO D ON D.CODCOLIGADA = A.CODCOLIGADA '+
         '                        AND D.IDCRMMOTIVO = A.IDCRMMOTIVO '+
         ' WHERE A.CODCOLIGADA = :PCOLIGADA ';
  if todos = 0 then
    sql := sql + ' AND (A.IDCRMUSUARIOSOLICITANTE ='+ IntToStr(fGetUsuario) +')';

  dmAcertoDespesa.sqlAcertoDespesa.CommandText := sql;

  with dmAcertoDespesa.cdsAcertoDespesa do
  begin
    if Active then
      chv := FieldByName('IDCRMACERTODESPESA').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMACERTODESPESA', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoAcertoDespesa.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02902.Enabled;
  btnEditar.Enabled := frmprincipal.A02903.Enabled;
  btnExcluir.Enabled := frmprincipal.A02904.Enabled;
  Panel1.Enabled := frmprincipal.A02901.Enabled;
  btnAnalisar.Enabled := frmPrincipal.A02906.Enabled;
  btnAprovar.Enabled := frmPrincipal.A02907.Enabled;
end;

end.
