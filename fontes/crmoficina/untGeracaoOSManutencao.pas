unit untGeracaoOSManutencao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls;

type
  TfrmGeracaoOSManutencao = class(TForm)
    Panel2: TPanel;
    Label4: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pnlTrabalho: TPanel;
    Label32: TLabel;
    Label1: TLabel;
    dbedtMAODEOBRA_IDCRMMAODEOBRA: TDBEdit;
    dbedtMAODEOBRA_NOME: TDBEdit;
    dbedtFILIAL_CODFILIAL: TDBEdit;
    dbedtFILIAL_NOMEFANTASIA: TDBEdit;
    Label2: TLabel;
    dbedtCENTROCUSTO_CODCCUSTO: TDBEdit;
    dbedtCENTROCUSTO_NOME: TDBEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    function fValidaCampos: Boolean;
    procedure FormShow(Sender: TObject);
    procedure dbedtMAODEOBRA_IDCRMMAODEOBRAExit(Sender: TObject);
    procedure dbedtCENTROCUSTO_CODCCUSTOExit(Sender: TObject);
    procedure dbedtFILIAL_CODFILIALExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGeracaoOSManutencao: TfrmGeracaoOSManutencao;

implementation

{$R *.dfm}

uses untVisaoManutencaoPreventiva, udmPrincipal, untFuncoes,
  udmManutencaoPreventiva;

procedure TfrmGeracaoOSManutencao.btnCancelarClick(Sender: TObject);
begin
  frmGeracaoOSManutencao.Close;
end;

procedure TfrmGeracaoOSManutencao.btnConfirmarClick(Sender: TObject);
var i, idOS : Integer;
begin
  if (not fValidaCampos) or (Application.MessageBox('Confirma a geração da(s) Ordem(ns) de Serviço?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with frmVisaoManutencaoPreventiva do
  begin
    for i := 0 to Pred(cxGrid1DBTableView1.DataController.GetSelectedCount) do
    begin
      cxGrid1DBTableView1.DataController.GetSelectedRowIndex(0);

      with dmPrincipal do
      begin
        try
          idOS := GeraCodigo('IDCRMORDEMSERVICO');

          pExec('INSERT INTO CRMORDEMSERVICO(CODCOLIGADA, ' +
                                 '                            IDCRMORDEMSERVICO, ' +
                                 '                            IDCRMMAODEOBRA, ' +
                                 '                            CODFILIAL, ' +
                                 '                            CODCCUSTO, ' +
                                 '                            TIPO, ' +
                                 '                            CLASSE, ' +
                                 '                            DATAEMISSAO, ' +
                                 '                            DATAABERTURA, ' +
                                 '                            IDCRMOBJETO, ' +
                                 '                            INDICADORUSO, ' +
                                 '                            DATACRIACAO, ' +
                                 '                            USUARIOCRIACAO, ' +
                                 '                            DATAALTERACAO, ' +
                                 '                            USUARIOALTERACAO) ' +
                                 '                            VALUES ' +
                                 '                            ( ' +
                                                              IntToStr(fGetColigada) + ', ' +
                                                              IntToStr(idOS) + ', ' +
                                                              dmManutencaoPreventiva.cdsOrdemServicoIDCRMMAODEOBRA.AsString + ', ' +
                                                              dmManutencaoPreventiva.cdsOrdemServicoCODFILIAL.AsString + ', ' +
                                                              QuotedStr(dmManutencaoPreventiva.cdsOrdemServicoCODCCUSTO.AsString) + ', ' +
                                                              QuotedStr('I') + ', ' +
                                                              QuotedStr('P') + ', ' +
                                                              'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY', Now)) + ',''DD/MM/YYYY''), ' +
                                                              'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY', Now)) + ',''DD/MM/YYYY''), ' +
                                                              dmManutencaoPreventiva.cdsManutencaoPreventivaIDCRMOBJETO.AsString + ', ' +
                                                              dmManutencaoPreventiva.cdsManutencaoPreventivaPOSICAOATUALINDICADORUSO.AsString + ', ' +
                                                              'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY HH:NN:SS', Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                              QuotedStr(fGetNomeUsuario) + ', ' +
                                                              'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY HH:NN:SS', Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                              QuotedStr(fGetNomeUsuario) +
                                 '                            )');
          sqlAux2.Close;
          sqlAux2.CommandText := ' SELECT * FROM CRMPLANOMANUTENCAOPRODUTO WHERE IDCRMPLANOMANUTENCAO = ' + dmManutencaoPreventiva.cdsManutencaoPreventivaIDCRMPLANOMANUTENCAO.AsString + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
          sqlAux2.Open;

          while not sqlAux2.Eof do
          begin
            pExec(' INSERT INTO CRMORDEMSERVICOPRODUTO(CODCOLIGADA, ' +
                                   '                                    IDCRMORDEMSERVICOPRODUTO, ' +
                                   '                                    IDCRMORDEMSERVICO, ' +
                                   '                                    STATUS, ' +
                                   '                                    IDPRD, ' +
                                   '                                    CODUND, ' +
                                   '                                    CODLOC, ' +
                                   '                                    QUANTIDADE, ' +
                                   '                                    DATACRIACAO, ' +
                                   '                                    USUARIOCRIACAO, ' +
                                   '                                    DATAALTERACAO, ' +
                                   '                                    USUARIOALTERACAO) ' +
                                   '                                    VALUES ( ' +
                                                                        IntToStr(fGetColigada) + ', ' +
                                                                        IntToStr(GeraCodigo('IDCRMORDEMSERVICOPRODUTO')) + ', ' +
                                                                        IntToStr(idOS) + ', ' +
                                                                        QuotedStr('P') + ', ' +
                                                                        sqlAux2.FieldByName('IDPRD').AsString + ', ' +
                                                                        QuotedStr(sqlAux2.FieldByName('CODUND').AsString) + ', ' +
                                                                        QuotedStr(sqlAux2.FieldByName('CODLOC').AsString) + ', ' +
                                                                        FormataFloatSQL(sqlAux2.FieldByName('QUANTIDADE').AsFloat) + ', ' +
                                                                        'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY', Now)) + ',''DD/MM/YYYY''), ' +
                                                                        QuotedStr(fGetNomeUsuario) + ', ' +
                                                                        'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY', Now)) + ',''DD/MM/YYYY''), ' +
                                                                        QuotedStr(fGetNomeUsuario) + ')');
            sqlAux2.Next;
          end;
        except on e: exception do
          Application.MessageBox(PChar('Erro - ' + e.Message),'CRMi', MB_ICONERROR);
        end;
      end;
    end;

    Application.MessageBox('Processo finalizado!', 'CRMi', MB_ICONINFORMATION);
    btnCancelarClick(Nil);
  end;
