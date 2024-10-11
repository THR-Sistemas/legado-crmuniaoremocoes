unit untVisaoProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, SqlExpr, untBaseVisao, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkiniMaginary, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses, JvExControls,
  JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, cxImageComboBox, Vcl.ImgList,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxNavigator;

type
  TfrmVisaoProduto = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLPRD: TcxGridDBColumn;
    cxGrid1DBTableView1IDPRD: TcxGridDBColumn;
    cxGrid1DBTableView1TIPO: TcxGridDBColumn;
    cxGrid1DBTableView1ULTIMONIVEL: TcxGridDBColumn;
    cxGrid1DBTableView1INATIVO: TcxGridDBColumn;
    cxGrid1DBTableView1PESAVEL: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1DTCADASTRAMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAULTALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1CODUSUARIO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOAUX: TcxGridDBColumn;
    cxGrid1DBTableView1REFERENCIACCF: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROCCF: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOEX: TcxGridDBColumn;
    cxGrid1DBTableView1REFERENCIACP: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOREDUZIDO: TcxGridDBColumn;
    cxGrid1DBTableView1ID: TcxGridDBColumn;
    cxGrid1DBTableView1RECCREATEDBY: TcxGridDBColumn;
    cxGrid1DBTableView1RECCREATEDON: TcxGridDBColumn;
    cxGrid1DBTableView1RECMODIFIEDBY: TcxGridDBColumn;
    cxGrid1DBTableView1RECMODIFIEDON: TcxGridDBColumn;
    cxGrid1DBTableView1CODFAB: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFAB: TcxGridDBColumn;
    cxGrid1DBTableView1CODTB1FAT: TcxGridDBColumn;
    cxGrid1DBTableView1NOMETRIBUTACAO: TcxGridDBColumn;
    cxGrid1DBTableView1CODTB2FAT: TcxGridDBColumn;
    cxGrid1DBTableView1TIPOPRODUTO: TcxGridDBColumn;
    cxGrid1DBTableView1CODTB3FAT: TcxGridDBColumn;
    cxGrid1DBTableView1GRUPOPRODUTOS: TcxGridDBColumn;
    cxGrid1DBTableView1CODUNDCONTROLE: TcxGridDBColumn;
    cxGrid1DBTableView1UNDCONTROLE_NOME: TcxGridDBColumn;
    cxGrid1DBTableView1CODUNDCOMPRA: TcxGridDBColumn;
    cxGrid1DBTableView1UNDCOMPRA_NOME: TcxGridDBColumn;
    cxGrid1DBTableView1CODUNDVENDA: TcxGridDBColumn;
    cxGrid1DBTableView1UNDVENDA_NOME: TcxGridDBColumn;
    imgMenu: TcxImageList;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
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
  frmVisaoProduto: TfrmVisaoProduto;

implementation

uses udmProduto, untCadProduto, untPrincipal, untfiltro, untFuncoes;

{$R *.dfm}

procedure TfrmVisaoProduto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadProduto <> nil then
    frmCadProduto.Close;
  frmVisaoProduto := nil;
  dmProduto.Free;
end;

procedure TfrmVisaoProduto.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmProduto, dmProduto);
  cdsPad := dmProduto.cdsPrd;
  SqlPad := dmProduto.sqlPrd;
  Tabela := 'TPRODUTO';
end;

procedure TfrmVisaoProduto.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
end;

procedure TfrmVisaoProduto.pAbrirTela;
begin
  inherited;
   pAbreCadastro(TfrmCadProduto,frmCadProduto);
end;

procedure TfrmVisaoProduto.pEditar;
begin
  inherited;
  if (dmProduto.cdsPrd.RecNo <= 0) then
    Exit;

  dmProduto.cdsPrd.Edit;
  pAbrirTela;
  if dmProduto.cdsPrd.State <> dsBrowse then
    frmCadProduto.btnCancelarClick(self);
end;

procedure TfrmVisaoProduto.pExcluir;
var
 qAux :TSQLQuery;
 i : integer;
