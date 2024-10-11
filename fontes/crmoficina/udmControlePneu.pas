unit udmControlePneu;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmControlePneu = class(TDataModule)
    dspPneu: TDataSetProvider;
    cdsPneu: TClientDataSet;
    sqlPneu: TSQLDataSet;
    dtsPneu: TDataSource;
    dspObjeto: TDataSetProvider;
    cdsObjeto: TClientDataSet;
    sqlObjeto: TSQLDataSet;
    dtsObjeto: TDataSource;
    sqlAux1: TSQLDataSet;
    sqlAux2: TSQLDataSet;
    sqlPneuCODCOLIGADA: TFMTBCDField;
    sqlPneuIDCRMPNEU: TFMTBCDField;
    sqlPneuNUMEROFOGO: TWideStringField;
    sqlPneuSERIE: TWideStringField;
    sqlPneuIDCRMMARCAPNEU: TFMTBCDField;
    sqlPneuIDCRMTIPO: TFMTBCDField;
    sqlPneuIDCRMDIMENSAO: TFMTBCDField;
    sqlPneuIDCRMDESENHO: TFMTBCDField;
    sqlPneuIDCRMTIPOAVARIA: TFMTBCDField;
    sqlPneuLOCAL: TWideStringField;
    sqlPneuFLAGPNEUNOVO: TWideStringField;
    sqlPneuFLAGPNEUJAUTILIZACAO: TWideStringField;
    sqlPneuNUMEROVIDAS: TFMTBCDField;
    sqlPneuKMACUMULADA: TFMTBCDField;
    sqlPneuGASTORECAPAGEM: TFMTBCDField;
    sqlPneuGASTOBORRACHARIA: TFMTBCDField;
    sqlPneuTIPOBORRACHA: TWideStringField;
    sqlPneuCODCFO: TWideStringField;
    sqlPneuDATACOMPRA: TSQLTimeStampField;
    sqlPneuNOTAFISCAL: TWideStringField;
    sqlPneuPRECO: TFMTBCDField;
    sqlPneuCUSTOREPOSICAO: TFMTBCDField;
    sqlPneuDOT: TWideStringField;
    sqlPneuTEMPOGARANTIA: TFMTBCDField;
    sqlPneuDATACRIACAO: TSQLTimeStampField;
    sqlPneuUSUARIOCRIACAO: TWideStringField;
    sqlPneuDATAALTERACAO: TSQLTimeStampField;
    sqlPneuUSUARIOALTERACAO: TWideStringField;
    sqlPneuSTATUS: TWideStringField;
    sqlPneuIDCRMOBJETO: TFMTBCDField;
    sqlPneuPOSICAOOBJETO: TFMTBCDField;
    sqlPneuNOMEFORNECEDOR: TWideStringField;
    sqlPneuDESCRICAOMARCA: TWideStringField;
    sqlPneuDESCRICAOTIPO: TWideStringField;
    sqlPneuDESCRICAODIMENSAO: TWideStringField;
    sqlPneuDESCRICAODESENHO: TWideStringField;
    sqlPneuDESCRICAOAVARIA: TWideStringField;
    sqlPneuDESCRICAOSTATUS: TWideStringField;
    cdsPneuCODCOLIGADA: TFMTBCDField;
    cdsPneuIDCRMPNEU: TFMTBCDField;
    cdsPneuNUMEROFOGO: TWideStringField;
    cdsPneuSERIE: TWideStringField;
    cdsPneuIDCRMMARCAPNEU: TFMTBCDField;
    cdsPneuIDCRMTIPO: TFMTBCDField;
    cdsPneuIDCRMDIMENSAO: TFMTBCDField;
    cdsPneuIDCRMDESENHO: TFMTBCDField;
    cdsPneuIDCRMTIPOAVARIA: TFMTBCDField;
    cdsPneuLOCAL: TWideStringField;
    cdsPneuFLAGPNEUNOVO: TWideStringField;
    cdsPneuFLAGPNEUJAUTILIZACAO: TWideStringField;
    cdsPneuNUMEROVIDAS: TFMTBCDField;
    cdsPneuKMACUMULADA: TFMTBCDField;
    cdsPneuGASTORECAPAGEM: TFMTBCDField;
    cdsPneuGASTOBORRACHARIA: TFMTBCDField;
    cdsPneuTIPOBORRACHA: TWideStringField;
    cdsPneuCODCFO: TWideStringField;
    cdsPneuDATACOMPRA: TSQLTimeStampField;
    cdsPneuNOTAFISCAL: TWideStringField;
    cdsPneuPRECO: TFMTBCDField;
    cdsPneuCUSTOREPOSICAO: TFMTBCDField;
    cdsPneuDOT: TWideStringField;
    cdsPneuTEMPOGARANTIA: TFMTBCDField;
    cdsPneuDATACRIACAO: TSQLTimeStampField;
    cdsPneuUSUARIOCRIACAO: TWideStringField;
    cdsPneuDATAALTERACAO: TSQLTimeStampField;
    cdsPneuUSUARIOALTERACAO: TWideStringField;
    cdsPneuSTATUS: TWideStringField;
    cdsPneuIDCRMOBJETO: TFMTBCDField;
    cdsPneuPOSICAOOBJETO: TFMTBCDField;
    cdsPneuNOMEFORNECEDOR: TWideStringField;
    cdsPneuDESCRICAOMARCA: TWideStringField;
    cdsPneuDESCRICAOTIPO: TWideStringField;
    cdsPneuDESCRICAODIMENSAO: TWideStringField;
    cdsPneuDESCRICAODESENHO: TWideStringField;
    cdsPneuDESCRICAOAVARIA: TWideStringField;
    cdsPneuDESCRICAOSTATUS: TWideStringField;
    sqlObjetoCODCOLIGADA: TFMTBCDField;
    sqlObjetoIDCRMOBJETO: TFMTBCDField;
    sqlObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    sqlObjetoDESCRICAO: TWideStringField;
    sqlObjetoATIVO: TWideStringField;
    sqlObjetoDATACRIACAO: TSQLTimeStampField;
    sqlObjetoUSUARIOCRIACAO: TWideStringField;
    sqlObjetoDATAALTERACAO: TSQLTimeStampField;
    sqlObjetoUSUARIOALTERACAO: TWideStringField;
    sqlObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    sqlObjetoNUMEROFROTA: TWideStringField;
    sqlObjetoPREFIXO: TWideStringField;
    sqlObjetoPLACA: TWideStringField;
    sqlObjetoCODFAB: TWideStringField;
    sqlObjetoESTADOCONSERVACAO: TWideStringField;
    sqlObjetoTRANSMISSAO: TWideStringField;
    sqlObjetoDIFERENCIAL: TWideStringField;
    sqlObjetoANOFABRICACAO: TWideStringField;
    sqlObjetoANOMODELO: TWideStringField;
    sqlObjetoDATACOMPRA: TSQLTimeStampField;
    sqlObjetoDATAVENDA: TSQLTimeStampField;
    sqlObjetoVALORCOMPRA: TFMTBCDField;
    sqlObjetoVALORVENDA: TFMTBCDField;
    sqlObjetoKMINICIAL: TFMTBCDField;
    sqlObjetoMEDIDAPNEU: TWideStringField;
    sqlObjetoTIPOCARROCERIA: TWideStringField;
    sqlObjetoPOTENCIAMOTOR: TWideStringField;
    sqlObjetoMARCAMOTOR: TWideStringField;
    sqlObjetoMODELOMOTOR: TWideStringField;
    sqlObjetoRENAVAM: TWideStringField;
    sqlObjetoCHASSI: TWideStringField;
    sqlObjetoMEDIACONSUMO: TFMTBCDField;
    sqlObjetoMARGEMERROCONSUMO: TFMTBCDField;
    sqlObjetoCHAPA: TWideStringField;
    sqlObjetoOBSERVACAO: TMemoField;
    sqlObjetoCODFILIAL: TFMTBCDField;
    sqlObjetoINDICADOR: TFMTBCDField;
    sqlObjetoIDCRMOBJETOPAI: TFMTBCDField;
    sqlObjetoCODCCUSTO: TWideStringField;
    sqlObjetoCODUNDPNEU: TWideStringField;
    sqlObjetoDESCRICAOTIPOOBJETO: TWideStringField;
    sqlObjetoNOMECHAPA: TWideStringField;
    cdsObjetoCODCOLIGADA: TFMTBCDField;
    cdsObjetoIDCRMOBJETO: TFMTBCDField;
    cdsObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    cdsObjetoDESCRICAO: TWideStringField;
    cdsObjetoATIVO: TWideStringField;
    cdsObjetoDATACRIACAO: TSQLTimeStampField;
    cdsObjetoUSUARIOCRIACAO: TWideStringField;
    cdsObjetoDATAALTERACAO: TSQLTimeStampField;
    cdsObjetoUSUARIOALTERACAO: TWideStringField;
    cdsObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    cdsObjetoNUMEROFROTA: TWideStringField;
    cdsObjetoPREFIXO: TWideStringField;
    cdsObjetoPLACA: TWideStringField;
    cdsObjetoCODFAB: TWideStringField;
    cdsObjetoESTADOCONSERVACAO: TWideStringField;
    cdsObjetoTRANSMISSAO: TWideStringField;
    cdsObjetoDIFERENCIAL: TWideStringField;
    cdsObjetoANOFABRICACAO: TWideStringField;
    cdsObjetoANOMODELO: TWideStringField;
    cdsObjetoDATACOMPRA: TSQLTimeStampField;
    cdsObjetoDATAVENDA: TSQLTimeStampField;
    cdsObjetoVALORCOMPRA: TFMTBCDField;
    cdsObjetoVALORVENDA: TFMTBCDField;
    cdsObjetoKMINICIAL: TFMTBCDField;
    cdsObjetoMEDIDAPNEU: TWideStringField;
    cdsObjetoTIPOCARROCERIA: TWideStringField;
    cdsObjetoPOTENCIAMOTOR: TWideStringField;
    cdsObjetoMARCAMOTOR: TWideStringField;
    cdsObjetoMODELOMOTOR: TWideStringField;
    cdsObjetoRENAVAM: TWideStringField;
    cdsObjetoCHASSI: TWideStringField;
    cdsObjetoMEDIACONSUMO: TFMTBCDField;
    cdsObjetoMARGEMERROCONSUMO: TFMTBCDField;
    cdsObjetoCHAPA: TWideStringField;
    cdsObjetoOBSERVACAO: TMemoField;
    cdsObjetoCODFILIAL: TFMTBCDField;
    cdsObjetoINDICADOR: TFMTBCDField;
    cdsObjetoIDCRMOBJETOPAI: TFMTBCDField;
    cdsObjetoCODCCUSTO: TWideStringField;
    cdsObjetoCODUNDPNEU: TWideStringField;
    cdsObjetoDESCRICAOTIPOOBJETO: TWideStringField;
    cdsObjetoNOMECHAPA: TWideStringField;
    sqlAux3: TSQLDataSet;
    sqlPneuCODFILIAL: TFMTBCDField;
    sqlPneuFILIAL: TWideStringField;
    cdsPneuCODFILIAL: TFMTBCDField;
    cdsPneuFILIAL: TWideStringField;
    sqlPneuOBJETO: TWideStringField;
    sqlPneuCENTROCUSTOOBJETO: TWideStringField;
    cdsPneuOBJETO: TWideStringField;
    cdsPneuCENTROCUSTOOBJETO: TWideStringField;
    procedure dtsObjetoDataChange(Sender: TObject; Field: TField);
    procedure cdsObjetoBeforeOpen(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure dtsPneuDataChange(Sender: TObject; Field: TField);
    procedure AlimentaHistoricoPneu(IdPneu: Integer; StatusAntigo: String; DescricaoAntigo: String; StatusNovo: String;
                                    DescricaoNovo: String; KmAcumulada: Integer; PosicaoAntiga: Integer;
                                    PosicaoNova: Integer; ObjetoAntigo: Integer; ObjetoNovo: Integer; dataTroca : TDateTime; idTipoRecapagem : Integer = 0);
    function CampoInfoPneu(Campo: String; IdPneu: Integer): String;
    procedure AlimentaHistoricoVidaPneu(IdPneu: Integer; Vida: Integer; Indicador: Real; CodUnd: String; Usuario: String; Data: TDateTime; idTipoRecapagem : Integer = 0);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlPadraoPneu : String;
   // dataTroca : TDateTime;
    KmTroca : integer;
  end;

var
  dmControlePneu: TdmControlePneu;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untVisaoControlePneu, untFuncoes, udmPrincipal;

{$R *.dfm}

procedure TdmControlePneu.AlimentaHistoricoPneu(IdPneu: Integer; StatusAntigo,
  DescricaoAntigo, StatusNovo, DescricaoNovo: String; KmAcumulada, PosicaoAntiga,
  PosicaoNova, ObjetoAntigo, ObjetoNovo: Integer; dataTroca : TDateTime;
  idTipoRecapagem : Integer = 0);
var
  Codigo: String;
  qryAux, qryAux2 : TSQLQuery;
  Km : Double;
  numRecapagem : integer;
begin
  Codigo := IntToStr(GeraCodigo('IDCRMPNEUHISTORICO'));

  if (StatusAntigo = 'O') or (StatusAntigo = 'E') then
    Km := KmAcumulada
  else if StatusAntigo = 'R' then
    KM := 0
  else
  begin
    CriaQuery(qryAux);
    qryAux.CommandText := ' SELECT NVL(SUM(KM),0) KM '+
                          ' FROM CRMPNEUINDICADOR    '+
                          ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                          ' AND IDCRMPNEU ='+ IntToStr(IdPneu);
    qryAux.Open;
    Km := qryAux.FieldByName('KM').AsFloat;
  end;

  pExec(' INSERT INTO CRMPNEUHISTORICO(' +
             ' CODCOLIGADA, ' +
             ' IDCRMPNEUHISTORICO, ' +
             ' IDCRMPNEU, ' +
             ' STATUSANTIGO, ' +
             ' DESCRICAOANTIGO, ' +
             ' STATUSNOVO, ' +
             ' DESCRICAONOVO, ' +
             ' DATA, ' +
             ' USUARIO, ' +
             ' POSICAOANTIGA, ' +
             ' POSICAONOVA, ' +
             ' KMACUMULADA, ' +
             ' OBJETOANTIGO, ' +
             ' OBJETONOVO) VALUES (' +
             IntToStr(fGetColigada) + ', ' +
             Codigo + ', ' +
             IntToStr(IdPneu) + ', ' +
             QuotedStr(StatusAntigo) + ', ' +
             QuotedStr(DescricaoAntigo) + ', ' +
             QuotedStr(StatusNovo) + ', ' +
             QuotedStr(DescricaoNovo) + ', ' +
             'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY HH:NN:SS', dataTroca)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
             QuotedStr(fGetNomeUsuario) + ', ' +
             IntToStr(PosicaoAntiga) + ', ' +
             IntToStr(PosicaoNova) + ', ' +
             FloatToStr(Km) + ', ' +
             IntToStr(ObjetoAntigo) + ', ' +
             IntToStr(ObjetoNovo) + ')');

  pExec(' UPDATE CRMPNEUHISTORICO SET POSICAOANTIGA = NULL WHERE POSICAOANTIGA = 0 AND ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMPNEUHISTORICO = ' + Codigo);
  pExec(' UPDATE CRMPNEUHISTORICO SET POSICAONOVA = NULL WHERE POSICAONOVA = 0 AND ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMPNEUHISTORICO = ' + Codigo);
  pExec(' UPDATE CRMPNEUHISTORICO SET OBJETOANTIGO = NULL WHERE OBJETOANTIGO = 0 AND ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMPNEUHISTORICO = ' + Codigo);
  pExec(' UPDATE CRMPNEUHISTORICO SET OBJETONOVO = NULL WHERE OBJETONOVO = 0 AND ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMPNEUHISTORICO = ' + Codigo);

  if idTipoRecapagem > 0 then
  begin
    CriaQuery(qryAux2);
    qryAux2.CommandText := ' SELECT COUNT(IDCRMPNEUHISTORICO) RECAPAGENS '+
                           ' FROM CRMPNEUHISTORICO '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                           ' AND IDCRMPNEU ='+ IntToStr(IdPneu) +
                           ' AND STATUSNOVO = ''R'' ';
    qryAux2.Open;
    if not qryAux2.IsEmpty then
      numRecapagem := qryAux2.FieldByName('RECAPAGENS').AsInteger
    else
      numRecapagem := 0;

    qryAux2.Free;

    pExec(' UPDATE CRMPNEUHISTORICO SET IDTIPORECAPAGEM = ' + intToStr(idTipoRecapagem)  +
          ' , RECAPAGEM = '+ intToStr(numRecapagem) +
          ' WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) '+
          ' AND IDCRMPNEUHISTORICO = ' + Codigo);

    pExec(' DELETE FROM CRMPNEUINDICADOR '  +
          ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
          ' AND IDCRMPNEU ='+ IntToStr(IdPneu));
  end;

