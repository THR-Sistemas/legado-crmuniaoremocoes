unit untCadAcertoDespesa;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, JvExComCtrls,
  JvDBTreeView, cxGrid,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, dxSkinsCore, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinscxPCPainter, Vcl.Mask, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxNavigator;

type
  TfrmCadAcertoDespesa = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    pnlDadosTopo: TPanel;
    dbID: TDBEdit;
    dbedtUSUARIO_NOME: TDBEdit;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    edtSaldo: TDBEdit;
    Label4: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    Label6: TLabel;
    pnlAcoes: TPanel;
    btExcluir: TJvXPButton;
    btEditar: TJvXPButton;
    btInserir: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1SEQ: TcxGridDBColumn;
    cxGrid1DBTableView1TIPODOCUMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1IDCRMTIPODESPESA: TcxGridDBColumn;
    cxGrid1DBTableView1DATADESPESA: TcxGridDBColumn;
    cxGrid1DBTableView1TIPODESPESA: TcxGridDBColumn;
    dbedtMOTIVO_DESCRICAO: TDBEdit;
    dbedt_IDCRMMOTIVO: TDBEdit;
    Label5: TLabel;
    lblMensagem: TLabel;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    dbedt_IDCRMUSUARIO: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btInserirClick(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
    procedure dbedt_IDCRMMOTIVOExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dbedt_IDCRMUSUARIOExit(Sender: TObject);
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
  frmCadAcertoDespesa: TfrmCadAcertoDespesa;

implementation

{$R *.dfm}

uses untPrincipal, udmAcertoDespesa, udmPrincipal, untFuncoes, untCadAcertoDespesaItem;

{ TfrmCadAcertoDespesa }

procedure TfrmCadAcertoDespesa.btEditarClick(Sender: TObject);
begin
  inherited;

  if (dmAcertoDespesa.cdsAcertoDespesaItem.IsEmpty) then
    Exit;

  if not (dmAcertoDespesa.cdsAcertoDespesaItem.State in [dsInsert, dsEdit]) then dmAcertoDespesa.cdsAcertoDespesaItem.Edit;

  if frmCadAcertoDespesaItem <> nil then
    frmCadAcertoDespesaItem.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadAcertoDespesaItem, frmCadAcertoDespesaItem);
    frmCadAcertoDespesaItem.ShowModal;
  end;

  if dmAcertoDespesa.cdsAcertoDespesaItem.State <> dsBrowse then
    dmAcertoDespesa.cdsAcertoDespesaItem.Cancel;
end;

procedure TfrmCadAcertoDespesa.btExcluirClick(Sender: TObject);
var
  txt :string;
begin
  inherited;

  if (dmAcertoDespesa.cdsAcertoDespesaItem.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmAcertoDespesa.cdsAcertoDespesaItem do
  begin
    try
      txt := ' DELETE FROM CRMACERTOITEMCC ' +
             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada) +
             '    AND IDCRMACERTODESPESA = ' + dmAcertoDespesa.cdsAcertoDespesaIDCRMACERTODESPESA.AsString +
             '    AND SEQ ='+ dmAcertoDespesa.cdsAcertoDespesaItemSEQ.AsString ;
      pExec(txt);


      txt := ' DELETE FROM CRMACERTODESPESAITEM ' +
             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada) +
             '    AND IDCRMACERTODESPESA = ' + dmAcertoDespesa.cdsAcertoDespesaIDCRMACERTODESPESA.AsString +
             '    AND SEQ ='+ dmAcertoDespesa.cdsAcertoDespesaItemSEQ.AsString ;
      pExec(txt);

    except
    end;
  end;

  with dmAcertoDespesa do
  begin
    cdsAcertoDespesaItem.Close;
    sqlAcertoDespesaItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    sqlAcertoDespesaItem.ParamByName('IDCRMACERTODESPESA').AsInteger := cdsAcertoDespesaIDCRMACERTODESPESA.AsInteger;
    cdsAcertoDespesaItem.Open;
  end;

end;

procedure TfrmCadAcertoDespesa.btInserirClick(Sender: TObject);
begin
  inherited;

  if dmAcertoDespesa.cdsAcertoDespesa.State <> dsBrowse then
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Exit;

  dmAcertoDespesa.cdsAcertoDespesaItem.Insert;

  if frmCadAcertoDespesaItem <> nil then
    frmCadAcertoDespesaItem.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadAcertoDespesaItem, frmCadAcertoDespesaItem);
    frmCadAcertoDespesaItem.ShowModal;
  end;
end;

procedure TfrmCadAcertoDespesa.dbedt_IDCRMMOTIVOExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmAcertoDespesa.cdsAcertoDespesa, 'CRMMOTIVO','IDCRMMOTIVO',['IDCRMMOTIVO','MOTIVO'],['IDCRMMOTIVO','DESCRICAO'],['Código','Nome'], '', Sender, false, True);

  dbedt_IDCRMMOTIVO.Modified := false;
  dbedtMOTIVO_DESCRICAO.Modified := false;
end;

