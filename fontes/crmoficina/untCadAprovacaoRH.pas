unit untCadAprovacaoRH;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, DB, JvExComCtrls, JvDateTimePicker,
  JvDBDateTimePicker, ShellAPI;

type
  TfrmCadAprovacaoRH = class(TfrmBaseCad)
    pcDados: TPageControl;
    tsIdentificacao: TTabSheet;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    Label4: TLabel;
    DBEdit2: TDBEdit;
    Label5: TLabel;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    Label6: TLabel;
    Label7: TLabel;
    DBEdit5: TDBEdit;
    Label8: TLabel;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    Label9: TLabel;
    DBEdit8: TDBEdit;
    Label10: TLabel;
    DBEdit9: TDBEdit;
    Label11: TLabel;
    DBEdit10: TDBEdit;
    Label12: TLabel;
    gbDadosRH: TGroupBox;
    dbedt_codinterno: TDBEdit;
    dbedcodinterno_descricao: TDBEdit;
    Label33: TLabel;
    Label34: TLabel;
    dbedt_codigo: TDBEdit;
    dbedtcodigo_descricao: TDBEdit;
    dbedt_nParcelas: TDBEdit;
    Label36: TLabel;
    dbedt_desconto: TDBEdit;
    Label13: TLabel;
    dbedt_valorDesconto: TDBEdit;
    Label14: TLabel;
    Label15: TLabel;
    DBEdit13: TDBEdit;
    Label16: TLabel;
    DBEdit14: TDBEdit;
    Label17: TLabel;
    dtDataDesconto: TJvDBDateTimePicker;
    btnAbrirAnexo: TJvXPButton;
    Label18: TLabel;
    DBMemo1: TDBMemo;
    DBMemo2: TDBMemo;
    Label19: TLabel;
    DBEdit11: TDBEdit;
    Label20: TLabel;
    Label21: TLabel;
    DBEdit12: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure dbedt_codinternoExit(Sender: TObject);
    procedure dbedt_codigoExit(Sender: TObject);
    procedure dbedt_descontoExit(Sender: TObject);
    procedure dbedt_valorDescontoExit(Sender: TObject);
    procedure btnAbrirAnexoClick(Sender: TObject);
    procedure dbedt_nParcelasExit(Sender: TObject);
  private
    { Private declarations }
    procedure calculaValorDesconto(operacao : integer);
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadAprovacaoRH: TfrmCadAprovacaoRH;

implementation

uses udmAprovacaoRH, untFuncoes, udmPrincipal;

{$R *.dfm}

procedure TfrmCadAprovacaoRH.btnAbrirAnexoClick(Sender: TObject);
var
  caminho : String;
begin
  dmPrincipal.sqlAux1.Close;
  dmPrincipal.sqlAux1.CommandText := ' SELECT CAMINHO FROM CRMOSANEXOS '+
                                     ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                                     ' AND IDCRMORDEMSERVICO ='+ dmAprovacaoRH.cdsAprovacaoRHIDCRMORDEMSERVICO.AsString;
  dmPrincipal.sqlAux1.Open;
  if not dmPrincipal.sqlAux1.IsEmpty then
  begin
    caminho := dmPrincipal.sqlAux1.FieldByName('CAMINHO').AsString;
    ShellExecute(Application.HANDLE, 'open', PChar(ExtractFilePath(caminho)),nil,nil,SW_SHOWNORMAL);
  end
  else
    Application.MessageBox(PChar('Ordem de Serviço não possui anexos.'), 'CRMi', MB_ICONWARNING);
end;

procedure TfrmCadAprovacaoRH.calculaValorDesconto(operacao : integer);
begin
  with dmAprovacaoRH do
  begin
    if operacao = 1 then //gera o valor
    begin
      if cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat > 0 then
        cdsAprovacaoRHVALORDESCONTO.AsFloat := (cdsAprovacaoRHSALARIO.AsFloat *
                                               cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat)/100;
    end
    else if operacao = 2 then //gera a porcentagem
    begin
      if (cdsAprovacaoRHVALORDESCONTO.AsFloat > 0) and (cdsAprovacaoRHNUMEROPARCELAS.AsInteger > 0 ) then //considera parcelas
      begin
        cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat := ((cdsAprovacaoRHSALARIO.AsFloat - cdsAprovacaoRHVALORDESCONTO.AsFloat / cdsAprovacaoRHNUMEROPARCELAS.AsInteger)/
                                                    cdsAprovacaoRHSALARIO.AsFloat)*100;
        cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat := (cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat - 100) * -1;
      end
      else
      if cdsAprovacaoRHVALORDESCONTO.AsFloat > 0 then //calculo sem parcela
        cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat := ((cdsAprovacaoRHSALARIO.AsFloat - cdsAprovacaoRHVALORDESCONTO.AsFloat)/
                                                    cdsAprovacaoRHSALARIO.AsFloat)*100;
        cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat := (cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat - 100) * -1;
    end
    else if operacao = 3 then //gera a porcentagem parcelada
    begin
      if (cdsAprovacaoRHVALORDESCONTO.AsFloat > 0) and (cdsAprovacaoRHNUMEROPARCELAS.AsInteger > 0 ) then
        cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat := ((cdsAprovacaoRHSALARIO.AsFloat - cdsAprovacaoRHVALORDESCONTO.AsFloat / cdsAprovacaoRHNUMEROPARCELAS.AsInteger)/
                                                      cdsAprovacaoRHSALARIO.AsFloat)*100;
        cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat := (cdsAprovacaoRHPERCENTUALDESCONTO.AsFloat - 100) * -1;
    end;
  end;
