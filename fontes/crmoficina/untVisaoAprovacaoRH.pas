unit untVisaoAprovacaoRH;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, cxImageComboBox,
  Vcl.ImgList, cxContainer, cxImage;

type
  TfrmVisaoAprovacaoRH = class(TfrmBaseVisao)
    cxGrid1DBTableView1CHAPA: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxGrid1DBTableView1CLASSE: TcxGridDBColumn;
    cxGrid1DBTableView1ITEM: TcxGridDBColumn;
    cxGrid1DBTableView1FUNCIONARIO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORMULTA: TcxGridDBColumn;
    cxGrid1DBTableView1SALARIO: TcxGridDBColumn;
    cxGrid1DBTableView1OBJETO: TcxGridDBColumn;
    cxGrid1DBTableView1PLACA: TcxGridDBColumn;
    cxGrid1DBTableView1FILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1RESPONSAVELOS: TcxGridDBColumn;
    cxGrid1DBTableView1CODINTERNO: TcxGridDBColumn;
    cxGrid1DBTableView1CODINTERNODESC: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGO: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGODESC: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROPARCELAS: TcxGridDBColumn;
    cxGrid1DBTableView1PERCENTUALDESCONTO: TcxGridDBColumn;
    btnAprovar: TJvXPButton;
    cxImageList1: TcxImageList;
    btnCancelar: TJvXPButton;
    cxGrid1DBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROS: TcxGridDBColumn;
    btnAssinatura: TJvXPButton;
    gbLegenda: TGroupBox;
    cxImage1: TcxImage;
    Label2: TLabel;
    cxImage2: TcxImage;
    cxImage3: TcxImage;
    Label3: TLabel;
    Label4: TLabel;
    cxGrid1DBTableView1SITUACAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAprovarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAssinaturaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pEditar; override;
    procedure pRefresh; override;
    Procedure pAbrirTela;
  end;

var
  frmVisaoAprovacaoRH: TfrmVisaoAprovacaoRH;

implementation

uses udmAprovacaoRH, untFuncoes, untPrincipal, untCadAprovacaoRH, udmPrincipal;

{$R *.dfm}

procedure TfrmVisaoAprovacaoRH.btnAprovarClick(Sender: TObject);
begin
  with dmAprovacaoRH do
  begin
    if cdsAprovacaoRHCODINTERNO.AsString  = '' then
    begin
      Application.MessageBox(PChar('Tipo de Lançamento não informado!'), 'CRMi', MB_ICONWARNING);
      exit;
    end;

    if cdsAprovacaoRHCODIGO.AsString  = '' then
    begin
      Application.MessageBox(PChar('Evento não informado!'), 'CRMi', MB_ICONWARNING);
      exit;
    end;

    if cdsAprovacaoRHNUMEROPARCELAS.AsString  = '' then
    begin
      Application.MessageBox(PChar('Nº. de Parcelas não informado!'), 'CRMi', MB_ICONWARNING);
      exit;
    end;

    if AprovarDesconto then
      Application.MessageBox(PChar('Desconto Aprovado com Sucesso! Favor conferir nos empréstimos do funcionário.'), 'CRMi', MB_ICONINFORMATION)
    else
      Application.MessageBox(PChar('Erro ao aprovar desconto!'), 'CRMi', MB_ICONWARNING);

  end;
end;

procedure TfrmVisaoAprovacaoRH.btnAssinaturaClick(Sender: TObject);
begin
  with dmAprovacaoRH do
  begin
    if cdsAprovacaoRHSTATUS.AsString = 'A' then
    begin
      if (Application.MessageBox('Deseja Realmente aguardar a assinatura do desconto selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = IDYES) then
      begin
        cdsAprovacaoRH.Edit;
        cdsAprovacaoRHSTATUS.AsString := 'P';
        cdsAprovacaoRH.Post;
        if not cdsAprovacaoRH.ApplyUpdates(0) > 0 then
          Application.MessageBox(PChar('Status Alterado com Sucesso!'), 'CRMi', MB_ICONWARNING);
      end;
    end;
  end;
end;

procedure TfrmVisaoAprovacaoRH.btnCancelarClick(Sender: TObject);
begin
  with dmAprovacaoRH do
  begin
    if cdsAprovacaoRHSTATUS.AsString = 'F' then
    begin
      if (Application.MessageBox('Deseja Realmente Cancelar o desconto selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = IDYES) then
      begin
        dmPrincipal.sqlAux1.Close;
        dmPrincipal.sqlAux1.CommandText :=  ' DELETE FROM PFDESCEMPRT '+
                                            ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                                            ' AND CHAPA ='+ QuotedStr(cdsAprovacaoRHCHAPA.AsString) +
                                            ' AND CODIGO ='+ QuotedStr(cdsAprovacaoRHCODIGOGERADO.AsString);
        dmPrincipal.sqlAux1.ExecSQL(true);



        dmPrincipal.sqlAux1.Close;
        dmPrincipal.sqlAux1.CommandText :=  ' DELETE FROM PFEMPRT '+
                                            ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                                            ' AND CHAPA ='+ QuotedStr(cdsAprovacaoRHCHAPA.AsString) +
                                            ' AND CODIGO ='+ QuotedStr(cdsAprovacaoRHCODIGOGERADO.AsString);
        dmPrincipal.sqlAux1.ExecSQL(true);

        cdsAprovacaoRH.Edit;
        cdsAprovacaoRHSTATUS.AsString := 'A';
        cdsAprovacaoRH.Post;
        if not cdsAprovacaoRH.ApplyUpdates(0) > 0 then
          Application.MessageBox(PChar('Desconto Cancelado com Sucesso! O mesmo pode ser estornado na O.S.'), 'CRMi', MB_ICONWARNING);
      end;
    end;
  end;
end;

procedure TfrmVisaoAprovacaoRH.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadAprovacaoRH <> nil then
    frmCadAprovacaoRH.Close;

  frmVisaoAprovacaoRH := nil;
  FreeAndNil(dmAprovacaoRH);
end;

procedure TfrmVisaoAprovacaoRH.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmAprovacaoRH, dmAprovacaoRH);
  cdsPad := dmAprovacaoRH.cdsAprovacaoRH;
  sqlPad := dmAprovacaoRH.sqlAprovacaoRH;
  Tabela := 'CRMAPROVACAORH';
end;

procedure TfrmVisaoAprovacaoRH.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmAprovacaoRH.cdsAprovacaoRH.Open;
end;

procedure TfrmVisaoAprovacaoRH.pAbrirTela;
begin
  if frmCadAprovacaoRH <> nil then
    frmCadAprovacaoRH.Show
  else
  begin
    Application.CreateForm(TfrmCadAprovacaoRH, frmCadAprovacaoRH);
    frmCadAprovacaoRH.Show;
  end;
end;

procedure TfrmVisaoAprovacaoRH.pEditar;
begin
  inherited;

  if (dmAprovacaoRH.cdsAprovacaoRH.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmAprovacaoRH.cdsAprovacaoRH.State <> dsBrowse then
    frmCadAprovacaoRH.btnCancelarClick(self);
end;

procedure TfrmVisaoAprovacaoRH.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmAprovacaoRH.cdsAprovacaoRH do
  begin
    if Active then
      chv := FieldByName('IDCRMAPROVACAO').AsInteger;

    Close;
    Params.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMAPROVACAO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoAprovacaoRH.pSetaDireitos;
begin
  inherited;
  btnEditar.Enabled := frmprincipal.A10401.Enabled;
end;

end.