procedure TfrmCadAcertoDespesa.dbedt_IDCRMUSUARIOExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmAcertoDespesa.cdsAcertoDespesa, 'CRMUSUARIO','IDCRMUSUARIO',['IDCRMUSUARIOSOLICITANTE','NOMEUSUARIO'],
    ['IDCRMUSUARIO','NOME'],['Código','Nome'], '', Sender, false, False);

  dbedt_IDCRMUSUARIO.Modified := false;
  dbedtUSUARIO_NOME.Modified := false;
end;

procedure TfrmCadAcertoDespesa.FormActivate(Sender: TObject);
begin
  lblMensagem.Visible := false;

  //libera campo de solicitação do usuario caso esteja ativado.
  dmPrincipal.sqlAux1.Close;
  dmPrincipal.sqlAux1.CommandText := 'SELECT EDITASOLICITANTE FROM CRMUSUARIO'+
                                     ' WHERE IDCRMUSUARIO ='+ IntToStr(fGetUsuario);
  dmPrincipal.sqlAux1.Open;
  if dmPrincipal.sqlAux1.FieldByName('EDITASOLICITANTE').AsInteger = 1 then
  begin
    dbedt_IDCRMUSUARIO.Color := clWhite;
    dbedt_IDCRMUSUARIO.ReadOnly := false;

    dbedtUSUARIO_NOME.Color := clWhite;
    dbedtUSUARIO_NOME.ReadOnly := false;
  end
  else
  begin
    dbedt_IDCRMUSUARIO.Color := clBtnFace;
    dbedt_IDCRMUSUARIO.ReadOnly := true;

    dbedtUSUARIO_NOME.Color := clBtnFace;
    dbedtUSUARIO_NOME.ReadOnly := true;
  end;


  with dmAcertoDespesa do
  begin
    // C - ANALISADO
    if cdsAcertoDespesaSTATUS.AsString = 'C' then
    begin
      if not editaAcerto then
      begin
        pnlDadosTopo.Enabled := false;
        pnlAcoes.Enabled := false;
      end;
      lblMensagem.Caption := 'Pedido em Análise';
      lblMensagem.Visible := true;
    end;

    // F - APROVADO
    if cdsAcertoDespesaSTATUS.AsString = 'F' then
    begin
      pnlDadosTopo.Enabled := false;
      pnlAcoes.Enabled := false;

      lblMensagem.Caption := 'Pedido Aprovado';
      lblMensagem.Visible := true;
    end;


  end;
end;

procedure TfrmCadAcertoDespesa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadAcertoDespesa := nil;
end;

procedure TfrmCadAcertoDespesa.FormCreate(Sender: TObject);
begin
  inherited;

  cdsPad := dmAcertoDespesa.cdsAcertoDespesa;
end;

procedure TfrmCadAcertoDespesa.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

  with dmAcertoDespesa do
  begin
    cdsAcertoDespesaItem.Close;
    sqlAcertoDespesaItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    sqlAcertoDespesaItem.ParamByName('IDCRMACERTODESPESA').AsInteger := cdsAcertoDespesaIDCRMACERTODESPESA.AsInteger;
    cdsAcertoDespesaItem.Open;

    if cdsAcertoDespesaCODFILIAL.AsInteger = 1 then
    begin
      edtSaldo.Color := clWhite;
      edtSaldo.ReadOnly := false;
      if edtSaldo.CanFocus then
        edtSaldo.SetFocus;
    end;

  end;

end;

function TfrmCadAcertoDespesa.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbedt_IDCRMMOTIVO.Text) = '' then
    Erro := Erro + 'Motivo' + #13;

  if Trim(edtSaldo.Text) = '' then
    Erro := Erro + 'Saldo da Conta Caixa' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadAcertoDespesa.pCancelar;
begin
  inherited;

  with dmAcertoDespesa.cdsAcertoDespesa do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadAcertoDespesa.pEditar;
begin
  inherited;

  with dmAcertoDespesa.cdsAcertoDespesa do
    if (FieldByName('IDCRMACERTODESPESA').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadAcertoDespesa.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmAcertoDespesa.cdsAcertoDespesa do
    if (FieldByName('IDCRMACERTODESPESA').AsInteger > 0) then
    begin
      Try
        txt := ' DELETE FROM CRMACERTODESPESA ' +
               '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
               '    AND IDCRMACERTODESPESA = ' + dmAcertoDespesa.cdsAcertoDespesaIDCRMACERTODESPESA.AsString;

        pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadAcertoDespesa.pGravar: boolean;
begin
  result := false;
  with dmAcertoDespesa.cdsAcertoDespesa do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadAcertoDespesa.pNovo;
begin
  inherited;

  with dmAcertoDespesa.cdsAcertoDespesa do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadAcertoDespesa.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmAcertoDespesa.cdsAcertoDespesa do
  begin
    chv := FieldByName('IDCRMACERTODESPESA').AsInteger;
    Close;
    Open;
    Locate('IDCRMACERTODESPESA', chv, []);
  end;
end;

procedure TfrmCadAcertoDespesa.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02902.Enabled;
  btnEditar.Enabled := frmprincipal.A02903.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actTipoObjeto.Enabled;
  btnExcluir.Enabled := frmprincipal.A02904.Enabled;
  btnConfirmar.Enabled := frmprincipal.A02901.Enabled;
end;

end.
