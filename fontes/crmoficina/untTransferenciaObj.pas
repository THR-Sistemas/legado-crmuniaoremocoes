unit untTransferenciaObj;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.Mask,
  Vcl.ExtCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Data.DB,
  Datasnap.DBClient, Data.FMTBcd, Data.SqlExpr, Datasnap.Provider;

type
  TfrmTransferenciaObj = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    Label5: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Panel3: TPanel;
    dbePrefixo: TDBEdit;
    Label6: TLabel;
    Label39: TLabel;
    dbedit_CODCCUSTO: TDBEdit;
    dbeditCCUSTO_NOME: TDBEdit;
    Label41: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    edtPrefixo: TEdit;
    edtFilial: TEdit;
    EdtCentroCusto: TEdit;
    edtCentroCustoDesc: TEdit;
    cdsDados: TClientDataSet;
    cdsDadosPREFIXO: TStringField;
    cdsDadosCODFILIAL: TIntegerField;
    cdsDadosCODCCUSTO: TStringField;
    cdsDadosDESCRICAOCCUSTO: TStringField;
    dtsDados: TDataSource;
    lcbFilial: TDBLookupComboBox;
    dspFilial: TDataSetProvider;
    cdsFilial: TClientDataSet;
    cdsFilialCODFILIAL: TFMTBCDField;
    cdsFilialNOMEFANTASIA: TWideStringField;
    sqlFilial: TSQLDataSet;
    sqlFilialCODFILIAL: TFMTBCDField;
    sqlFilialNOMEFANTASIA: TWideStringField;
    dtsFilial: TDataSource;
    sqlHistorico: TSQLDataSet;
    sqlHistoricoCODCOLIGADA: TFMTBCDField;
    sqlHistoricoIDCRMOBJETO: TFMTBCDField;
    sqlHistoricoIDHISTORICO: TFMTBCDField;
    sqlHistoricoPREFIXO: TWideStringField;
    sqlHistoricoUSUARIO: TWideStringField;
    sqlHistoricoDATACADASTRO: TSQLTimeStampField;
    sqlHistoricoCODFILIAL: TFMTBCDField;
    sqlHistoricoCODCCUSTO: TWideStringField;
    dspHistorico: TDataSetProvider;
    cdsHistorico: TClientDataSet;
    cdsHistoricoCODCOLIGADA: TFMTBCDField;
    cdsHistoricoIDCRMOBJETO: TFMTBCDField;
    cdsHistoricoIDHISTORICO: TFMTBCDField;
    cdsHistoricoPREFIXO: TWideStringField;
    cdsHistoricoUSUARIO: TWideStringField;
    cdsHistoricoDATACADASTRO: TSQLTimeStampField;
    cdsHistoricoCODFILIAL: TFMTBCDField;
    cdsHistoricoCODCCUSTO: TWideStringField;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure dbedit_CODCCUSTOExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTransferenciaObj: TfrmTransferenciaObj;

implementation

uses udmObjeto, udmPrincipal, untFuncoes, untVisaoObjeto;

{$R *.dfm}

procedure TfrmTransferenciaObj.btnCancelarClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmTransferenciaObj.btnConfirmarClick(Sender: TObject);
var
  id : integer;