end;

procedure TfrmCadAprovacaoRH.dbedt_descontoExit(Sender: TObject);
begin
  calculaValorDesconto(1);
end;

procedure TfrmCadAprovacaoRH.dbedt_nParcelasExit(Sender: TObject);
begin
  inherited;
  calculaValorDesconto(3);
end;

procedure TfrmCadAprovacaoRH.dbedt_valorDescontoExit(Sender: TObject);
begin
  inherited;
  calculaValorDesconto(2);
end;

procedure TfrmCadAprovacaoRH.dbedt_codigoExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmAprovacaoRH.cdsAprovacaoRH, 'PEVENTO','CODIGO',['CODIGO','CODIGODESC'],
    ['CODIGO','DESCRICAO'],['Código','Descrição'], ' AND INATIVO = 0', Sender, false);

  dbedt_codigo.Modified := false;
  dbedtcodigo_descricao.Modified := false;
end;

procedure TfrmCadAprovacaoRH.dbedt_codinternoExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmAprovacaoRH.cdsAprovacaoRH, 'PCODEMPRT','CODINTERNO',['CODINTERNO','CODINTERNODESC'],
    ['CODINTERNO','DESCRICAO'],['Código','Descrição'], '', Sender, false);

  dbedt_codinterno.Modified := false;
  dbedcodinterno_descricao.Modified := false;
end;

procedure TfrmCadAprovacaoRH.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmCadAprovacaoRH := nil;
end;

procedure TfrmCadAprovacaoRH.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmAprovacaoRH.cdsAprovacaoRH;
  pcDados.ActivePage := tsIdentificacao;
end;

procedure TfrmCadAprovacaoRH.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  if (dmAprovacaoRH.cdsAprovacaoRHSTATUS.AsString = 'F') or
     (dmAprovacaoRH.cdsAprovacaoRHSTATUS.AsString = 'C')then
    gbDadosRH.Enabled := false
  else
    gbDadosRH.Enabled := true;
end;

function TfrmCadAprovacaoRH.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbedt_codinterno.Text) = '' then
    Erro := Erro + 'Tipo de Lançamento' + #13;

  if Trim(dbedt_codigo.Text) = '' then
    Erro := Erro + 'Evento' + #13;

  if Trim(dbedt_nParcelas.Text) = '' then
    Erro := Erro + 'Nº. de Parcelas' + #13;

  if Trim(dbedt_desconto.Text) = '' then
    Erro := Erro + '% de Desconto' + #13;

  if Trim(dbedt_valorDesconto.Text) = '' then
    Erro := Erro + 'Valor de Desconto' + #13;

  if dtDataDesconto.Date = 0 then
    Erro := Erro + 'Data do Inicio de Desconto' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadAprovacaoRH.pCancelar;
begin
  inherited;
  with dmAprovacaoRH.cdsAprovacaoRH do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadAprovacaoRH.pEditar;
begin
  inherited;
  with dmAprovacaoRH.cdsAprovacaoRH do
    if (FieldByName('IDCRMAPROVACAO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadAprovacaoRH.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmAprovacaoRH.cdsAprovacaoRH do
  begin
    Try
      txt := ' DELETE FROM CRMAPROVACAORH ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') '+
             '    AND IDCRMAPROVACAO = ' + IntToStr(dmAprovacaoRH.cdsAprovacaoRHIDCRMAPROVACAO.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

function TfrmCadAprovacaoRH.pGravar: boolean;
begin
  inherited;
  result := false;
  with dmAprovacaoRH.cdsAprovacaoRH do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadAprovacaoRH.pNovo;
begin
  inherited;
   with dmAprovacaoRH.cdsAprovacaoRH do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadAprovacaoRH.pRefresh;
var
  chv: integer;
begin
  inherited;

  with dmAprovacaoRH.cdsAprovacaoRH do
  begin
    chv := FieldByName('IDCRMAPROVACAO').AsInteger;
    Close;
    Open;
    Locate('IDCRMAPROVACAO', chv, []);
  end;
end;

procedure TfrmCadAprovacaoRH.pSetaDireitos;
begin
  inherited;
//
end;

end.
