unit untCadAcertoDespesaItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db,
  Vcl.ComCtrls, JvExComCtrls, JvDateTimePicker, JvDBDateTimePicker, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, ShellAPI,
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
  cxNavigator, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid;

type
  TfrmCadAcertoDespesaItem = class(TForm)
    Panel2: TPanel;
    Label2: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    pnlTrabalho: TPanel;
    Label3: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    rgTipoDocumento: TDBRadioGroup;
    dbedt_IDCRMTIPODESPESA: TDBEdit;
    dtData: TJvDBDateTimePicker;
    dbValor: TDBEdit;
    dbedtTIPODESPESA_DESCRICAO: TDBEdit;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1CODCCUSTO: TcxGridDBColumn;
    cxGrid1DBTableView1CENTROCUSTO: TcxGridDBColumn;
    cxGrid1DBTableView1VALOR: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    dbedt_CODCCUSTO: TDBEdit;
    dbedtDESCRICAO_NOME: TDBEdit;
    btnAdicionar: TJvXPButton;
    btExcluir: TJvXPButton;
    Panel5: TPanel;
    btnAddAnexo: TJvXPButton;
    btnExcluirAnexo: TJvXPButton;
    btnAbrirAnexo: TJvXPButton;
    cxGrid5: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    OpenDialog1: TOpenDialog;
    cxGridDBTableView4IDCRMANEXO: TcxGridDBColumn;
    cxGridDBTableView4CAMINHO: TcxGridDBColumn;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbedt_IDCRMTIPODESPESAExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbedt_CODCCUSTOExit(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
    procedure btnAddAnexoClick(Sender: TObject);
    procedure btnExcluirAnexoClick(Sender: TObject);
    procedure btnAbrirAnexoClick(Sender: TObject);
    procedure TabSheet2Show(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function fValidaCampos: boolean;
  end;

var
  frmCadAcertoDespesaItem: TfrmCadAcertoDespesaItem;

implementation

{$R *.dfm}

uses udmAcertoDespesa, untFuncoes, udmPrincipal;

procedure TfrmCadAcertoDespesaItem.btExcluirClick(Sender: TObject);
begin
  with dmAcertoDespesa do
  begin
    if cdsAcertoItemCCCODCCUSTO.AsString <> '' then
    begin
      cdsAcertoItemCC.Delete;
      cdsAcertoItemCC.ApplyUpdates(0);
    end;
  end;

end;

procedure TfrmCadAcertoDespesaItem.btnAbrirAnexoClick(Sender: TObject);
var
  caminho : String;
begin
  caminho := dmAcertoDespesa.cdsAnexosCAMINHO.AsString;
  ShellExecute(Application.HANDLE, 'open', PChar(ExtractFilePath(caminho)),nil,nil,SW_SHOWNORMAL);
end;

procedure TfrmCadAcertoDespesaItem.btnAddAnexoClick(Sender: TObject);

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
    sqlAux1.CommandText := ' SELECT CAMINHOANEXODESPESA '+
                           ' FROM CRMPARAMETROS   '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada);
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      Destino := sqlAux1.FieldByName('CAMINHOANEXODESPESA').AsString;
      with dmAcertoDespesa do
      begin
        cdsAnexos.Append;
        if OpenDialog1.Execute then
        begin
          Origem := OpenDialog1.FileName;
          Pasta := Destino +'\'+ cdsAcertoDespesaIDCRMACERTODESPESA.AsString;
          Destino := Destino +'\'+ cdsAcertoDespesaIDCRMACERTODESPESA.AsString
                     +'\'+ ExtractFileName(OpenDialog1.FileName);

          if not DirectoryExists(pasta) then
            ForceDirectories(pasta);

          CopyFile(PChar(Origem), PChar(Destino), False );
          //copiarArquivos(Origem, Destino, Pasta);
          cdsAnexosCAMINHO.AsString := Destino;
          if cdsAnexosID.Value = null then
            cdsAnexosIDCRMANEXO.AsInteger := 1
          else
            cdsAnexosIDCRMANEXO.AsInteger := cdsAnexosID.Value;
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

procedure TfrmCadAcertoDespesaItem.btnAdicionarClick(Sender: TObject);
begin

  with dmAcertoDespesa do
  begin
    if cdsTempCODCCUSTO.AsString <> '' then
    begin
      if cdsTempVALOR.AsFloat > 0 then
      begin
        cdsAcertoItemCC.Append;
        cdsAcertoItemCCCODCCUSTO.AsString := cdsTempCODCCUSTO.AsString;
        cdsAcertoItemCCCENTROCUSTO.AsString := cdsTempDESCRICAO.AsString;
        cdsAcertoItemCCValor.AsFloat := cdsTempVALOR.AsFloat;
        cdsAcertoItemCC.Post;

        cdsAcertoItemCC.ApplyUpdates(0);

        cdsTemp.EmptyDataSet;
      end;
    end;
  end;

end;

procedure TfrmCadAcertoDespesaItem.btnCancelarClick(Sender: TObject);
begin
  frmCadAcertoDespesaItem.Close;
end;

procedure TfrmCadAcertoDespesaItem.btnConfirmarClick(Sender: TObject);
begin
  with dmAcertoDespesa.cdsAcertoDespesaItem do
  begin
    if fValidaCampos then
    begin
      Post;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao incluir/editar registro')
      else
      begin
        frmCadAcertoDespesaItem.Close;
      end;
      Close;
      Open;
    end;
  end;
end;

procedure TfrmCadAcertoDespesaItem.btnExcluirAnexoClick(Sender: TObject);
begin
  if (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes) then
  begin
    deletefile(dmAcertoDespesa.cdsAnexosCAMINHO.AsString);
    dmAcertoDespesa.cdsAnexos.Delete;
    if dmAcertoDespesa.cdsAnexos.ApplyUpdates(0) = 0 then
      Application.MessageBox('Anexo Excluído com sucesso.','CRMi', MB_OK);
  end;
end;

procedure TfrmCadAcertoDespesaItem.dbedt_CODCCUSTOExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmAcertoDespesa.cdsTemp, 'GCCUSTO','CODCCUSTO',['CODCCUSTO','DESCRICAO'],['CODCCUSTO','NOME'],
    ['Código','Nome'], ' AND ATIVO = ''T'' ', Sender, false, True);

  dbedt_CODCCUSTO.Modified := false;
  dbedtDESCRICAO_NOME.Modified := false;