end;

procedure TfrmGeracaoOSManutencao.dbedtCENTROCUSTO_CODCCUSTOExit(
  Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmManutencaoPreventiva.cdsOrdemServico, 'GCCUSTO','CODCCUSTO',['CODCCUSTO','NOMECENTROCUSTO'],['CODCCUSTO','NOME'],['Código','Nome'], '', Sender, false, True);

  dbedtCENTROCUSTO_CODCCUSTO.Modified := false;
  dbedtCENTROCUSTO_NOME.Modified := false;
end;

procedure TfrmGeracaoOSManutencao.dbedtFILIAL_CODFILIALExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmManutencaoPreventiva.cdsOrdemServico, 'GFILIAL','CODFILIAL',['CODFILIAL','NOMEFILIAL'],['CODFILIAL','NOMEFANTASIA'],['Código','Nome'], '', Sender, false, True);

  dbedtFILIAL_CODFILIAL.Modified := false;
  dbedtFILIAL_NOMEFANTASIA.Modified := false;
end;

procedure TfrmGeracaoOSManutencao.dbedtMAODEOBRA_IDCRMMAODEOBRAExit(
  Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(dmManutencaoPreventiva.cdsOrdemServico, 'CRMMAODEOBRA','IDCRMMAODEOBRA',['IDCRMMAODEOBRA','NOMEMAODEOBRA'],['IDCRMMAODEOBRA','NOME'],['Código','Nome'], '', Sender, false, True);

  dbedtMAODEOBRA_IDCRMMAODEOBRA.Modified := false;
  dbedtMAODEOBRA_NOME.Modified := false;
end;

procedure TfrmGeracaoOSManutencao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmGeracaoOSManutencao := Nil;
  Action := caFree;
end;

procedure TfrmGeracaoOSManutencao.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btnCancelarClick(Nil);
end;

procedure TfrmGeracaoOSManutencao.FormShow(Sender: TObject);
begin
  dbedtMAODEOBRA_IDCRMMAODEOBRA.SetFocus;
end;

function TfrmGeracaoOSManutencao.fValidaCampos: Boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbedtMAODEOBRA_NOME.Text) = '' then
    Erro := Erro + 'Funcionário' + #13;

  if Trim(dbedtFILIAL_NOMEFANTASIA.Text) = '' then
    Erro := Erro + 'Filial' + #13;

  if Trim(dbedtCENTROCUSTO_NOME.Text) = '' then
    Erro := Erro + 'Centro de Custo' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

end.
