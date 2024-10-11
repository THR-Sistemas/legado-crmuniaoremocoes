unit untCadMan;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, JvExComCtrls,
  JvDBTreeView, Data.SqlExpr, System.StrUtils, ComObj,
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
  dxSkinXmas2008Blue, cxNavigator;

type
  TfrmCadMan = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    dbID: TDBEdit;
    dbDESCRICAO: TDBEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    dtDataEncerramento: TJvDBDateTimePicker;
    Label5: TLabel;
    Label3: TLabel;
    JvDBDateTimePicker1: TJvDBDateTimePicker;
    Label4: TLabel;
    JvDBDateTimePicker2: TJvDBDateTimePicker;
    JvDBDateTimePicker3: TJvDBDateTimePicker;
    Label8: TLabel;
    btInserir: TJvXPButton;
    btEditar: TJvXPButton;
    btExcluir: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1KMPRIMEIRO: TcxGridDBColumn;
    cxGrid1DBTableView1KMSEGUNDO: TcxGridDBColumn;
    cxGrid1DBTableView1KMDIFERENCA: TcxGridDBColumn;
    cxGrid1DBTableView1VALORCOEFICIENTE: TcxGridDBColumn;
    btnCalcular: TJvXPButton;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    btnImportar: TJvXPButton;
    OpenDialog1: TOpenDialog;
    btnLimpar: TJvXPButton;
    btnExportar: TJvXPButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
    procedure btInserirClick(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure btnCalcularClick(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnExportarClick(Sender: TObject);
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
  frmCadMan: TfrmCadMan;

implementation

{$R *.dfm}

uses untPrincipal, udmMan, udmPrincipal, untFuncoes, untCadManObjeto;

{ TfrmCadMan }

procedure TfrmCadMan.btEditarClick(Sender: TObject);
begin
  inherited;

  if (dmMan.cdsManObjeto.IsEmpty) then
    Exit;

  if not (dmMan.cdsManObjeto.State in [dsInsert, dsEdit]) then
    dmMan.cdsManObjeto.Edit;

  if frmCadManObjeto <> nil then
    frmCadManObjeto.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadManObjeto, frmCadManObjeto);
    frmCadManObjeto.ShowModal;
  end;

  if dmMan.cdsManObjeto.State <> dsBrowse then
    dmMan.cdsManObjeto.Cancel;

end;

procedure TfrmCadMan.btExcluirClick(Sender: TObject);
var
  txt :string;
begin
  inherited;


  if (dmMan.cdsManObjeto.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmMan.cdsManObjeto do
  begin
    try
      txt := ' DELETE FROM CRMMANOBJETO ' +
             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+
             '    AND IDCRMMANOBJETO = ' + dmMan.cdsManObjetoIDCRMMANOBJETO.AsString;
      pExec(txt);

      dmMan.dtsManDataChange(Nil, Nil);
    except
    end;
  end;
end;

procedure TfrmCadMan.btInserirClick(Sender: TObject);
begin
  inherited;

  dmMan.cdsManObjeto.Insert;

  if frmCadManObjeto <> nil then
    frmCadManObjeto.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadManObjeto, frmCadManObjeto);
    frmCadManObjeto.ShowModal;
  end;

end;

procedure TfrmCadMan.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadMan.btnCalcularClick(Sender: TObject);
var
  sqlAux : TSQLQuery;
  coeficiente : double;

  function BuscaKm(DataInicial, DataFinal : TDateTime; idcrmobjeto : integer) : double;
  begin
    sqlAux.Close;
    sqlAux.SQL.Clear;
    sqlAux.CommandText := ' SELECT X.*                                                    '+
                          ' FROM (                                                        '+
                          '  SELECT A.POSICAOATUALINDICADORUSO1                           '+
                          '  FROM CRMABASTECIMENTO A                                      '+
                          '  WHERE A.CODCOLIGADA ='+ IntToStr(fGetColigada)                +
                          '  AND A.IDCRMOBJETO ='+ IntToStr(idcrmobjeto)                   +
                          '  AND A.DATA BETWEEN TO_DATE('+ QuotedStr(DateToStr(DataInicial)) +', ''dd/mm/yyyy'')  '+
                          '                 AND TO_DATE('+ QuotedStr(DateToStr(DataFinal)) +', ''dd/mm/yyyy'')    '+
                          '  ORDER BY A.DATA DESC, A.POSICAOATUALINDICADORUSO1 DESC     '+
                          ' ) X                                                           '+
                          ' WHERE ROWNUM = 1                                              ';
    sqlAux.Open;
    if not sqlAux.IsEmpty then
      result := sqlAux.FieldByName('POSICAOATUALINDICADORUSO1').AsFloat
    else
      result := 0;
  end;

  function BuscaCoeficiente(idcrmobjeto : integer; km : double) : double;
  begin
    sqlAux.Close;
    sqlAux.SQL.Clear;
    sqlAux.CommandText := ' SELECT A.COEFICIENTE                                                            '+
                          '  FROM CRMCOEFICIENTEITENS A                                                     '+
                          '  WHERE A.CODCOLIGADA = '+ intToStr(fGetColigada) +' AND A.IDCRMCOEFICIENTE IN ( '+
                          '    SELECT B.IDCRMCOEFICIENTE                                                    '+
                          '    FROM CRMOBJETO A                                                             '+
                          '    INNER JOIN CRMCOEFICIENTE B ON A.CODCOLIGADA = B.CODCOLIGADA                 '+
                          '                              AND A.IDCRMMODELOOBJETO = B.IDCRMMODELOOBJETO      '+
                          '    WHERE A.CODCOLIGADA = '+ intToStr(fGetColigada) +' AND A.IDCRMOBJETO ='+ intToStr(idcrmobjeto) +
                          '   ) '+
                          '  AND '+ FloatToStr(km) +' BETWEEN A.KMINICIAL AND A.KMFINAL ';
    sqlAux.Open;
    if not sqlAux.IsEmpty then
      result := sqlAux.FieldByName('COEFICIENTE').AsFloat
    else
      result := 0;
  end;

begin
  if not dmMan.cdsManObjeto.IsEmpty then
  begin

    CriaQuery(sqlAux);
    dmMan.cdsManObjeto.First;
    while not dmMan.cdsManObjeto.Eof do
    begin

      dmMan.cdsManObjeto.Edit;
      dmMan.cdsManObjetoKMPRIMEIRO.AsFloat :=  BuscaKm(dmMan.cdsManDATAINICIALPRIMEIRO.AsDateTime,
                                                         dmMan.cdsManDATAFINALPRIMEIRO.AsDateTime,
                                                         dmMan.cdsManObjetoIDCRMOBJETO.AsInteger);

      dmMan.cdsManObjetoKMSEGUNDO.AsFloat :=  BuscaKm(dmMan.cdsManDATAINICIALSEGUNDO.AsDateTime,
                                                         dmMan.cdsManDATAFINALSEGUNDO.AsDateTime,
                                                         dmMan.cdsManObjetoIDCRMOBJETO.AsInteger);

      dmMan.cdsManObjetoKMDIFERENCA.AsFloat := dmMan.cdsManObjetoKMSEGUNDO.AsFloat - dmMan.cdsManObjetoKMPRIMEIRO.AsFloat;

      coeficiente := BuscaCoeficiente(dmMan.cdsManObjetoIDCRMOBJETO.AsInteger, dmMan.cdsManObjetoKMSEGUNDO.AsFloat);

      dmMan.cdsManObjetoCOEFICIENTE.AsFloat := coeficiente;

      if coeficiente > 0 then
        dmMan.cdsManObjetoVALORCOEFICIENTE.AsFloat := dmMan.cdsManObjetoKMDIFERENCA.AsFloat * coeficiente;

      dmMan.cdsManObjeto.Post;

      dmMan.cdsManObjeto.Next;
    end;

    if (dmMan.cdsManObjeto.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');

  end
  else
    Application.MessageBox(PChar('Atenção, nenhum objeto foi incluído'), 'CRMi', MB_ICONWARNING);
end;

procedure TfrmCadMan.btnEditarClick(Sender: TObject);
begin
  inherited;

  dbDESCRICAO.SetFocus;
end;

procedure TfrmCadMan.btnExportarClick(Sender: TObject);
var
  coluna, linha: integer;
  excel: OleVariant;
  valor: string;
  sqlAux : TSQLQuery;
begin
  try
    excel := CreateOleObject('Excel.Application');
    excel.visible := true;
    excel.Workbooks.add;
  except
    Application.MessageBox ('Versão do Ms-Excel Incompatível','Erro',MB_OK+MB_ICONEXCLAMATION);
  end;

  CriaQuery(sqlAux);
  sqlAux.CommandText := ' SELECT REPLACE( REPLACE( REPLACE(B.CGC, ''.'', ''''), ''/'', ''''), ''-'', ''''), '+
                        '        C.NUMCONTRATO, D.CHASSI,                                               '+
                        '        REPLACE(D.PLACA, ''-'', ''''), A.KMSEGUNDO                             '+
                        ' FROM CRMMANOBJETO A                                                           '+
                        '      INNER JOIN GCOLIGADA B ON A.CODCOLIGADA = B.CODCOLIGADA                  '+
                        '      INNER JOIN CRMMAN C ON C.CODCOLIGADA = A.CODCOLIGADA AND C.IDCRMMAN = A.IDCRMMAN '+
                        '      INNER JOIN CRMOBJETO D ON D.CODCOLIGADA = A.CODCOLIGADA AND D.IDCRMOBJETO = A.IDCRMOBJETO '+
                        ' WHERE A.CODCOLIGADA =' + IntToStr(fGetColigada) +
                        '       AND A.IDCRMMAN =' + dmMan.cdsManIDCRMMAN.AsString +
                        ' ORDER BY D.PLACA ';
  sqlAux.Open;
  if not sqlAux.IsEmpty then
  begin

    sqlAux.First;

    try
      for linha := 0 to sqlAux.RecordCount-1 do
        begin
            for coluna := 1 to sqlAux.FieldCount do // eliminei a coluna 0 da relação do Excel
            begin
                 valor:= sqlAux.Fields[coluna-1].AsString;
                 excel.cells [linha+2,coluna]:= valor;
            end;
            sqlAux.Next;
        end;

        for coluna:=1 to sqlAux.FieldCount do // eliminei a coluna 0 da relação do Excel
        begin
             valor:= sqlAux.Fields[coluna-1].DisplayLabel;
             excel.cells[1,coluna]:= valor;
        end;
        excel.columns.AutoFit; // esta linha é para fazer com que o Excel dimencione as células adequadamente.
        excel.SaveAs('C:\teste');
     except
          Application.MessageBox ('Aconteceu um erro desconhecido durante a conversão'+
          'da tabela para o Ms-Excel','Erro',MB_OK+MB_ICONEXCLAMATION);
     end;

  end;

end;

procedure TfrmCadMan.btnImportarClick(Sender: TObject);
var
  arq: TextFile; { declarando a variável "arq" do tipo arquivo texto }
  linha: string;
  Valores, Dados: TStringList;
  i, x: Integer;
  sqlAux : TSQLQuery;
begin
  if dmMan.cdsManObjeto.IsEmpty then
  begin
    // FUNÇÃO CRIADA PARA IMPORTAR OS OBJETOS DA PLANILHA DA MAN.
    if OpenDialog1.Execute then
    begin

      if OpenDialog1.FileName <> '' then
      begin

        Dados := TStringList.Create;
        // Associa a variável do programa "arq" ao arquivo externo
        AssignFile(arq, OpenDialog1.FileName);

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

        CriaQuery(sqlAux);
        for i := 0 to Dados.Count -1 do
        begin
          if i > 0 then
          begin

            sqlAux.Close;
            sqlAux.CommandText := ' SELECT IDCRMOBJETO, DESCRICAO DESCRICAOOBJETO, '+
                                  ' PREFIXO, PLACA, CODCCUSTO, CODFILIAL           '+
                                  ' FROM CRMOBJETO                                 '+
                                  ' WHERE CODCOLIGADA = '+ intToStr(fGetColigada)   +
                                  ' AND CHASSI = '+ QuotedStr(SplitString(Dados[i], ';')[2]);
            sqlAux.Open;
            if not sqlAux.IsEmpty then
            begin
              dmMan.cdsManObjeto.Append;
              dmMan.cdsManObjetoCODCOLIGADA.AsInteger := dmMan.cdsManCODCOLIGADA.AsInteger;
              dmMan.cdsManObjetoIDCRMMAN.AsInteger := dmMan.cdsManIDCRMMAN.AsInteger;
              dmMan.cdsManObjetoIDCRMMANOBJETO.AsInteger := GeraCodigo('IDCRMMAN');
              dmMan.cdsManObjetoIDCRMOBJETO.AsInteger := sqlAux.FieldByName('IDCRMOBJETO').AsInteger;
              dmMan.cdsManObjetoDESCRICAOOBJETO.AsString := sqlAux.FieldByName('DESCRICAOOBJETO').AsString;
              dmMan.cdsManObjetoPREFIXO.AsString := sqlAux.FieldByName('PREFIXO').AsString;
              dmMan.cdsManObjetoPLACA.AsString := sqlAux.FieldByName('PLACA').AsString;
              dmMan.cdsManObjetoCODCCUSTO.AsString := sqlAux.FieldByName('CODCCUSTO').AsString;
              dmMan.cdsManObjetoCODFILIAL.AsString := sqlAux.FieldByName('CODFILIAL').AsString;
              dmMan.cdsManObjeto.Post;
            end;
          end;
        end;

        dmMan.cdsManObjeto.ApplyUpdates(0);

        sqlAux.Free;

        Dados.Free;

      end;

    end;
  end
  else
    Application.MessageBox(PChar('Nenhum objeto deve estar incluído antes da importação.'), 'CRMi', MB_ICONWARNING);

end;

procedure TfrmCadMan.btnLimparClick(Sender: TObject);
var
  txt :string;
begin
  inherited;
  if (dmMan.cdsManObjeto.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmMan.cdsManObjeto do
  begin
    try
      txt := ' DELETE FROM CRMMANOBJETO ' +
             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+
             '    AND IDCRMMAN = ' + dmMan.cdsManIDCRMMAN.AsString;
      pExec(txt);

      dmMan.dtsManDataChange(Nil, Nil);
    except
    end;
  end;
end;

procedure TfrmCadMan.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadMan := nil;
end;

procedure TfrmCadMan.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmMan.cdsMan;
end;

procedure TfrmCadMan.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

  dbDESCRICAO.SetFocus;
end;

function TfrmCadMan.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbDESCRICAO.Text) = '' then
    Erro := Erro + 'Nome' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;

end;

procedure TfrmCadMan.pCancelar;
begin
  inherited;

  with dmMan.cdsMan do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadMan.pEditar;
begin
  inherited;

  with dmMan.cdsMan do
    if (FieldByName('IDCRMMAN').AsString <> '') then
      Edit;
end;

procedure TfrmCadMan.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmMan.cdsMan do
    if (FieldByName('IDCRMMAN').AsString <> '') then
    begin
      Try
        txt := ' delete ' + ' from CRMMAN ' + ' where CODCOLIGADA = ' +
          inttostr(fGetColigada) + ' ' + ' and IDCRMMAN = ' +
          QuotedStr(dmMan.cdsMan.FieldByName('IDCRMMAN').AsString);
        pExec(txt);
        btnAtualizarClick(Nil);
      Except
      End;
     
    end;
end;

function TfrmCadMan.pGravar: boolean;
begin
  result := false;
  with dmMan.cdsMan do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadMan.pNovo;
begin
  inherited;

  with dmMan.cdsMan do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadMan.pRefresh;
var
  chv: String;
begin
  inherited;

  with dmMan.cdsMan do
  begin
    chv := FieldByName('IDCRMMAN').AsString;
    Close;
    Open;
    Locate('IDCRMMAN', chv, []);
  end;
end;

procedure TfrmCadMan.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A10702.Enabled;
  btnEditar.Enabled := frmprincipal.A10703.Enabled;
  btnExcluir.Enabled := frmprincipal.A10704.Enabled;
  btnConfirmar.Enabled := frmprincipal.A10701.Enabled;
end;

end.
