unit udmPneu;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmPneu = class(TDataModule)
    dspPneu: TDataSetProvider;
    cdsPneu: TClientDataSet;
    sqlPneu: TSQLDataSet;
    dtsPneu: TDataSource;
    dspHistorico: TDataSetProvider;
    cdsHistorico: TClientDataSet;
    sqlHistorico: TSQLDataSet;
    dsHistorico: TDataSource;
    dspVidas: TDataSetProvider;
    cdsVidas: TClientDataSet;
    sqlVidas: TSQLDataSet;
    dsVidas: TDataSource;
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
    cdsPneuDESCRICAOMARCA: TWideStringField;
    cdsPneuDESCRICAOTIPO: TWideStringField;
    cdsPneuDESCRICAODIMENSAO: TWideStringField;
    cdsPneuDESCRICAODESENHO: TWideStringField;
    cdsPneuDESCRICAOAVARIA: TWideStringField;
    cdsPneuDESCRICAOSTATUS: TWideStringField;
    sqlHistoricoCODCOLIGADA: TFMTBCDField;
    sqlHistoricoIDCRMPNEUHISTORICO: TFMTBCDField;
    sqlHistoricoIDCRMPNEU: TFMTBCDField;
    sqlHistoricoSTATUSANTIGO: TWideStringField;
    sqlHistoricoSTATUSNOVO: TWideStringField;
    sqlHistoricoDATA: TSQLTimeStampField;
    sqlHistoricoUSUARIO: TWideStringField;
    sqlHistoricoDESCRICAOANTIGO: TWideStringField;
    sqlHistoricoDESCRICAONOVO: TWideStringField;
    sqlHistoricoKMACUMULADA: TFMTBCDField;
    sqlHistoricoPOSICAOANTIGA: TFMTBCDField;
    sqlHistoricoPOSICAONOVA: TFMTBCDField;
    sqlHistoricoOBJETOANTIGO: TFMTBCDField;
    sqlHistoricoOBJETONOVO: TFMTBCDField;
    sqlHistoricoDESCRICAOOBJETOANTIGO: TWideStringField;
    sqlHistoricoDESCRICAOOBJETONOVO: TWideStringField;
    cdsHistoricoCODCOLIGADA: TFMTBCDField;
    cdsHistoricoIDCRMPNEUHISTORICO: TFMTBCDField;
    cdsHistoricoIDCRMPNEU: TFMTBCDField;
    cdsHistoricoSTATUSANTIGO: TWideStringField;
    cdsHistoricoSTATUSNOVO: TWideStringField;
    cdsHistoricoDATA: TSQLTimeStampField;
    cdsHistoricoUSUARIO: TWideStringField;
    cdsHistoricoDESCRICAOANTIGO: TWideStringField;
    cdsHistoricoDESCRICAONOVO: TWideStringField;
    cdsHistoricoKMACUMULADA: TFMTBCDField;
    cdsHistoricoPOSICAOANTIGA: TFMTBCDField;
    cdsHistoricoPOSICAONOVA: TFMTBCDField;
    cdsHistoricoOBJETOANTIGO: TFMTBCDField;
    cdsHistoricoOBJETONOVO: TFMTBCDField;
    cdsHistoricoDESCRICAOOBJETOANTIGO: TWideStringField;
    cdsHistoricoDESCRICAOOBJETONOVO: TWideStringField;
    sqlVidasCODCOLIGADA: TFMTBCDField;
    sqlVidasIDCRMPNEUHISTORICOVIDA: TFMTBCDField;
    sqlVidasIDCRMPNEU: TFMTBCDField;
    sqlVidasVIDA: TWideStringField;
    sqlVidasINDICADOR: TFMTBCDField;
    sqlVidasCODUND: TWideStringField;
    sqlVidasDATA: TSQLTimeStampField;
    sqlVidasUSUARIO: TWideStringField;
    cdsVidasCODCOLIGADA: TFMTBCDField;
    cdsVidasIDCRMPNEUHISTORICOVIDA: TFMTBCDField;
    cdsVidasIDCRMPNEU: TFMTBCDField;
    cdsVidasVIDA: TWideStringField;
    cdsVidasINDICADOR: TFMTBCDField;
    cdsVidasCODUND: TWideStringField;
    cdsVidasDATA: TSQLTimeStampField;
    cdsVidasUSUARIO: TWideStringField;
    sqlPneuDESCRICAOLOCALIZACAO: TWideStringField;
    cdsPneuDESCRICAOLOCALIZACAO: TWideStringField;
    sqlPneuNOMEFORNECEDOR: TWideStringField;
    cdsPneuNOMEFORNECEDOR: TWideStringField;
    sqlHistoricoIDTIPORECAPAGEM: TFMTBCDField;
    cdsHistoricoIDTIPORECAPAGEM: TFMTBCDField;
    sqlHistoricoTIPORECAPAGEM: TWideStringField;
    cdsHistoricoTIPORECAPAGEM: TWideStringField;
    sqlVidasTIPORECAPAGEM: TWideStringField;
    cdsVidasTIPORECAPAGEM: TWideStringField;
    qryModeloPneu: TSQLQuery;
    qryModeloPneuDESCRICAO: TWideStringField;
    qryModeloPneuIDCRMMARCAPNEU: TFMTBCDField;
    qryModeloPneuIDCRMMODELOPNEU: TFMTBCDField;
    dtsModeloPneu: TDataSource;
    sqlPneuIDCRMMODELOPNEU: TFMTBCDField;
    cdsPneuIDCRMMODELOPNEU: TFMTBCDField;
    sqlPneuESTEPEATIVO: TFMTBCDField;
    cdsPneuESTEPEATIVO: TFMTBCDField;
    sqlAbastecimento: TSQLDataSet;
    sqlAbastecimentoCODCOLIGADA: TFMTBCDField;
    sqlAbastecimentoIDCRMPNEU: TFMTBCDField;
    sqlAbastecimentoIDCRMIMPORTACAO: TFMTBCDField;
    sqlAbastecimentoKM: TFMTBCDField;
    dspAbastecimento: TDataSetProvider;
    cdsAbastecimento: TClientDataSet;
    cdsAbastecimentoCODCOLIGADA: TFMTBCDField;
    cdsAbastecimentoIDCRMPNEU: TFMTBCDField;
    cdsAbastecimentoIDCRMIMPORTACAO: TFMTBCDField;
    cdsAbastecimentoKM: TFMTBCDField;
    dtsAbastecimento: TDataSource;
    qryKM: TSQLQuery;
    qryKMKM: TFMTBCDField;
    dtsKM: TDataSource;
    sqlPneuCODFILIAL: TFMTBCDField;
    cdsPneuCODFILIAL: TFMTBCDField;
    sqlPneuDESCRICAOFILIAL: TWideStringField;
    cdsPneuDESCRICAOFILIAL: TWideStringField;
    procedure cdsPneuBeforePost(DataSet: TDataSet);
    procedure cdsPneuAfterInsert(DataSet: TDataSet);
    procedure dtsPneuStateChange(Sender: TObject);
    procedure cdsPneuAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure dtsPneuDataChange(Sender: TObject; Field: TField);
    procedure dspPneuGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPneu: TdmPneu;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadPneu, udmPrincipal;