end;

procedure TdmControlePneu.cdsObjetoBeforeOpen(DataSet: TDataSet);
begin
  if frmVisaoControlePneu <> Nil then
    frmVisaoControlePneu.lbObjeto.Caption := 'Nenhum Objeto Selecionado';
end;

procedure TdmControlePneu.DataModuleCreate(Sender: TObject);
begin
  sqlPadraoPneu := ' SELECT A.*, ' +
                   '        B.NOMEFANTASIA NOMEFORNECEDOR, ' +
                   '        C.DESCRICAO DESCRICAOMARCA, ' +
                   '        D.DESCRICAO DESCRICAOTIPO, ' +
                   '        E.DESCRICAO DESCRICAODIMENSAO, ' +
                   '        F.DESCRICAO DESCRICAODESENHO, ' +
                   '        G.DESCRICAO DESCRICAOAVARIA, ' +
                   '        CASE NVL(A.STATUS, '''') ' +
                   '          WHEN ''E'' THEN ''ESTOQUE'' ' +
                   '          WHEN ''S'' THEN ''SUCATA'' ' +
                   '          WHEN ''R'' THEN ''RECAPAGEM'' ' +
                   '          WHEN ''B'' THEN ''BORRACHARIA'' ' +
                   '          WHEN ''O'' THEN ''EM OPERAÇÃO'' ' +
                   '          ELSE ''NÃO DEFINIDO'' ' +
                   '        END AS DESCRICAOSTATUS, ' +
                   ' A.CODFILIAL, '+
                   ' I.NOMEFANTASIA FILIAL, '+
                   ' H.DESCRICAO OBJETO, '+
                   ' H.CODCCUSTO CENTROCUSTOOBJETO '+
                   '   FROM CRMPNEU A LEFT OUTER JOIN FCFO B ON ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) AND A.CODCFO = B.CODCFO ' +
                   '        LEFT OUTER JOIN CRMAVARIAPNEU G ON ((A.CODCOLIGADA = G.CODCOLIGADA) OR (G.CODCOLIGADA = 0)) AND A.IDCRMTIPOAVARIA = G.IDCRMAVARIAPNEU ' +
                   '        LEFT OUTER JOIN GFILIAL I ON I.CODCOLIGADA = A.CODCOLIGADA AND I.CODFILIAL = A.CODFILIAL  '+
                   '        LEFT OUTER JOIN CRMOBJETO H ON ((A.CODCOLIGADA = H.CODCOLIGADA) OR (H.CODCOLIGADA = 0)) '+
                   '                        AND A.IDCRMOBJETO = H.IDCRMOBJETO,                                      '+
                   '        CRMMARCAPNEU C, ' +
                   '        CRMTIPOPNEU D, ' +
                   '        CRMDIMENSAOPNEU E, ' +
                   '        CRMDESENHOPNEU F ' +
                   '  WHERE ((A.CODCOLIGADA = :P_CODCOLIGADA) OR (A.CODCOLIGADA = 0)) ' +
                   '    AND ((A.CODCOLIGADA = C.CODCOLIGADA) OR (C.CODCOLIGADA = 0)) ' +
                   '    AND A.IDCRMMARCAPNEU = C.IDCRMMARCAPNEU ' +
                   '    AND ((A.CODCOLIGADA = D.CODCOLIGADA) OR (D.CODCOLIGADA = 0)) ' +
                   '    AND A.IDCRMTIPO = D.IDCRMTIPOPNEU ' +
                   '    AND ((A.CODCOLIGADA = E.CODCOLIGADA) OR (E.CODCOLIGADA = 0)) ' +
                   '    AND A.IDCRMDIMENSAO = E.IDCRMDIMENSAOPNEU ' +
                   '    AND ((A.CODCOLIGADA = F.CODCOLIGADA) OR (F.CODCOLIGADA = 0)) ' +
                   '    AND A.IDCRMDESENHO = F.IDCRMDESENHOPNEU ';

  cdsPneu.Close;
  sqlPneu.Params[0].AsInteger := -1;
  cdsPneu.Open;

  cdsObjeto.Close;
  sqlObjeto.Params[0].AsInteger := -1;
  cdsObjeto.Open;
end;

procedure TdmControlePneu.dtsObjetoDataChange(Sender: TObject; Field: TField);
begin
  if frmVisaoControlePneu <> Nil then
  begin
    if cdsObjetoIDCRMOBJETO.AsInteger <> 0 then
      frmVisaoControlePneu.lbObjeto.Caption := cdsObjetoPREFIXO.AsString + ' - ' +
                                               cdsObjetoDESCRICAO.AsString +  ' - Placa: ' + cdsObjetoPLACA.AsString
    else
      frmVisaoControlePneu.lbObjeto.Caption := 'Nenhum Objeto Selecionado';

    frmVisaoControlePneu.CarregaLayout;
  end;
end;

procedure TdmControlePneu.dtsPneuDataChange(Sender: TObject; Field: TField);
begin
  if frmVisaoControlePneu <> Nil then
    frmVisaoControlePneu.IdPneu := cdsPneuIDCRMPNEU.AsInteger;
end;

procedure TdmControlePneu.AlimentaHistoricoVidaPneu(IdPneu, Vida: Integer;
  Indicador: Real; CodUnd, Usuario: String; Data: TDateTime; idTipoRecapagem : Integer = 0);
var Codigo: String;
begin
  Codigo := IntToStr(GeraCodigo('IDCRMPNEUHISTORICOVIDA'));

  pExec(' INSERT INTO CRMPNEUHISTORICOVIDA(' +
             ' CODCOLIGADA, ' +
             ' IDCRMPNEUHISTORICOVIDA, ' +
             ' IDCRMPNEU, ' +
             ' VIDA, ' +
             ' INDICADOR, ' +
             ' CODUND, ' +
             ' DATA, ' +
             ' USUARIO) VALUES (' +
             IntToStr(fGetColigada) + ', ' +
             Codigo + ', ' +
             IntToStr(IdPneu) + ', ' +
             IntToStr(Vida) + ', ' +
             IntToStr(Round(Indicador)) + ', ' +
             QuotedStr(CodUnd) + ', ' +
             'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY HH:NN:SS', Data)) + ', ''DD/MM/YYYY HH24:MI:SS''),' +
             QuotedStr(Usuario) + ')');

  if idTipoRecapagem > 0 then
    pExec(' UPDATE CRMPNEUHISTORICOVIDA SET IDTIPORECAPAGEM = ' + intToStr(idTipoRecapagem) +
          ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          ' AND IDCRMPNEUHISTORICOVIDA = ' + Codigo);
end;

function TdmControlePneu.CampoInfoPneu(Campo: String; IdPneu: Integer): String;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT ' + Campo + ' FROM CRMPNEU WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMPNEU = ' + IntToStr(IdPneu);
    sqlAux1.Open;

    Result := sqlAux1.FieldByName(Campo).AsString;
  end;
end;

end.