end;

procedure TfrmCadAcertoDespesaItem.dbedt_IDCRMTIPODESPESAExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmAcertoDespesa.cdsAcertoDespesaItem, 'CRMTIPODESPESA','IDCRMTIPODESPESA',['IDCRMTIPODESPESA','TIPODESPESA'],['IDCRMTIPODESPESA','DESCRICAO'],['Código','Nome'], '', Sender, false, True);

  dbedt_IDCRMTIPODESPESA.Modified := false;
  dbedtTIPODESPESA_DESCRICAO.Modified := false;
end;

procedure TfrmCadAcertoDespesaItem.FormActivate(Sender: TObject);
begin
  dtData.DropDownDate := date;
end;

procedure TfrmCadAcertoDespesaItem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmAcertoDespesa.cdsAcertoDespesaItem do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;

  dmAcertoDespesa.cdsTemp.Close;
  frmCadAcertoDespesaItem := Nil;
  Action := caFree;
end;

procedure TfrmCadAcertoDespesaItem.FormCreate(Sender: TObject);
begin
  dmAcertoDespesa.cdsTemp.CreateDataSet;
  dmAcertoDespesa.cdsTemp.Open;
end;

procedure TfrmCadAcertoDespesaItem.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

procedure TfrmCadAcertoDespesaItem.FormShow(Sender: TObject);
begin
  with dmAcertoDespesa do
  begin
    cdsAcertoItemCC.Close;
    sqlAcertoItemCC.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    sqlAcertoItemCC.ParamByName('IDCRMACERTODESPESA').AsInteger := cdsAcertoDespesaIDCRMACERTODESPESA.AsInteger;
    sqlAcertoItemCC.ParamByName('SEQ').AsInteger := cdsAcertoDespesaItemSEQ.AsInteger;
    cdsAcertoItemCC.Open;
  end;

  dbedtTIPODESPESA_DESCRICAO.SetFocus;
end;

function TfrmCadAcertoDespesaItem.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if rgTipoDocumento.Value = '' then
    Erro := Erro + 'Tipo de Documento' + #13;

  if Trim(dbedt_IDCRMTIPODESPESA.Text) = '' then
    Erro := Erro + 'Tipo de Despesa' + #13;

  if dtData.Date = 0 then
    Erro := Erro + 'Data' + #13;

  if dmAcertoDespesa.cdsAcertoItemCC.IsEmpty then
    Erro := Erro + 'Centro de Custo' + #13;


  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadAcertoDespesaItem.TabSheet2Show(Sender: TObject);
begin
  with dmAcertoDespesa do
  begin
    cdsAnexos.Close;
    sqlAnexos.ParamByName('CODCOLIGADA').AsInteger := cdsAcertoDespesaCODCOLIGADA.AsInteger;
    sqlAnexos.ParamByName('IDCRMACERTODESPESA').AsInteger := cdsAcertoDespesaIDCRMACERTODESPESA.AsInteger;
    sqlAnexos.ParamByName('SEQ').AsInteger := cdsAcertoDespesaItemSEQ.AsInteger;
    cdsAnexos.Open;
  end;
end;

end.