{$R *.dfm}

procedure TdmPneu.cdsPneuAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadPneu <> NIl then
    frmCadPneu.pRefresh;
end;

procedure TdmPneu.cdsPneuAfterInsert(DataSet: TDataSet);
var
  qAux : TSQLQuery;
begin
  cdsPneuCODCOLIGADA.Value := fGetColigada;
  cdsPneuFLAGPNEUNOVO.Value := 'S';
  cdsPneuSTATUS.Value := 'E';
  cdsPneuFLAGPNEUJAUTILIZACAO.Value := 'N';
  cdsPneuNUMEROVIDAS.AsInteger := 0;
  cdsPneuKMACUMULADA.AsInteger := 0;
  cdsPneuDATACRIACAO.AsDateTime := Now;
  cdsPneuUSUARIOCRIACAO.Value := fGetNomeUsuario;
  cdsPneuDATACOMPRA.AsDateTime := date;

  CriaQuery(qAux);
  qAux.SQLConnection := dmPrincipal.Conn;
  qAux.SQL.Text :=' SELECT X.SERIE + 1 SERIE'+
              ' FROM (             '+
              '  SELECT NVL(SERIE,0) SERIE '+
              '  FROM CRMPNEU '+
              '  WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
              '  AND LENGTH(SERIE) > 4 '+
              '  ORDER BY SERIE DESC  '+
              ' ) X '+
              ' WHERE ROWNUM = 1 ';
  qAux.Open;
  cdsPneuSERIE.AsString := ZerosEsq(qAux.FieldByName('SERIE').AsString, 5);
end;

procedure TdmPneu.cdsPneuBeforePost(DataSet: TDataSet);
begin
  if (cdsPneu.FieldByName('IDCRMPNEU').IsNull) then
    cdsPneu.FieldByName('IDCRMPNEU').AsInteger := GeraCodigo('IDCRMPNEU');

  cdsPneuDATAALTERACAO.AsDateTime := Now;
  cdsPneuUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmPneu.dspPneuGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'CRMPNEU';
end;

procedure TdmPneu.dtsPneuDataChange(Sender: TObject; Field: TField);
begin
  cdsHistorico.Close;
  sqlHistorico.Params[0].AsInteger := fGetColigada;
  sqlHistorico.Params[1].AsInteger := cdsPneuIDCRMPNEU.AsInteger;
  cdsHistorico.Open;

  cdsVidas.Close;
  sqlVidas.Params[0].AsInteger := fGetColigada;
  sqlVidas.Params[1].AsInteger := cdsPneuIDCRMPNEU.AsInteger;
  cdsVidas.Open;
end;

procedure TdmPneu.dtsPneuStateChange(Sender: TObject);
begin
  if dtsPneu.State = dsEdit then
    if (frmCadPneu <> nil) then
      frmCadPneu.PageControl1.ActivePageIndex := 1;
end;

end.
