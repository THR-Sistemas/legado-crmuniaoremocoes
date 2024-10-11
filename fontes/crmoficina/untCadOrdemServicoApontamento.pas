unit untCadOrdemServicoApontamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, db,
  Vcl.ComCtrls, JvExComCtrls, JvDateTimePicker, JvDBDateTimePicker;

type
  TfrmCadOrdemServicoApontamento = class(TForm)
    pnlTrabalho: TPanel;
    Label6: TLabel;
    dbID: TDBEdit;
    Label32: TLabel;
    dbedt_IDCRMMAODEOBRA: TDBEdit;
    dbedt_NOME: TDBEdit;
    Panel2: TPanel;
    Label4: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    Label3: TLabel;
    dtData: TJvDBDateTimePicker;
    Label1: TLabel;
    dbQtd: TDBEdit;
    Label2: TLabel;
    dtHora: TJvDBDateTimePicker;
    Label5: TLabel;
    dtDataFim: TJvDBDateTimePicker;
    Label7: TLabel;
    dtHoraFim: TJvDBDateTimePicker;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbedt_IDCRMMAODEOBRAExit(Sender: TObject);
    function fValidaCampos: Boolean;
    function ExisteApontamentoConcorrente: Boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadOrdemServicoApontamento: TfrmCadOrdemServicoApontamento;

implementation

{$R *.dfm}

uses untFuncoes, udmOrdemServico, udmPrincipal;

procedure TfrmCadOrdemServicoApontamento.btnCancelarClick(Sender: TObject);
begin
  with dmOrdemServico.cdsApontamento do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
      frmCadOrdemServicoApontamento.Close;
    end
    else
      frmCadOrdemServicoApontamento.Close;
end;

procedure TfrmCadOrdemServicoApontamento.btnConfirmarClick(Sender: TObject);
var
  CodColigada,idOrdemServicoProduto:integer;
begin
  if not fValidaCampos then
    Exit;

  CodColigada := dmOrdemServico.cdsOSProdutoCODCOLIGADA.AsInteger;
  idOrdemServicoProduto := dmOrdemServico.cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;

  with dmOrdemServico.cdsApontamento do
  begin
    Post;

    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir/editar registro')
    else
    begin
//      dmOrdemServico.atualizaStatusServico(CodColigada, idOrdemServicoProduto);
      frmCadOrdemServicoApontamento.Close;

      dmOrdemServico.dtsOrdemServicoDataChange(Nil, Nil);

      dmOrdemServico.cdsOSProduto.Locate('CODCOLIGADA;IDCRMORDEMSERVICOPRODUTO',
                                          VarArrayOf([fGetColigada, idOrdemServicoProduto]), [loCaseInsensitive, loPartialKey]);
    end;
  end;
end;

procedure TfrmCadOrdemServicoApontamento.dbedt_IDCRMMAODEOBRAExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmOrdemServico.cdsApontamento, 'CRMMAODEOBRA','IDCRMMAODEOBRA',['IDCRMMAODEOBRA', 'NOMEMAODEOBRA'],['IDCRMMAODEOBRA','NOME'],['Código','Nome'], '', Sender, false, True);

  dbedt_IDCRMMAODEOBRA.Modified := false;
  dbedt_NOME.Modified := false;
end;