const
  arqs :Array[1..11] of String =  ('TPRDFISCAL',
                                  'TPRDHISTORICO',
                                  'TPRDUND',
                                  'TPRDFIL',
                                  'TTRBPRD',
                                  'TPRDLOC',
                                  'TPRDLOG',
                                  'TPRDCODFISCAL',
                                  'TPRDCOMPL',
                                  'MISMPRD',
                                  'TPRODUTODEF');


  function ApagarRegistro(Tab, colig, idprd :string):boolean;
  begin
    result := false;
    with qAux do
    begin
      close;
      sql.Clear;
      sql.add('DELETE FROM '+TAB+
              ' WHERE CODCOLIGADA = '+colig+
                ' AND IDPRD = '+idprd);
      ExecSQL;
      //
      result := true;
    end;
  end;

begin
  inherited;
  CriaQuery(qAux);

  qAux.SQL.Add(' SELECT IDMOV FROM TITMMOV WHERE CODCOLIGADA =:CODCOLIGADA AND IDPRD =:IDPRD ');
  qAux.Params[0].AsInteger := dmProduto.cdsPrd.fieldbyname('CODCOLPRD').AsInteger;
  qAux.Params[1].AsInteger := dmProduto.cdsPrd.fieldbyname('IDPRD').AsInteger;
  qAux.Open;
  if qAux.IsEmpty then
  begin
    for i := 1 to 11 do
    begin
      Try
        ApagarRegistro(arqs[i], dmProduto.cdsPrd.fieldbyname('CODCOLPRD').AsString, dmProduto.cdsPrd.fieldbyname('IDPRD').AsString);
      Except
        raise exception.create('Erro ao Excluir tabela '+arqs[i]);
        Break;
        exit;
      end;
    end;

    FreeAndNil(qAux);

    SQLExecute('  DELETE FROM CRMPRODUTO '+
               '  WHERE CODCOLPRD =' + IntToStr(dmProduto.cdsPrd.fieldbyname('CODCOLPRD').AsInteger) +
               '  AND IDPRD =' + IntToStr(dmProduto.cdsPrd.fieldbyname('IDPRD').AsInteger)    );

    SQLExecute('  DELETE FROM TPRODUTO '+
               '  WHERE CODCOLPRD =' + IntToStr(dmProduto.cdsPrd.fieldbyname('CODCOLPRD').AsInteger) +
               '  AND IDPRD =' + IntToStr(dmProduto.cdsPrd.fieldbyname('IDPRD').AsInteger)    );

    dmProduto.cdsPrd.Close;
    dmProduto.cdsPrd.Open;

    dmProduto.cdsPrdDef.Close;
    dmProduto.cdsPrdDef.Open;

    dmProduto.cdsPrdCRM.Close;
    dmProduto.cdsPrdCRM.Open;

  end
  else
    Application.MessageBox('Esse produto não pode ser excluído, pois o mesmo possui lançamentos!','CRM',mb_ok + MB_ICONWARNING);
end;

procedure TfrmVisaoProduto.pNovo;
begin
  inherited;

  with dmProduto.cdsPrdDef do
  begin
    Close;
    Open;

    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
  end;

  with dmProduto.cdsPrdCRM do
  begin
    Close;
    Open;

    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
  end;

  pAbrirTela;
end;

procedure TfrmVisaoProduto.pRefresh;
var
  chv :Integer;
begin
  inherited;
  chv := -1;
  with dmProduto do
  begin
    if Active then
      chv := cdsPrd.FieldByName('IDPRD').AsInteger;

    cdsPrd.Close;
    sqlPrd.Params[0].AsInteger := fGetColigada;
    cdsPrd.Open;

    if (chv > -1) then
      cdsPrd.Locate('IDPRD', chv, []);
  end;
  pRegistros;
end;

procedure TfrmVisaoProduto.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A00602.Enabled;
  btnEditar.Enabled := frmprincipal.A00603.Enabled;
  dmProduto.dtsPrd.AutoEdit := frmprincipal.A00603.Enabled;
  btnExcluir.Enabled := frmprincipal.A00604.Enabled;
  panel1.Enabled := frmprincipal.A00605.Enabled;
end;

end.