begin
  if cdsDadosPREFIXO.AsString = '' then
  begin
    Application.MessageBox(PChar('Prefixo não informado'), 'CRMi', MB_ICONWARNING);
    exit;
  end;

  if cdsDadosCODFILIAL.AsString = '' then
  begin
    Application.MessageBox(PChar('Filial não informada'), 'CRMi', MB_ICONWARNING);
    exit;
  end;

  if cdsDadosCODCCUSTO.AsString = '' then
  begin
    Application.MessageBox(PChar('Centro de Custo não informado'), 'CRMi', MB_ICONWARNING);
    exit;
  end;

  //Atualizamos no Objeto.
  pExec(' UPDATE CRMOBJETO SET PREFIXO ='+ QuotedStr(cdsDadosPREFIXO.AsString) +
        ' , CODFILIAL ='+ cdsDadosCODFILIAL.AsString +
        ' , CODCCUSTO ='+ QuotedStr(cdsDadosCODCCUSTO.AsString) +
        ' WHERE CODCOLIGADA = '+ IntToStr(fGetColigada) +
        ' AND IDCRMOBJETO ='+ dmObjeto.cdsObjetoIDCRMOBJETO.AsString );

  // Alimentamos o histórico

  //ultimo id historico
  with dmPrincipal do
  begin
    sqlAux2.Close;
    sqlAux2.CommandText := ' SELECT  NVL(MAX(IDHISTORICO),0) + 1 ID '+
                           ' FROM CRMHISTPREFIXO                    '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                           ' AND IDCRMOBJETO ='+ dmObjeto.cdsObjetoIDCRMOBJETO.AsString;
    sqlAux2.Open;
    if not sqlAux2.IsEmpty then
      id := sqlAux2.FieldByName('ID').AsInteger
    else
      id := 1;
  end;


  cdsHistorico.Close;
  sqlHistorico.Params[0].AsInteger := fGetColigada;
  sqlHistorico.Params[1].AsInteger := dmObjeto.cdsObjetoIDCRMOBJETO.AsInteger;
  cdsHistorico.Open;

  cdsHistorico.Append;
  cdsHistoricoCODCOLIGADA.AsInteger := fGetColigada;
  cdsHistoricoIDCRMOBJETO.AsInteger := dmObjeto.cdsObjetoIDCRMOBJETO.AsInteger;
  cdsHistoricoIDHISTORICO.AsInteger := id;
  cdsHistoricoPREFIXO.AsString := cdsDadosPREFIXO.AsString;
  cdsHistoricoUSUARIO.AsString := fGetNomeUsuario;
  cdsHistoricoDATACADASTRO.AsDateTime := now;
  cdsHistoricoCODFILIAL.AsInteger := cdsDadosCODFILIAL.AsInteger;
  cdsHistoricoCODCCUSTO.AsString := cdsDadosCODCCUSTO.AsString;
  cdsHistorico.Post;
  cdsHistorico.ApplyUpdates(0);

  Application.MessageBox(PChar('Transferência Realizada com Sucesso!'), 'CRMi', MB_ICONINFORMATION);
  frmVisaoObjeto.pRefresh;
  self.Close;
end;

procedure TfrmTransferenciaObj.dbedit_CODCCUSTOExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    Pesquisa(cdsDados, 'GCCUSTO','CODCCUSTO',['CODCCUSTO','DESCRICAOCCUSTO'],['CODCCUSTO','NOME'],
    ['Código','Nome'], ' AND ATIVO = ''T'' ', Sender, false, True);

  dbedit_CODCCUSTO.Modified := false;
  dbeditCCUSTO_NOME.Modified := false;
end;

procedure TfrmTransferenciaObj.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  cdsDados.EmptyDataSet;
  cdsDados.Close;

  frmTransferenciaObj := nil;
  action := caFree;
end;

procedure TfrmTransferenciaObj.FormShow(Sender: TObject);
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT A.PREFIXO, B.NOMEFANTASIA FILIAL, C.CODCCUSTO, C.NOME CENTROCUSTO '+
                           ' FROM CRMOBJETO A '+
                           ' INNER JOIN GFILIAL B ON A.CODCOLIGADA = B.CODCOLIGADA AND A.CODFILIAL = B.CODFILIAL '+
                           ' INNER JOIN GCCUSTO C ON C.CODCOLIGADA = A.CODCOLIGADA AND C.CODCCUSTO = A.CODCCUSTO '+
                           ' WHERE A.CODCOLIGADA ='+ IntToStr(fGetColigada) +
                           ' AND A.IDCRMOBJETO ='+ dmObjeto.cdsObjetoIDCRMOBJETO.AsString ;
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      edtPrefixo.Text := sqlAux1.FieldByName('PREFIXO').AsString;
      edtFilial.Text := sqlAux1.FieldByName('FILIAL').AsString;
      EdtCentroCusto.Text := sqlAux1.FieldByName('CODCCUSTO').AsString;
      edtCentroCustoDesc.Text := sqlAux1.FieldByName('CENTROCUSTO').AsString;
    end;
  end;
  cdsDados.CreateDataSet;
  cdsDados.Append;

  cdsFilial.Close;
  sqlFilial.Params[0].AsInteger := fGetColigada;
  cdsFilial.Open;
end;

end.