function TfrmCadOrdemServicoApontamento.ExisteApontamentoConcorrente: Boolean;
begin
  with dmOrdemServico do
  begin
    sqlAux1.Close;
    
    {sqlAux1.CommandText := ' SELECT *  FROM CRMORDEMSERVICOAPONTAMENTO ' +
                           '  WHERE (CAST(' + QuotedStr(FormatDateTime('YYYY-MM-DD', cdsApontamentoDATA.AsDateTime) + ' ' + FormatDateTime('HH:NN:SS', cdsApontamentoHORA.AsDateTime)) + ' AS DATETIME) >= CAST(CAST(CAST(DATA AS DATE) AS VARCHAR) + '' '' + CAST(CAST(HORA AS TIME) AS VARCHAR) AS DATETIME) ' +
                           '   AND  CAST(' + QuotedStr(FormatDateTime('YYYY-MM-DD', cdsApontamentoDATA.AsDateTime) + ' ' + FormatDateTime('HH:NN:SS', cdsApontamentoHORA.AsDateTime)) +' AS DATETIME) <= CAST(CAST(CAST(DATAFIM AS DATE) AS VARCHAR) + '' '' + CAST(CAST(HORAFIM AS TIME) AS VARCHAR) AS DATETIME)) ' +
                           '   AND IDCRMORDEMSERVICOAPONTAMENTO <> ' + IntToStr(cdsApontamentoIDCRMORDEMSERVICOAPONTAMENTO.AsInteger) +
                           '   AND IDCRMORDEMSERVICO = ' + cdsOrdemServicoIDCRMORDEMSERVICO.AsString +
                           '   AND IDCRMMAODEOBRA = ' + cdsApontamentoIDCRMMAODEOBRA.AsString +
                           '   AND CODCOLIGADA = ' + cdsApontamentoCODCOLIGADA.AsString;}

    sqlAux1.CommandText := ' SELECT *  FROM CRMORDEMSERVICOAPONTAMENTO ' +
                           '  WHERE TO_CHAR((TO_DATE(' + QuotedStr(FormatDateTime('DD/MM/YYYY', cdsApontamentoDATA.AsDateTime)) + ',''DD/MM/YYYY'') + (((TO_NUMBER(TO_CHAR(To_Date('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORA.AsDateTime))+',''HH24:MI:SS''),''HH24''))*3600) + (TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORA.AsDateTime))+',''HH24:MI:SS''),''MI''))*60) + (TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORA.AsDateTime))+',''HH24:MI:SS''),''SS''))))/86400)),''DD/MM/YYYY HH24:MI:SS'') >= TO_CHAR((TRUNC(DATA) + (((TO_NUMBER(TO_CHAR(HORA,''HH24''))*3600) + (TO_NUMBER(TO_CHAR(HORA,''MI''))*60) + (TO_NUMBER(TO_CHAR(HORA,''SS''))))/86400)),''DD/MM/YYYY HH24:MI:SS'')' +
                           '   AND  TO_CHAR((TO_DATE(' + QuotedStr(FormatDateTime('DD/MM/YYYY', cdsApontamentoDATA.AsDateTime)) + ',''DD/MM/YYYY'') + (((TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORA.AsDateTime))+',''HH24:MI:SS''),''HH24''))*3600) + (TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORA.AsDateTime))+',''HH24:MI:SS''),''MI''))*60) + (TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORA.AsDateTime))+',''HH24:MI:SS''),''SS''))))/86400)),''DD/MM/YYYY HH24:MI:SS'') <= TO_CHAR((TRUNC(DATAFIM) + (((TO_NUMBER(TO_CHAR(HORAFIM,''HH24''))*3600) + (TO_NUMBER(TO_CHAR(HORAFIM,''MI''))*60) + (TO_NUMBER(TO_CHAR(HORAFIM,''SS''))))/86400)),''DD/MM/YYYY HH24:MI:SS'')' +
                           '   AND IDCRMORDEMSERVICOAPONTAMENTO <> ' + IntToStr(cdsApontamentoIDCRMORDEMSERVICOAPONTAMENTO.AsInteger) +
                           '   AND IDCRMORDEMSERVICO = ' + cdsOrdemServicoIDCRMORDEMSERVICO.AsString +
                           '   AND IDCRMMAODEOBRA = ' + cdsApontamentoIDCRMMAODEOBRA.AsString +
                           '   AND CODCOLIGADA = ' + cdsApontamentoCODCOLIGADA.AsString;

    sqlAux1.Open;

    Result := not sqlAux1.IsEmpty;

    if not sqlAux1.IsEmpty then
      Exit;

    sqlAux1.Close;

    sqlAux1.CommandText := ' SELECT *  FROM CRMORDEMSERVICOAPONTAMENTO ' +
                           //'  WHERE (CAST(' + QuotedStr(FormatDateTime('YYYY-MM-DD', cdsApontamentoDATAFIM.AsDateTime) + ' ' + FormatDateTime('HH:NN:SS', cdsApontamentoHORAFIM.AsDateTime)) + ' AS DATETIME) >= CAST(CAST(CAST(DATA AS DATE) AS VARCHAR) + '' '' + CAST(CAST(HORA AS TIME) AS VARCHAR) AS DATETIME) ' +
                           '  WHERE TO_CHAR((TO_DATE(' + QuotedStr(FormatDateTime('DD/MM/YYYY', cdsApontamentoDATAFIM.AsDateTime)) + ',''DD/MM/YYYY'') + (((TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORAFIM.AsDateTime))+',''HH24:MI:SS''),''HH24''))*3600) + (TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORAFIM.AsDateTime))+',''HH24:MI:SS''),''MI''))*60) + (TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORAFIM.AsDateTime))+',''HH24:MI:SS''),''SS''))))/86400)),''DD/MM/YYYY HH24:MI:SS'') >= TO_CHAR((TRUNC(DATA) + (((TO_NUMBER(TO_CHAR(HORA,''HH24''))*3600) + (TO_NUMBER(TO_CHAR(HORA,''MI''))*60) + (TO_NUMBER(TO_CHAR(HORA,''SS''))))/86400)),''DD/MM/YYYY HH24:MI:SS'')' +
                           //'   AND  CAST(' + QuotedStr(FormatDateTime('YYYY-MM-DD', cdsApontamentoDATAFIM.AsDateTime) + ' ' + FormatDateTime('HH:NN:SS', cdsApontamentoHORAFIM.AsDateTime)) +' AS DATETIME) <= CAST(CAST(CAST(DATAFIM AS DATE) AS VARCHAR) + '' '' + CAST(CAST(HORAFIM AS TIME) AS VARCHAR) AS DATETIME)) ' +
                           '   AND  TO_CHAR((TO_DATE(' + QuotedStr(FormatDateTime('DD/MM/YYYY', cdsApontamentoDATAFIM.AsDateTime)) + ',''DD/MM/YYYY'') + (((TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORAFIM.AsDateTime))+',''HH24:MI:SS''),''HH24''))*3600) + (TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORAFIM.AsDateTime))+',''HH24:MI:SS''),''MI''))*60) + (TO_NUMBER(TO_CHAR(TO_DATE('+QuotedStr(FormatDateTime('HH:NN:SS', cdsApontamentoHORAFIM.AsDateTime))+',''HH24:MI:SS''),''SS''))))/86400)),''DD/MM/YYYY HH24:MI:SS'') <= TO_CHAR((TRUNC(DATAFIM) + (((TO_NUMBER(TO_CHAR(HORAFIM,''HH24''))*3600) + (TO_NUMBER(TO_CHAR(HORAFIM,''MI''))*60) + (TO_NUMBER(TO_CHAR(HORAFIM,''SS''))))/86400)),''DD/MM/YYYY HH24:MI:SS'')' +
                           '   AND IDCRMORDEMSERVICOAPONTAMENTO <> ' + IntToStr(cdsApontamentoIDCRMORDEMSERVICOAPONTAMENTO.AsInteger) +
                           '   AND IDCRMORDEMSERVICO = ' + cdsOrdemServicoIDCRMORDEMSERVICO.AsString +
                           '   AND IDCRMMAODEOBRA = ' + cdsApontamentoIDCRMMAODEOBRA.AsString +
                           '   AND CODCOLIGADA = ' + cdsApontamentoCODCOLIGADA.AsString;
    sqlAux1.Open;

    Result := not sqlAux1.IsEmpty;
  end;
end;

procedure TfrmCadOrdemServicoApontamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  with dmOrdemServico do
  begin
    cdsApontamento.Close;
    sqlApontamento.Params[0].AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
    sqlApontamento.Params[1].AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
    sqlApontamento.Params[2].AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
    cdsApontamento.Open;
  end;

  frmCadOrdemServicoApontamento := Nil;
  Action := caFree;
end;

procedure TfrmCadOrdemServicoApontamento.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

procedure TfrmCadOrdemServicoApontamento.FormShow(Sender: TObject);
begin
  dbedt_IDCRMMAODEOBRA.SetFocus;
end;

function TfrmCadOrdemServicoApontamento.fValidaCampos: Boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbedt_IDCRMMAODEOBRA.Text) = '' then
    Erro := Erro + 'Mão de Obra' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end
  else if dmOrdemServico.cdsApontamentoQUANTIDADE.AsFloat <= 0 then
  begin
    Application.MessageBox('Atenção, quantidade inválida!', 'CRMi', MB_ICONWARNING);
    Result := False;
  end
  else if ExisteApontamentoConcorrente then
  begin
    Application.MessageBox('Atenção, existe(m) horário(s) concorrente(s) lançado(s)!', 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

end.
