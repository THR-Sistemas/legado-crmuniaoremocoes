unit udmOrdemServico;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider, Windows, FOrms, Graphics, frxClass,
  frxDBSet, frxExportPDF;

type
  TdmOrdemServico = class(TDataModule)
    dspOrdemServico: TDataSetProvider;
    cdsOrdemServico: TClientDataSet;
    sqlOrdemServico: TSQLDataSet;
    dtsOrdemServico: TDataSource;
    dspOSProblema: TDataSetProvider;
    cdsOSProblema: TClientDataSet;
    sqlOSProblema: TSQLDataSet;
    dtsOSProblema: TDataSource;
    dspFilial: TDataSetProvider;
    cdsFilial: TClientDataSet;
    sqlFilial: TSQLDataSet;
    dtsFilial: TDataSource;
    dtsOSProduto: TDataSource;
    dspApontamento: TDataSetProvider;
    cdsApontamento: TClientDataSet;
    sqlApontamento: TSQLDataSet;
    dsApontamento: TDataSource;
    sqlOSIndicador: TSQLDataSet;
    dspOSIndicador: TDataSetProvider;
    cdsOSIndicador: TClientDataSet;
    dtsOSIndicador: TDataSource;
    sqlRelOSApontamento: TSQLDataSet;
    sqlRelOSPlano: TSQLDataSet;
    sqlRelOSItem: TSQLDataSet;
    sqlRelOS: TSQLDataSet;
    dtsRelOS: TDataSource;
    dtsRelOSItem: TDataSource;
    dtsRelOSPlano: TDataSource;
    dtsRelOSApontamento: TDataSource;
    sqlAux1: TSQLDataSet;
    sqlOrdemServicoCODCOLIGADA: TFMTBCDField;
    sqlOrdemServicoIDCRMORDEMSERVICO: TFMTBCDField;
    sqlOrdemServicoNUMEROS: TWideStringField;
    sqlOrdemServicoTIPO: TWideStringField;
    sqlOrdemServicoDATAEMISSAO: TSQLTimeStampField;
    sqlOrdemServicoDATAABERTURA: TSQLTimeStampField;
    sqlOrdemServicoDATAPROGRAMACAO: TSQLTimeStampField;
    sqlOrdemServicoDATAENCERRAMENTO: TSQLTimeStampField;
    sqlOrdemServicoCODCFO: TWideStringField;
    sqlOrdemServicoIDCRMMAODEOBRA: TFMTBCDField;
    sqlOrdemServicoIDCRMOBJETO: TFMTBCDField;
    sqlOrdemServicoCODFILIAL: TFMTBCDField;
    sqlOrdemServicoCODCCUSTO: TWideStringField;
    sqlOrdemServicoINDICADORUSO: TFMTBCDField;
    sqlOrdemServicoLIMITEMINIMO: TFMTBCDField;
    sqlOrdemServicoLIMITEMAXIMO: TFMTBCDField;
    sqlOrdemServicoINDICADORATUAL: TFMTBCDField;
    sqlOrdemServicoOBSERVACAO: TMemoField;
    sqlOrdemServicoDATACRIACAO: TSQLTimeStampField;
    sqlOrdemServicoUSUARIOCRIACAO: TWideStringField;
    sqlOrdemServicoDATAALTERACAO: TSQLTimeStampField;
    sqlOrdemServicoUSUARIOALTERACAO: TWideStringField;
    sqlOrdemServicoSTATUS: TWideStringField;
    sqlOrdemServicoASSUNTO: TMemoField;
    sqlOrdemServicoDESCRICAOSTATUS: TWideStringField;
    sqlOrdemServicoNOMECLIENTE: TWideStringField;
    sqlOrdemServicoNOMEMAODEOBRA: TWideStringField;
    sqlOrdemServicoDESCRICAOOBJETO: TWideStringField;
    sqlOrdemServicoNUMEROFROTA: TWideStringField;
    sqlOrdemServicoNOMEFILIAL: TWideStringField;
    sqlOrdemServicoNOMECENTROCUSTO: TWideStringField;
    cdsOrdemServicoCODCOLIGADA: TFMTBCDField;
    cdsOrdemServicoIDCRMORDEMSERVICO: TFMTBCDField;
    cdsOrdemServicoNUMEROS: TWideStringField;
    cdsOrdemServicoTIPO: TWideStringField;
    cdsOrdemServicoDATAEMISSAO: TSQLTimeStampField;
    cdsOrdemServicoDATAABERTURA: TSQLTimeStampField;
    cdsOrdemServicoDATAPROGRAMACAO: TSQLTimeStampField;
    cdsOrdemServicoDATAENCERRAMENTO: TSQLTimeStampField;
    cdsOrdemServicoCODCFO: TWideStringField;
    cdsOrdemServicoIDCRMMAODEOBRA: TFMTBCDField;
    cdsOrdemServicoIDCRMOBJETO: TFMTBCDField;
    cdsOrdemServicoCODFILIAL: TFMTBCDField;
    cdsOrdemServicoCODCCUSTO: TWideStringField;
    cdsOrdemServicoINDICADORUSO: TFMTBCDField;
    cdsOrdemServicoLIMITEMINIMO: TFMTBCDField;
    cdsOrdemServicoLIMITEMAXIMO: TFMTBCDField;
    cdsOrdemServicoINDICADORATUAL: TFMTBCDField;
    cdsOrdemServicoOBSERVACAO: TMemoField;
    cdsOrdemServicoDATACRIACAO: TSQLTimeStampField;
    cdsOrdemServicoUSUARIOCRIACAO: TWideStringField;
    cdsOrdemServicoDATAALTERACAO: TSQLTimeStampField;
    cdsOrdemServicoUSUARIOALTERACAO: TWideStringField;
    cdsOrdemServicoSTATUS: TWideStringField;
    cdsOrdemServicoASSUNTO: TMemoField;
    cdsOrdemServicoDESCRICAOSTATUS: TWideStringField;
    cdsOrdemServicoNOMECLIENTE: TWideStringField;
    cdsOrdemServicoNOMEMAODEOBRA: TWideStringField;
    cdsOrdemServicoDESCRICAOOBJETO: TWideStringField;
    cdsOrdemServicoNUMEROFROTA: TWideStringField;
    cdsOrdemServicoNOMEFILIAL: TWideStringField;
    cdsOrdemServicoNOMECENTROCUSTO: TWideStringField;
    sqlOSProblemaCODCOLIGADA: TFMTBCDField;
    sqlOSProblemaIDCRMORDEMSERVICOPROBLEMA: TFMTBCDField;
    sqlOSProblemaIDCRMORDEMSERVICO: TFMTBCDField;
    sqlOSProblemaIDCRMPROBLEMA: TFMTBCDField;
    sqlOSProblemaOBSERVACAO: TMemoField;
    sqlOSProblemaDATACRIACAO: TSQLTimeStampField;
    sqlOSProblemaUSUARIOCRIACAO: TWideStringField;
    sqlOSProblemaDATAALTERACAO: TSQLTimeStampField;
    sqlOSProblemaUSUARIOALTERACAO: TWideStringField;
    sqlOSProblemaDESCRICAO: TWideStringField;
    cdsOSProblemaCODCOLIGADA: TFMTBCDField;
    cdsOSProblemaIDCRMORDEMSERVICOPROBLEMA: TFMTBCDField;
    cdsOSProblemaIDCRMORDEMSERVICO: TFMTBCDField;
    cdsOSProblemaIDCRMPROBLEMA: TFMTBCDField;
    cdsOSProblemaOBSERVACAO: TMemoField;
    cdsOSProblemaDATACRIACAO: TSQLTimeStampField;
    cdsOSProblemaUSUARIOCRIACAO: TWideStringField;
    cdsOSProblemaDATAALTERACAO: TSQLTimeStampField;
    cdsOSProblemaUSUARIOALTERACAO: TWideStringField;
    cdsOSProblemaDESCRICAO: TWideStringField;
    sqlFilialCODFILIAL: TFMTBCDField;
    sqlFilialNOMEFANTASIA: TWideStringField;
    cdsFilialCODFILIAL: TFMTBCDField;
    cdsFilialNOMEFANTASIA: TWideStringField;
    sqlApontamentoCODCOLIGADA: TFMTBCDField;
    sqlApontamentoIDCRMORDEMSERVICOAPONTAMENTO: TFMTBCDField;
    sqlApontamentoIDCRMORDEMSERVICO: TFMTBCDField;
    sqlApontamentoIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlApontamentoDATA: TSQLTimeStampField;
    sqlApontamentoIDCRMMAODEOBRA: TFMTBCDField;
    sqlApontamentoQUANTIDADE: TFMTBCDField;
    sqlApontamentoDATACRIACAO: TSQLTimeStampField;
    sqlApontamentoUSUARIOCRIACAO: TWideStringField;
    sqlApontamentoDATAALTERACAO: TSQLTimeStampField;
    sqlApontamentoUSUARIOALTERACAO: TWideStringField;
    sqlApontamentoHORA: TSQLTimeStampField;
    sqlApontamentoDATAFIM: TSQLTimeStampField;
    sqlApontamentoHORAFIM: TSQLTimeStampField;
    sqlApontamentoNOMEMAODEOBRA: TWideStringField;
    cdsApontamentoCODCOLIGADA: TFMTBCDField;
    cdsApontamentoIDCRMORDEMSERVICOAPONTAMENTO: TFMTBCDField;
    cdsApontamentoIDCRMORDEMSERVICO: TFMTBCDField;
    cdsApontamentoIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    cdsApontamentoDATA: TSQLTimeStampField;
    cdsApontamentoIDCRMMAODEOBRA: TFMTBCDField;
    cdsApontamentoQUANTIDADE: TFMTBCDField;
    cdsApontamentoDATACRIACAO: TSQLTimeStampField;
    cdsApontamentoUSUARIOCRIACAO: TWideStringField;
    cdsApontamentoDATAALTERACAO: TSQLTimeStampField;
    cdsApontamentoUSUARIOALTERACAO: TWideStringField;
    cdsApontamentoHORA: TSQLTimeStampField;
    cdsApontamentoDATAFIM: TSQLTimeStampField;
    cdsApontamentoHORAFIM: TSQLTimeStampField;
    cdsApontamentoNOMEMAODEOBRA: TWideStringField;
    sqlOSIndicadorCODCOLIGADA: TFMTBCDField;
    sqlOSIndicadorIDCRMORDEMSERVICO: TFMTBCDField;
    sqlOSIndicadorIDCRMOBJETOINDICADORUSO: TFMTBCDField;
    sqlOSIndicadorIDCRMPLANOMANUTENCAO: TFMTBCDField;
    sqlOSIndicadorPOSICAOATUAL: TFMTBCDField;
    sqlOSIndicadorPOSICAOLIMITE: TFMTBCDField;
    sqlOSIndicadorPOSICAOTOLERANCIA: TFMTBCDField;
    sqlOSIndicadorDATACRIACAO: TSQLTimeStampField;
    sqlOSIndicadorUSUARIOCRIACAO: TWideStringField;
    sqlOSIndicadorDATAALTERACAO: TSQLTimeStampField;
    sqlOSIndicadorUSUARIOALTERACAO: TWideStringField;
    sqlOSIndicadorFLAGALTERADO: TWideStringField;
    sqlOSIndicadorDESCRICAOPLANO: TWideStringField;
    sqlOSIndicadorCODUND: TWideStringField;
    cdsOSIndicadorCODCOLIGADA: TFMTBCDField;
    cdsOSIndicadorIDCRMORDEMSERVICO: TFMTBCDField;
    cdsOSIndicadorIDCRMOBJETOINDICADORUSO: TFMTBCDField;
    cdsOSIndicadorIDCRMPLANOMANUTENCAO: TFMTBCDField;
    cdsOSIndicadorPOSICAOATUAL: TFMTBCDField;
    cdsOSIndicadorPOSICAOLIMITE: TFMTBCDField;
    cdsOSIndicadorPOSICAOTOLERANCIA: TFMTBCDField;
    cdsOSIndicadorDATACRIACAO: TSQLTimeStampField;
    cdsOSIndicadorUSUARIOCRIACAO: TWideStringField;
    cdsOSIndicadorDATAALTERACAO: TSQLTimeStampField;
    cdsOSIndicadorUSUARIOALTERACAO: TWideStringField;
    cdsOSIndicadorFLAGALTERADO: TWideStringField;
    cdsOSIndicadorDESCRICAOPLANO: TWideStringField;
    cdsOSIndicadorCODUND: TWideStringField;
    sqlRelOSItemCODCOLIGADA: TFMTBCDField;
    sqlRelOSItemIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlRelOSItemIDCRMORDEMSERVICO: TFMTBCDField;
    sqlRelOSItemIDPRD: TFMTBCDField;
    sqlRelOSItemCODUND: TWideStringField;
    sqlRelOSItemQUANTIDADE: TFMTBCDField;
    sqlRelOSItemOBSERVACAO: TMemoField;
    sqlRelOSItemDATACRIACAO: TSQLTimeStampField;
    sqlRelOSItemUSUARIOCRIACAO: TWideStringField;
    sqlRelOSItemDATAALTERACAO: TSQLTimeStampField;
    sqlRelOSItemUSUARIOALTERACAO: TWideStringField;
    sqlRelOSItemSTATUS: TWideStringField;
    sqlRelOSItemIDMOV: TFMTBCDField;
    sqlRelOSItemCODLOC: TWideStringField;
    sqlRelOSItemCUSTOMEDIO: TFMTBCDField;
    sqlRelOSItemIDCRMPLANOMANUTENCAO: TFMTBCDField;
    sqlRelOSItemCODIGOPRD: TWideStringField;
    sqlRelOSItemNOMEFANTASIA: TWideStringField;
    sqlRelOSItemTIPO: TWideStringField;
    sqlRelOSItemQTD: TWideStringField;
    sqlRelOSPlanoIDCRMPLANOMANUTENCAO: TFMTBCDField;
    sqlRelOSPlanoDESCRICAO: TWideStringField;
    sqlRelOSApontamentoCODCOLIGADA: TFMTBCDField;
    sqlRelOSApontamentoIDCRMORDEMSERVICOAPONTAMENTO: TFMTBCDField;
    sqlRelOSApontamentoIDCRMORDEMSERVICO: TFMTBCDField;
    sqlRelOSApontamentoIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlRelOSApontamentoDATA: TSQLTimeStampField;
    sqlRelOSApontamentoIDCRMMAODEOBRA: TFMTBCDField;
    sqlRelOSApontamentoQUANTIDADE: TFMTBCDField;
    sqlRelOSApontamentoDATACRIACAO: TSQLTimeStampField;
    sqlRelOSApontamentoUSUARIOCRIACAO: TWideStringField;
    sqlRelOSApontamentoDATAALTERACAO: TSQLTimeStampField;
    sqlRelOSApontamentoUSUARIOALTERACAO: TWideStringField;
    sqlRelOSApontamentoHORA: TSQLTimeStampField;
    sqlRelOSApontamentoDATAFIM: TSQLTimeStampField;
    sqlRelOSApontamentoHORAFIM: TSQLTimeStampField;
    sqlRelOSApontamentoNOME: TWideStringField;
    sqlRelOSCODCOLIGADA: TFMTBCDField;
    sqlRelOSIDCRMORDEMSERVICO: TFMTBCDField;
    sqlRelOSNUMEROS: TWideStringField;
    sqlRelOSTIPO: TWideStringField;
    sqlRelOSCLASSE: TWideStringField;
    sqlRelOSDATAEMISSAO: TSQLTimeStampField;
    sqlRelOSDATAABERTURA: TSQLTimeStampField;
    sqlRelOSDATAPROGRAMACAO: TSQLTimeStampField;
    sqlRelOSDATAENCERRAMENTO: TSQLTimeStampField;
    sqlRelOSCODCFO: TWideStringField;
    sqlRelOSIDCRMMAODEOBRA: TFMTBCDField;
    sqlRelOSIDCRMOBJETO: TFMTBCDField;
    sqlRelOSCODFILIAL: TFMTBCDField;
    sqlRelOSCODCCUSTO: TWideStringField;
    sqlRelOSINDICADORUSO: TFMTBCDField;
    sqlRelOSLIMITEMINIMO: TFMTBCDField;
    sqlRelOSLIMITEMAXIMO: TFMTBCDField;
    sqlRelOSINDICADORATUAL: TFMTBCDField;
    sqlRelOSOBSERVACAO: TMemoField;
    sqlRelOSDATACRIACAO: TSQLTimeStampField;
    sqlRelOSUSUARIOCRIACAO: TWideStringField;
    sqlRelOSDATAALTERACAO: TSQLTimeStampField;
    sqlRelOSUSUARIOALTERACAO: TWideStringField;
    sqlRelOSSTATUS: TWideStringField;
    sqlRelOSASSUNTO: TMemoField;
    sqlRelOSDESCRICAOTIPO: TWideStringField;
    sqlRelOSDESCRICAOCLASSE: TWideStringField;
    sqlRelOSNUMEROFROTA: TWideStringField;
    sqlRelOSDESCRICAOOBJETO: TWideStringField;
    sqlRelOSPLACA: TWideStringField;
    sqlRelOSNOMEFILIAL: TWideStringField;
    sqlRelOSNOMECENTROCUSTO: TWideStringField;
    sqlRelOSNOMEMAODEOBRA: TWideStringField;
    sqlRelOSINDICADORATUALOBJETO: TStringField;
    sqlClasseOS: TSQLDataSet;
    dspClasseOS: TDataSetProvider;
    cdsClasseOS: TClientDataSet;
    dtsClasseOS: TDataSource;
    cdsClasseOSIDCRMCLASSEOS: TFMTBCDField;
    cdsClasseOSDESCRICAO: TWideStringField;
    cdsClasseOSTIPOCLASSE: TWideStringField;
    sqlOrdemServicoIDCRMCLASSEOS: TFMTBCDField;
    cdsOrdemServicoIDCRMCLASSEOS: TFMTBCDField;
    sqlOSParcelasFinan: TSQLDataSet;
    dspOSParcelasFinan: TDataSetProvider;
    cdsOSParcelasFinan: TClientDataSet;
    dstOSParcelasFinan: TDataSource;
    sqlOSParcelasFolha: TSQLDataSet;
    sqlOSParcelasFolhaIDPARC: TFMTBCDField;
    sqlOSParcelasFolhaPERCENTUAL: TFMTBCDField;
    sqlOSParcelasFolhaVENCIMENTO: TSQLTimeStampField;
    dspOSParcelasFolha: TDataSetProvider;
    cdsOSParcelasFolha: TClientDataSet;
    dstOSParcelasFolha: TDataSource;
    cdsOSParcelasFolhaIDPARC: TFMTBCDField;
    cdsOSParcelasFolhaPERCENTUAL: TFMTBCDField;
    cdsOSParcelasFolhaVENCIMENTO: TSQLTimeStampField;
    sqlCRMOsPrd: TSQLDataSet;
    dspCRMOsPrd: TDataSetProvider;
    cdsCRMOsPrd: TClientDataSet;
    dtsCRMOsPrd: TDataSource;
    sqlFLAN: TSQLDataSet;
    dspFLAN: TDataSetProvider;
    cdsFLAN: TClientDataSet;
    sqlFLANCODCOLIGADA: TFMTBCDField;
    sqlFLANIDLAN: TFMTBCDField;
    sqlFLANNUMERODOCUMENTO: TWideStringField;
    sqlFLANNFOUDUP: TFMTBCDField;
    sqlFLANCLASSIFICACAO: TFMTBCDField;
    sqlFLANPAGREC: TFMTBCDField;
    sqlFLANSTATUSLAN: TFMTBCDField;
    sqlFLANCODCOLXCX: TFMTBCDField;
    sqlFLANCODCCUSTO: TWideStringField;
    sqlFLANHISTORICO: TWideStringField;
    sqlFLANDATACRIACAO: TSQLTimeStampField;
    sqlFLANDATAVENCIMENTO: TSQLTimeStampField;
    sqlFLANDATAEMISSAO: TSQLTimeStampField;
    sqlFLANDATAPREVBAIXA: TSQLTimeStampField;
    sqlFLANVALORORIGINAL: TFMTBCDField;
    sqlFLANVALORBAIXADO: TFMTBCDField;
    sqlFLANVALORJUROS: TFMTBCDField;
    sqlFLANVALORDESCONTO: TFMTBCDField;
    sqlFLANVALORAUXILIAR: TFMTBCDField;
    sqlFLANVALORBASEIRRF: TFMTBCDField;
    sqlFLANCODCOLCFO: TFMTBCDField;
    sqlFLANCODCFO: TWideStringField;
    sqlFLANCODCOLCXA: TFMTBCDField;
    sqlFLANCODCXA: TWideStringField;
    sqlFLANCODTDO: TWideStringField;
    sqlFLANCODFILIAL: TFMTBCDField;
    sqlFLANSERIEDOCUMENTO: TWideStringField;
    sqlFLANCODTB1FLX: TWideStringField;
    sqlFLANTIPOCONTABILLAN: TFMTBCDField;
    sqlFLANCODMOEVALORORIGINAL: TWideStringField;
    sqlFLANSEGUNDONUMERO: TWideStringField;
    sqlFLANLIBAUTORIZADA: TFMTBCDField;
    sqlFLANSTATUSEXPORTACAO: TFMTBCDField;
    sqlFLANNUMLOTECONTABIL: TFMTBCDField;
    sqlFLANSTATUSEXTRATO: TFMTBCDField;
    sqlFLANCODBAIXA: TFMTBCDField;
    sqlFLANUSUARIO: TWideStringField;
    sqlFLANBAIXAAUTORIZADA: TFMTBCDField;
    sqlFLANUSUARIOCRIACAO: TWideStringField;
    sqlFLANAPLICFORMULA: TWideStringField;
    cdsFLANCODCOLIGADA: TFMTBCDField;
    cdsFLANIDLAN: TFMTBCDField;
    cdsFLANNUMERODOCUMENTO: TWideStringField;
    cdsFLANNFOUDUP: TFMTBCDField;
    cdsFLANCLASSIFICACAO: TFMTBCDField;
    cdsFLANPAGREC: TFMTBCDField;
    cdsFLANSTATUSLAN: TFMTBCDField;
    cdsFLANCODCOLXCX: TFMTBCDField;
    cdsFLANCODCCUSTO: TWideStringField;
    cdsFLANHISTORICO: TWideStringField;
    cdsFLANDATACRIACAO: TSQLTimeStampField;
    cdsFLANDATAVENCIMENTO: TSQLTimeStampField;
    cdsFLANDATAEMISSAO: TSQLTimeStampField;
    cdsFLANDATAPREVBAIXA: TSQLTimeStampField;
    cdsFLANVALORORIGINAL: TFMTBCDField;
    cdsFLANVALORBAIXADO: TFMTBCDField;
    cdsFLANVALORJUROS: TFMTBCDField;
    cdsFLANVALORDESCONTO: TFMTBCDField;
    cdsFLANVALORAUXILIAR: TFMTBCDField;
    cdsFLANVALORBASEIRRF: TFMTBCDField;
    cdsFLANCODCOLCFO: TFMTBCDField;
    cdsFLANCODCFO: TWideStringField;
    cdsFLANCODCOLCXA: TFMTBCDField;
    cdsFLANCODCXA: TWideStringField;
    cdsFLANCODTDO: TWideStringField;
    cdsFLANCODFILIAL: TFMTBCDField;
    cdsFLANSERIEDOCUMENTO: TWideStringField;
    cdsFLANCODTB1FLX: TWideStringField;
    cdsFLANTIPOCONTABILLAN: TFMTBCDField;
    cdsFLANCODMOEVALORORIGINAL: TWideStringField;
    cdsFLANSEGUNDONUMERO: TWideStringField;
    cdsFLANLIBAUTORIZADA: TFMTBCDField;
    cdsFLANSTATUSEXPORTACAO: TFMTBCDField;
    cdsFLANNUMLOTECONTABIL: TFMTBCDField;
    cdsFLANSTATUSEXTRATO: TFMTBCDField;
    cdsFLANCODBAIXA: TFMTBCDField;
    cdsFLANUSUARIO: TWideStringField;
    cdsFLANBAIXAAUTORIZADA: TFMTBCDField;
    cdsFLANUSUARIOCRIACAO: TWideStringField;
    cdsFLANAPLICFORMULA: TWideStringField;
    sqlFLANINSSEMOUTRAEMPRESA: TFMTBCDField;
    cdsFLANINSSEMOUTRAEMPRESA: TFMTBCDField;
    sqlFLANREUTILIZACAO: TFMTBCDField;
    cdsFLANREUTILIZACAO: TFMTBCDField;
    sqlCRMOsPrdCODCOLIGADA: TFMTBCDField;
    sqlCRMOsPrdIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlCRMOsPrdIDCRMORDEMSERVICO: TFMTBCDField;
    sqlCRMOsPrdPARCFOLHA: TFMTBCDField;
    sqlCRMOsPrdVENCFINANCEIRO: TSQLTimeStampField;
    sqlCRMOsPrdVENCFOLHA: TSQLTimeStampField;
    sqlCRMOsPrdCODTB1FLX: TWideStringField;
    sqlCRMOsPrdCODTB1FLXDESC: TWideStringField;
    sqlCRMOsPrdCODCXA: TWideStringField;
    sqlCRMOsPrdCODCXADESC: TWideStringField;
    cdsCRMOsPrdCODCOLIGADA: TFMTBCDField;
    cdsCRMOsPrdIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    cdsCRMOsPrdIDCRMORDEMSERVICO: TFMTBCDField;
    cdsCRMOsPrdPARCFOLHA: TFMTBCDField;
    cdsCRMOsPrdVENCFINANCEIRO: TSQLTimeStampField;
    cdsCRMOsPrdVENCFOLHA: TSQLTimeStampField;
    cdsCRMOsPrdCODTB1FLX: TWideStringField;
    cdsCRMOsPrdCODTB1FLXDESC: TWideStringField;
    cdsCRMOsPrdCODCXA: TWideStringField;
    cdsCRMOsPrdCODCXADESC: TWideStringField;
    sqlCRMOsPrdPARCFINANCEIRO: TFMTBCDField;
    cdsCRMOsPrdPARCFINANCEIRO: TFMTBCDField;
    sqlOSParcelasFolhaCODCOLIGADA: TFMTBCDField;
    sqlOSParcelasFolhaIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlOSParcelasFolhaIDCRMORDEMSERVICO: TFMTBCDField;
    cdsOSParcelasFolhaCODCOLIGADA: TFMTBCDField;
    cdsOSParcelasFolhaIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    cdsOSParcelasFolhaIDCRMORDEMSERVICO: TFMTBCDField;
    sqlCRMOsPrdCODCOLCXA: TFMTBCDField;
    cdsCRMOsPrdCODCOLCXA: TFMTBCDField;
    sqlCRMOsPrdCODCOLCFO: TFMTBCDField;
    sqlCRMOsPrdCODCFO: TWideStringField;
    cdsCRMOsPrdCODCOLCFO: TFMTBCDField;
    cdsCRMOsPrdCODCFO: TWideStringField;
    sqlCRMOsPrdCODCFONOME: TWideStringField;
    cdsCRMOsPrdCODCFONOME: TWideStringField;
    sqlOSFinanceiro: TSQLDataSet;
    sqlOSFinanceiroCODCOLIGADA: TFMTBCDField;
    sqlOSFinanceiroIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlOSFinanceiroIDCRMORDEMSERVICO: TFMTBCDField;
    sqlOSFinanceiroIDLAN: TFMTBCDField;
    sqlOSFinanceiroDATAINTEGRACAO: TSQLTimeStampField;
    sqlOSFinanceiroUSUARIOINTEGRACAO: TWideStringField;
    dspOSFinanceiro: TDataSetProvider;
    cdsOSFinanceiro: TClientDataSet;
    cdsOSFinanceiroCODCOLIGADA: TFMTBCDField;
    cdsOSFinanceiroIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    cdsOSFinanceiroIDCRMORDEMSERVICO: TFMTBCDField;
    cdsOSFinanceiroIDLAN: TFMTBCDField;
    cdsOSFinanceiroDATAINTEGRACAO: TSQLTimeStampField;
    cdsOSFinanceiroUSUARIOINTEGRACAO: TWideStringField;
    dstOSFinanceiro: TDataSource;
    sqlAnexos: TSQLDataSet;
    sqlAnexosCODCOLIGADA: TFMTBCDField;
    sqlAnexosIDCRMORDEMSERVICO: TFMTBCDField;
    sqlAnexosIDCRMANEXO: TFMTBCDField;
    sqlAnexosCAMINHO: TWideStringField;
    sqlAnexosUSUARIOANEXO: TWideStringField;
    sqlAnexosDATAANEXO: TSQLTimeStampField;
    dspAnexos: TDataSetProvider;
    cdsAnexos: TClientDataSet;
    cdsAnexosCODCOLIGADA: TFMTBCDField;
    cdsAnexosIDCRMORDEMSERVICO: TFMTBCDField;
    cdsAnexosIDCRMANEXO: TFMTBCDField;
    cdsAnexosCAMINHO: TWideStringField;
    cdsAnexosUSUARIOANEXO: TWideStringField;
    cdsAnexosDATAANEXO: TSQLTimeStampField;
    dtsAnexos: TDataSource;
    cdsAnexosSEQ: TAggregateField;
    sqlOSProduto: TSQLDataSet;
    sqlOSProdutoCODCOLIGADA: TFMTBCDField;
    sqlOSProdutoIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlOSProdutoIDCRMORDEMSERVICO: TFMTBCDField;
    sqlOSProdutoIDPRD: TFMTBCDField;
    sqlOSProdutoCODUND: TWideStringField;
    sqlOSProdutoQUANTIDADE: TFMTBCDField;
    sqlOSProdutoDATACRIACAO: TSQLTimeStampField;
    sqlOSProdutoUSUARIOCRIACAO: TWideStringField;
    sqlOSProdutoDATAALTERACAO: TSQLTimeStampField;
    sqlOSProdutoUSUARIOALTERACAO: TWideStringField;
    sqlOSProdutoSTATUS: TWideStringField;
    sqlOSProdutoIDMOV: TFMTBCDField;
    sqlOSProdutoCODLOC: TWideStringField;
    sqlOSProdutoCUSTOMEDIO: TFMTBCDField;
    sqlOSProdutoIDCRMPLANOMANUTENCAO: TFMTBCDField;
    sqlOSProdutoTIPOPRD: TWideStringField;
    sqlOSProdutoDESCRICAOSTATUS: TWideStringField;
    sqlOSProdutoSTATUSFINANCEIRO: TWideStringField;
    sqlOSProdutoDESCRICAOPRODUTO: TWideStringField;
    sqlOSProdutoCODIGOPRD: TWideStringField;
    sqlOSProdutoDESCRICAOUNIDADE: TWideStringField;
    sqlOSProdutoDESCRICAOPLANOMANUTENCAO: TWideStringField;
    sqlOSProdutoNOMELOCALESTOQUE: TWideStringField;
    dspOSProduto: TDataSetProvider;
    cdsOSProduto: TClientDataSet;
    cdsOSProdutoCODCOLIGADA: TFMTBCDField;
    cdsOSProdutoIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    cdsOSProdutoIDCRMORDEMSERVICO: TFMTBCDField;
    cdsOSProdutoIDPRD: TFMTBCDField;
    cdsOSProdutoCODUND: TWideStringField;
    cdsOSProdutoQUANTIDADE: TFMTBCDField;
    cdsOSProdutoDATACRIACAO: TSQLTimeStampField;
    cdsOSProdutoUSUARIOCRIACAO: TWideStringField;
    cdsOSProdutoDATAALTERACAO: TSQLTimeStampField;
    cdsOSProdutoUSUARIOALTERACAO: TWideStringField;
    cdsOSProdutoSTATUS: TWideStringField;
    cdsOSProdutoIDMOV: TFMTBCDField;
    cdsOSProdutoCODLOC: TWideStringField;
    cdsOSProdutoCUSTOMEDIO: TFMTBCDField;
    cdsOSProdutoIDCRMPLANOMANUTENCAO: TFMTBCDField;
    cdsOSProdutoTIPOPRD: TWideStringField;
    cdsOSProdutoDESCRICAOSTATUS: TWideStringField;
    cdsOSProdutoSTATUSFINANCEIRO: TWideStringField;
    cdsOSProdutoDESCRICAOPRODUTO: TWideStringField;
    cdsOSProdutoCODIGOPRD: TWideStringField;
    cdsOSProdutoDESCRICAOUNIDADE: TWideStringField;
    cdsOSProdutoDESCRICAOPLANOMANUTENCAO: TWideStringField;
    cdsOSProdutoNOMELOCALESTOQUE: TWideStringField;
    sqlOSProdutoVALOR: TFMTBCDField;
    cdsOSProdutoVALOR: TFMTBCDField;
    sqlPFEMPRT: TSQLDataSet;
    sqlPFEMPRTCODCOLIGADA: TFMTBCDField;
    sqlPFEMPRTCHAPA: TWideStringField;
    sqlPFEMPRTCODIGO: TWideStringField;
    sqlPFEMPRTCODEVENTO: TWideStringField;
    sqlPFEMPRTDTEMPRESTIMO: TSQLTimeStampField;
    sqlPFEMPRTVALORORIGINAL: TFMTBCDField;
    sqlPFEMPRTNROPARCELAS: TFMTBCDField;
    sqlPFEMPRTPERIODICIDADE: TFMTBCDField;
    sqlPFEMPRTCODFORMCORRECAO: TWideStringField;
    sqlPFEMPRTSALDODEVEDOR: TFMTBCDField;
    sqlPFEMPRTNROPARCPAGAS: TFMTBCDField;
    sqlPFEMPRTAPLICACAO: TWideStringField;
    sqlPFEMPRTINICIODESCONTO: TSQLTimeStampField;
    sqlPFEMPRTTIPOEMPRESTIMO: TWideStringField;
    sqlPFEMPRTCODFORMLANC: TWideStringField;
    sqlPFEMPRTOBSERVACAO: TWideStringField;
    sqlPFEMPRTRECCREATEDBY: TWideStringField;
    sqlPFEMPRTRECCREATEDON: TSQLTimeStampField;
    sqlPFEMPRTRECMODIFIEDBY: TWideStringField;
    sqlPFEMPRTRECMODIFIEDON: TSQLTimeStampField;
    dspPFEMPRT: TDataSetProvider;
    cdsPFEMPRT: TClientDataSet;
    cdsPFEMPRTCODCOLIGADA: TFMTBCDField;
    cdsPFEMPRTCHAPA: TWideStringField;
    cdsPFEMPRTCODIGO: TWideStringField;
    cdsPFEMPRTCODEVENTO: TWideStringField;
    cdsPFEMPRTDTEMPRESTIMO: TSQLTimeStampField;
    cdsPFEMPRTVALORORIGINAL: TFMTBCDField;
    cdsPFEMPRTNROPARCELAS: TFMTBCDField;
    cdsPFEMPRTPERIODICIDADE: TFMTBCDField;
    cdsPFEMPRTCODFORMCORRECAO: TWideStringField;
    cdsPFEMPRTSALDODEVEDOR: TFMTBCDField;
    cdsPFEMPRTNROPARCPAGAS: TFMTBCDField;
    cdsPFEMPRTAPLICACAO: TWideStringField;
    cdsPFEMPRTINICIODESCONTO: TSQLTimeStampField;
    cdsPFEMPRTTIPOEMPRESTIMO: TWideStringField;
    cdsPFEMPRTCODFORMLANC: TWideStringField;
    cdsPFEMPRTOBSERVACAO: TWideStringField;
    cdsPFEMPRTRECCREATEDBY: TWideStringField;
    cdsPFEMPRTRECCREATEDON: TSQLTimeStampField;
    cdsPFEMPRTRECMODIFIEDBY: TWideStringField;
    cdsPFEMPRTRECMODIFIEDON: TSQLTimeStampField;
    sqlOSParcelasFolhaSTATUS: TFMTBCDField;
    cdsOSParcelasFolhaSTATUS: TFMTBCDField;
    sqlOSFolha: TSQLDataSet;
    sqlOSFolhaCODCOLIGADA: TFMTBCDField;
    sqlOSFolhaIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlOSFolhaIDCRMORDEMSERVICO: TFMTBCDField;
    sqlOSFolhaCHAPA: TWideStringField;
    sqlOSFolhaDATAINTEGRACAO: TSQLTimeStampField;
    sqlOSFolhaUSUARIOINTEGRACAO: TWideStringField;
    dspOSFolha: TDataSetProvider;
    cdsOSFolha: TClientDataSet;
    cdsOSFolhaCODCOLIGADA: TFMTBCDField;
    cdsOSFolhaIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    cdsOSFolhaIDCRMORDEMSERVICO: TFMTBCDField;
    cdsOSFolhaCHAPA: TWideStringField;
    cdsOSFolhaDATAINTEGRACAO: TSQLTimeStampField;
    cdsOSFolhaUSUARIOINTEGRACAO: TWideStringField;
    sqlOSProdutoSTATUSFOLHA: TWideStringField;
    cdsOSProdutoSTATUSFOLHA: TWideStringField;
    sqlOSFolhaCODIGO: TWideStringField;
    cdsOSFolhaCODIGO: TWideStringField;
    sqlOSProdutoOBRIGATORIOANEXO: TFMTBCDField;
    cdsOSProdutoOBRIGATORIOANEXO: TFMTBCDField;
    qryLancamentosOS: TSQLQuery;
    qryLancamentosOSDATAINTEGRACAO: TSQLTimeStampField;
    qryLancamentosOSUSUARIOINTEGRACAO: TWideStringField;
    qryLancamentosOSNUMERODOCUMENTO: TWideStringField;
    qryLancamentosOSDATACRIACAO: TSQLTimeStampField;
    qryLancamentosOSDATAVENCIMENTO: TSQLTimeStampField;
    qryLancamentosOSVALORORIGINAL: TFMTBCDField;
    dtsLancamentosOS: TDataSource;
    qryFolhaOS: TSQLQuery;
    qryFolhaOSVALORORIGINAL: TFMTBCDField;
    qryFolhaOSNROPARCELAS: TFMTBCDField;
    qryFolhaOSDTEMPRESTIMO: TSQLTimeStampField;
    qryFolhaOSNOME: TWideStringField;
    dtsFolhaOS: TDataSource;
    sqlFLANVALORSERVICO: TFMTBCDField;
    cdsFLANVALORSERVICO: TFMTBCDField;
    sqlOrdemServicoPLACA: TWideStringField;
    cdsOrdemServicoPLACA: TWideStringField;
    sqlFLANCODAPLICACAO: TWideStringField;
    cdsFLANCODAPLICACAO: TWideStringField;
    sqlFLANRATCCU: TSQLDataSet;
    sqlFLANRATCCUCODCOLIGADA: TFMTBCDField;
    sqlFLANRATCCUIDLAN: TFMTBCDField;
    sqlFLANRATCCUCODCCUSTO: TWideStringField;
    sqlFLANRATCCUVALOR: TFMTBCDField;
    sqlFLANRATCCUIDRATCCU: TFMTBCDField;
    sqlFLANRATCCUPERCENTUAL: TFMTBCDField;
    dspFLANRATCCU: TDataSetProvider;
    cdsFLANRATCCU: TClientDataSet;
    cdsFLANRATCCUCODCOLIGADA: TFMTBCDField;
    cdsFLANRATCCUIDLAN: TFMTBCDField;
    cdsFLANRATCCUCODCCUSTO: TWideStringField;
    cdsFLANRATCCUVALOR: TFMTBCDField;
    cdsFLANRATCCUIDRATCCU: TFMTBCDField;
    cdsFLANRATCCUPERCENTUAL: TFMTBCDField;
    sqlOSProdutoGERAFINANCEIRO: TFMTBCDField;
    sqlOSProdutoGERAFOLHA: TFMTBCDField;
    cdsOSProdutoGERAFINANCEIRO: TFMTBCDField;
    cdsOSProdutoGERAFOLHA: TFMTBCDField;
    cdsClasseOSWORKFLOWRH: TWideStringField;
    sqlOSParcelasFinanCODCOLIGADA: TFMTBCDField;
    sqlOSParcelasFinanIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlOSParcelasFinanIDCRMORDEMSERVICO: TFMTBCDField;
    sqlOSParcelasFinanIDPARC: TFMTBCDField;
    sqlOSParcelasFinanPERCENTUAL: TFMTBCDField;
    sqlOSParcelasFinanVENCIMENTO: TSQLTimeStampField;
    sqlOSParcelasFinanSTATUS: TFMTBCDField;
    cdsOSParcelasFinanCODCOLIGADA: TFMTBCDField;
    cdsOSParcelasFinanIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    cdsOSParcelasFinanIDCRMORDEMSERVICO: TFMTBCDField;
    cdsOSParcelasFinanIDPARC: TFMTBCDField;
    cdsOSParcelasFinanPERCENTUAL: TFMTBCDField;
    cdsOSParcelasFinanVENCIMENTO: TSQLTimeStampField;
    cdsOSParcelasFinanSTATUS: TFMTBCDField;
    sqlOrdemServicoCLASSE: TWideStringField;
    cdsOrdemServicoCLASSE: TWideStringField;
    sqlFLANNUMBLOQUEIOS: TFMTBCDField;
    cdsFLANNUMBLOQUEIOS: TFMTBCDField;
    sqlOsFunc: TSQLDataSet;
    sqlOsFuncCODCOLIGADA: TFMTBCDField;
    sqlOsFuncIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlOsFuncIDCRMORDEMSERVICO: TFMTBCDField;
    sqlOsFuncCHAPA: TWideStringField;
    sqlOsFuncSTATUS: TFMTBCDField;
    dspOsFunc: TDataSetProvider;
    cdsOsFunc: TClientDataSet;
    cdsOsFuncCODCOLIGADA: TFMTBCDField;
    cdsOsFuncIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    cdsOsFuncIDCRMORDEMSERVICO: TFMTBCDField;
    cdsOsFuncCHAPA: TWideStringField;
    cdsOsFuncSTATUS: TFMTBCDField;
    dtsOsFunc: TDataSource;
    sqlOsFuncNOME: TWideStringField;
    cdsOsFuncNOME: TWideStringField;
    sqlOSParcelasFinanVALOR: TFMTBCDField;
    cdsOSParcelasFinanVALOR: TFMTBCDField;
    cdsOSParcelasFinanSOMA: TAggregateField;
    sqlOrdemServicoDATAENTREGA: TSQLTimeStampField;
    cdsOrdemServicoDATAENTREGA: TSQLTimeStampField;
    sqlOrdemServicoCODTB1FLX: TWideStringField;
    cdsOrdemServicoCODTB1FLX: TWideStringField;
    sqlOrdemServicoPLANOFINANCEIRO: TWideStringField;
    cdsOrdemServicoPLANOFINANCEIRO: TWideStringField;
    cdsOSParcelasFinanTOTAL: TAggregateField;
    sqlFLANRATCCUCODNATFINANCEIRA: TWideStringField;
    sqlFLANRATCCUCODCOLNATFINANCEIRA: TFMTBCDField;
    cdsFLANRATCCUCODNATFINANCEIRA: TWideStringField;
    cdsFLANRATCCUCODCOLNATFINANCEIRA: TFMTBCDField;
    sqlOSProdutoCODTBORCAMENTO: TWideStringField;
    sqlOSProdutoCODCOLTBORCAMENTO: TFMTBCDField;
    cdsOSProdutoCODTBORCAMENTO: TWideStringField;
    cdsOSProdutoCODCOLTBORCAMENTO: TFMTBCDField;
    sqlCRMOsPrdCODTBORCAMENTO: TWideStringField;
    sqlCRMOsPrdCODCOLTBORCAMENTO: TFMTBCDField;
    cdsCRMOsPrdCODTBORCAMENTO: TWideStringField;
    cdsCRMOsPrdCODCOLTBORCAMENTO: TFMTBCDField;
    sqlCRMOsPrdCODTBORCAMENTODESC: TWideStringField;
    cdsCRMOsPrdCODTBORCAMENTODESC: TWideStringField;
    sqlOSProdutoCODTBORCAMENTODESC: TWideStringField;
    cdsOSProdutoCODTBORCAMENTODESC: TWideStringField;
    sqlOSProdutoSEMDESCONTO: TFMTBCDField;
    cdsOSProdutoSEMDESCONTO: TFMTBCDField;
    sqlOrdemServicoDESCONTORH: TFMTBCDField;
    cdsOrdemServicoDESCONTORH: TFMTBCDField;
    procedure cdsOrdemServicoBeforePost(DataSet: TDataSet);
    procedure cdsOrdemServicoAfterInsert(DataSet: TDataSet);
    procedure dtsOrdemServicoStateChange(Sender: TObject);
    procedure cdsOrdemServicoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure dtsOrdemServicoDataChange(Sender: TObject; Field: TField);
    procedure cdsOSProblemaAfterInsert(DataSet: TDataSet);
    procedure cdsOSProblemaBeforePost(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsOSProdutoBeforePost(DataSet: TDataSet);
    procedure cdsOSProdutoAfterInsert(DataSet: TDataSet);
    procedure cdsOrdemServicoTIPOChange(Sender: TField);
    procedure BaixaEstoque(Produto: Integer; Filial: Integer; Local: String; Quantidade: Real);
    function ExisteItemSemSaldoOrdem(IdOrdem: Integer): Boolean;
    function ExisteItemSemSaldoPlano(IdPlano: Integer): Boolean;
    function ExisteItemNaoProcessado(IdOrdem: Integer): Boolean;
    procedure GeraMovimento(OrdemServico: Integer; TipoMovimento: String; StatusOrdemProduto : String);
    procedure ProcessaOrdemServico(OrdemServico: Integer);
    function SaldoItem(Produto: Integer; Filial: Integer; Local: String): Real;
    procedure dtsOSProdutoDataChange(Sender: TObject; Field: TField);
    procedure cdsApontamentoAfterInsert(DataSet: TDataSet);
    procedure cdsApontamentoBeforePost(DataSet: TDataSet);
    procedure cdsApontamentoDATAChange(Sender: TField);
    procedure cdsApontamentoHORAChange(Sender: TField);
    procedure cdsApontamentoDATAFIMChange(Sender: TField);
    procedure cdsApontamentoHORAFIMChange(Sender: TField);
    procedure sqlRelOSCalcFields(DataSet: TDataSet);
    procedure cdsOrdemServicoIDCRMOBJETOChange(Sender: TField);
    procedure cdsOSIndicadorBeforePost(DataSet: TDataSet);
    procedure cdsOrdemServicoIDCRMCLASSEOSChange(Sender: TField);
    procedure cdsFLANReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsCRMOsPrdAfterInsert(DataSet: TDataSet);
    procedure cdsOSFinanceiroReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsAnexosAfterInsert(DataSet: TDataSet);
    procedure dspOSProdutoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsPFEMPRTReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsOSFolhaReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure dspOrdemServicoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsOSParcelasFinanAfterEdit(DataSet: TDataSet);
    procedure cdsOsFuncAfterInsert(DataSet: TDataSet);
    procedure cdsOSProdutoNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure buscaUnidade;
    procedure buscaNomeCentroCusto(idColigada:integer;codCCusto:string);
    procedure buscaNomeFilial(idColigada:integer;CodFilial:string);
    procedure atualizaStatusServico(CodColigada,IdItemOrdemServico:Integer);
    procedure excluiItens_PlanoManutencao(CodColigada, IdOrdemServico, IdPlanoManutencao:Integer);
    procedure insereIndicadorOrdemServico(CodColigada,IdOrdemServico,IdObjeto,IdPlanoManutencao:integer);
    procedure ContabilizaApontamentoHoras;
    function  GeraOS(CodColigada,IdObjeto:Integer):integer;
    function  GeraItensOS(CodColigada,IdOrdemServico,IdObjeto, IdPlano:Integer):boolean;
    procedure atualizaPosicaoAtualIndicadores(CodColigada,IdOrdemServico,IdObjetoIndicador:integer; posicaoAtual:Real);
    function buscaOSnaoFinalizadaPlano(CodColigada, IdOrdemServico,  IdPlano, IdObjeto:integer): integer;
    function ExisteIndicadorNaoAlterado: Boolean;
    function InserirParcelas(Codtdo : String) : String;
    function VerificaLancamentosBaixados(codcoligada, idcrmOrdemServicoProduto, idcrmOrdemServico : integer) : boolean;
    procedure EstornarLancamentos(codcoligada, idcrmOrdemServicoProduto, idcrmOrdemServico : integer);
    function VerificaFolhaBaixada: boolean;
  end;

var
  dmOrdemServico: TdmOrdemServico;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadOrdemServico, udmPrincipal,
  untCadOrdemServicoApontamento, uFLAN, uEmail;

{$R *.dfm}

procedure TdmOrdemServico.atualizaPosicaoAtualIndicadores(CodColigada,
  IdOrdemServico, IdObjetoIndicador: integer; posicaoAtual:Real);
var
  txt:string;
begin
  txt := ' UPDATE CRMORDEMSERVICOINDICADOR SET POSICAOATUAL = ' + FloatToStr(posicaoAtual) +
         ' WHERE CODCOLIGADA = ' + IntToStr(CodColigada) +
         '   AND IDCRMORDEMSERVICO = ' + IntToStr(IdOrdemServico) +
         '   AND IDCRMOBJETOINDICADORUSO = ' + IntToStr(IdObjetoIndicador);
  pExec(txt);
end;

procedure TdmOrdemServico.atualizaStatusServico(CodColigada, IdItemOrdemServico: Integer);
var
  txt: string;
  //qry:TSQLQuery;
begin
  //CriaQuery(qry);
  //try
    {qry.SQL.Add(' DECLARE @CODCOLIGADA INT                                   ');
    qry.SQL.Add(' DECLARE @IDCRMORDEMSERVICOPRODUTO INT                      ');
    qry.SQL.Add(' DECLARE @STATUS VARCHAR(1)                                 ');
    qry.SQL.Add(' DECLARE @QTDESERVICO NUMERIC(15,4)                         ');
    qry.SQL.Add(' DECLARE @QTDEAPONTADA NUMERIC(15,4)                        ');
    qry.SQL.Add('');
    qry.SQL.Add(' SET @CODCOLIGADA = :CODCOLIGADA                            ');
    qry.SQL.Add(' SET @IDCRMORDEMSERVICOPRODUTO = :IDCRMORDEMSERVICOPRODUTO  ');
    qry.SQL.Add('');
    qry.SQL.Add(' SELECT @QTDESERVICO = NVL(QUANTIDADE,0)                 ');
    qry.SQL.Add(' FROM CRMORDEMSERVICOPRODUTO                                ');
    qry.SQL.Add(' WHERE CODCOLIGADA = @CODCOLIGADA                           ');
    qry.SQL.Add('   AND IDCRMORDEMSERVICOPRODUTO = @IDCRMORDEMSERVICOPRODUTO ');
    qry.SQL.Add('');
    qry.SQL.Add(' SELECT @QTDEAPONTADA = NVL(SUM(NVL(QUANTIDADE,0)),0) ');
    qry.SQL.Add(' FROM CRMORDEMSERVICOAPONTAMENTO                            ');
    qry.SQL.Add(' WHERE CODCOLIGADA = @CODCOLIGADA                           ');
    qry.SQL.Add('   AND IDCRMORDEMSERVICOPRODUTO = @IDCRMORDEMSERVICOPRODUTO ');
    qry.SQL.Add('');
    qry.SQL.Add(' IF @QTDEAPONTADA = 0 SET @STATUS = ''P''                   ');
    qry.SQL.Add(' ELSE IF @QTDEAPONTADA >= @QTDESERVICO SET @STATUS = ''F''  ');
    qry.SQL.Add(' ELSE SET @STATUS = ''I''                                   ');
    qry.SQL.Add('');
    qry.SQL.Add(' UPDATE CRMORDEMSERVICOPRODUTO SET STATUS = @STATUS         ');
    qry.SQL.Add(' WHERE CODCOLIGADA = @CODCOLIGADA                           ');
    qry.SQL.Add('   AND IDCRMORDEMSERVICOPRODUTO = @IDCRMORDEMSERVICOPRODUTO ');
    qry.ParamByName('CODCOLIGADA').AsInteger := CodColigada;
    qry.ParamByName('IDCRMORDEMSERVICOPRODUTO').AsInteger := IdItemOrdemServico;}
    txt := ' DECLARE ' +
           '   varCODCOLIGADA INT; ' +
           '   varIDCRMORDEMSERVICOPRODUTO INT; ' +
           '   varSTATUS VARCHAR(1); ' +
           '   varQTDESERVICO NUMERIC(15,4); ' +
           '   varQTDEAPONTADA NUMERIC(15,4); ' +
           ' begin ' +
           '   varCODCOLIGADA := ' + IntToStr(CodColigada) + '; ' +
           '   varIDCRMORDEMSERVICOPRODUTO := ' + IntToStr(IdItemOrdemServico) + '; ' +
           '   SELECT NVL(QUANTIDADE,0) INTO varQTDESERVICO ' +
           '   FROM CRMORDEMSERVICOPRODUTO ' +
           '   WHERE CODCOLIGADA = varCODCOLIGADA ' +
           '     AND IDCRMORDEMSERVICOPRODUTO = varIDCRMORDEMSERVICOPRODUTO; ' +
           '   SELECT NVL(SUM(NVL(QUANTIDADE,0)),0) INTO varQTDEAPONTADA ' +
           '   FROM CRMORDEMSERVICOAPONTAMENTO ' +
           '   WHERE CODCOLIGADA = varCODCOLIGADA ' +
           '     AND IDCRMORDEMSERVICOPRODUTO = varIDCRMORDEMSERVICOPRODUTO; ' +
           '   IF varQTDEAPONTADA = 0 then varSTATUS := ''P''; ' +
           '   ELSIF varQTDEAPONTADA >= varQTDESERVICO then varSTATUS := ''F'' ; ' +
           '   ELSE varSTATUS := ''I''; ' +
           '   END IF; ' +
           '   UPDATE CRMORDEMSERVICOPRODUTO SET STATUS = varSTATUS ' +
           '   WHERE CODCOLIGADA = varCODCOLIGADA ' +
           '     AND IDCRMORDEMSERVICOPRODUTO = varIDCRMORDEMSERVICOPRODUTO; ' +
           ' end; ';
    pExec(txt);
  //finally
    //qry.Close;
    //qry.Free;
  //end;
end;

procedure TdmOrdemServico.BaixaEstoque(Produto: Integer; Filial: Integer; Local: String; Quantidade: Real);
var ValorCustoMedio : Real;
    sqlAux : TSQLQuery;
begin
  sqlAux := TSQLQuery.Create(Self);
  sqlAux.SQLConnection := dmPrincipal.Conn;

  with dmPrincipal do
  begin
    sqlAux.Close;
    sqlAux.CommandText := ' SELECT TIPO FROM TPRODUTO WHERE CODCOLPRD = ' + IntToStr(fGetColigada) + ' AND IDPRD = ' + IntToStr(Produto);
    sqlAux.Open;

    if sqlAux.FieldByName('TIPO').AsString = 'S' then
      Exit;

    sqlAux.Close;
    sqlAux.CommandText := ' SELECT CUSTOMEDIO FROM TPRD WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDPRD = ' + IntToStr(Produto);
    sqlAux.Open;

    ValorCustoMedio := sqlAux.FieldByName('CUSTOMEDIO').AsFloat;
  end;

  pExec(' UPDATE TPRDLOC SET SALDOFISICO2 = SALDOFISICO2 - ' + FormataFloatSQL(Quantidade) +
        '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDPRD = ' + IntToStr(Produto) +
        '    AND CODLOC = ' + QuotedStr(Local) + '    AND CODFILIAL = ' + IntToStr(Filial));

  sqlAux.Destroy;
end;

procedure TdmOrdemServico.buscaNomeCentroCusto(idColigada:integer;codCCusto:string);
var
  qry:TSQLQuery;
begin
  CriaQuery(qry);
  try
    qry.SQL.Add(' SELECT NOME FROM GCCUSTO A ');
    qry.SQL.Add(' WHERE A.CODCOLIGADA = :CODCOLIGADA ');
    qry.SQL.add('   AND A.CODCCUSTO = :CODCCUSTO ');
    qry.ParamByName('CODCOLIGADA').AsInteger := idColigada;
    qry.ParamByName('CODCCUSTO').asString := codCCusto;
    qry.Open;
    if not (cdsOrdemServico.State in [dsInsert,dsEdit]) then cdsOrdemServico.Edit;
    cdsOrdemServicoNOMECENTROCUSTO.AsString := qry.FieldByName('Nome').AsString;
  finally
    qry.close;
    qry.free;
  end;
end;

procedure TdmOrdemServico.buscaNomeFilial(idColigada: integer;
  CodFilial: string);
begin
end;

function TdmOrdemServico.buscaOSnaoFinalizadaPlano(CodColigada, IdOrdemServico,
  IdPlano, IdObjeto: integer): integer;
var
  qry:TSQLQuery;
begin
  result := 0;
  CriaQuery(qry);
  try
    qry.SQL.Add(' SELECT A.IDCRMORDEMSERVICO ');
    qry.SQL.Add(' FROM CRMORDEMSERVICOPRODUTO A    ');
    qry.SQL.Add(' INNER JOIN CRMORDEMSERVICO B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMORDEMSERVICO = A.IDCRMORDEMSERVICO ');
    qry.SQL.Add(' WHERE rownum = 1 AND A.CODCOLIGADA = ' + IntToStr(CodColigada));
    qry.SQL.Add('   AND B.STATUS IN (''I'',''P'')   ');
    qry.SQL.Add('   AND A.IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlano));
    qry.SQL.Add('   AND B.IDCRMOBJETO = ' + IntToStr(IdObjeto));
    qry.SQL.Add('   AND A.IDCRMORDEMSERVICO <>   ' + IntToStr(IdOrdemServico));
    qry.SQL.Add(' ORDER BY A.IDCRMORDEMSERVICO DESC ');
    qry.Open;
    if not qry.IsEmpty then result := qry.FieldByName('IDCRMORDEMSERVICO').AsInteger;
  finally
    qry.close;
    qry.free;
  end;
end;

procedure TdmOrdemServico.buscaUnidade;
var
  qry:TSQLQuery;
begin
  CriaQuery(qry);
  try
    qry.SQL.Add(' SELECT A.CODUNDCONTROLE,                         ');
    qry.SQL.Add('        B.DESCRICAO                               ');
    qry.SQL.Add(' FROM TPRODUTODEF A                               ');
    qry.SQL.Add(' INNER JOIN TUND B ON B.CODUND = A.CODUNDCONTROLE ');
    qry.SQL.Add(' WHERE A.CODCOLIGADA = :CODCOLIGADA               ');
    qry.SQL.Add('   AND A.IDPRD = :IDPRD                           ');
    qry.ParamByName('CODCOLIGADA').AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
    qry.ParamByName('IDPRD').AsInteger := cdsOSProdutoIDPRD.AsInteger;
    qry.Open;
    if qry.FieldByName('CODUNDCONTROLE').AsString <> '' then
    begin
      if not (cdsOSProduto.State in [dsInsert,dsEdit]) then cdsOSProduto.Edit;
      cdsOSProdutoCODUND.AsString := qry.FieldByName('CODUNDCONTROLE').AsString;
      cdsOSProdutoDESCRICAOUNIDADE.AsString := qry.FieldByName('DESCRICAO').AsString;
    end;
  finally
    qry.Close;
    qry.Free;
  end;
end;

procedure TdmOrdemServico.cdsAnexosAfterInsert(DataSet: TDataSet);
begin
  cdsAnexosCODCOLIGADA.AsInteger := cdsOrdemServicoCODCOLIGADA.AsInteger;
  cdsAnexosIDCRMORDEMSERVICO.AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
end;

procedure TdmOrdemServico.cdsApontamentoAfterInsert(DataSet: TDataSet);
begin
  cdsApontamentoCODCOLIGADA.AsInteger := fGetColigada;
  cdsApontamentoIDCRMORDEMSERVICO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
  cdsApontamentoIDCRMORDEMSERVICOPRODUTO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
  cdsApontamentoDATA.AsDateTime := Now;
  cdsApontamentoHORA.AsDateTime := StrToDateTime('08:00');
  cdsApontamentoDATAFIM.AsDateTime := Now;
  cdsApontamentoHORAFIM.AsDateTime := StrToDateTime('18:00');
  cdsApontamentoDATACRIACAO.AsDateTime := Now;
  cdsApontamentoUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmOrdemServico.cdsApontamentoBeforePost(DataSet: TDataSet);
begin
  if (cdsApontamento.FieldByName('IDCRMORDEMSERVICOAPONTAMENTO').IsNull) then
    cdsApontamento.FieldByName('IDCRMORDEMSERVICOAPONTAMENTO').AsInteger := GeraCodigo('IDCRMORDEMSERVICOAPONTAMENTO');

  cdsApontamentoDATAALTERACAO.AsDateTime := Now;
  cdsApontamentoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmOrdemServico.cdsApontamentoDATAChange(Sender: TField);
begin
  ContabilizaApontamentoHoras;
end;

procedure TdmOrdemServico.cdsApontamentoDATAFIMChange(Sender: TField);
begin
  ContabilizaApontamentoHoras;
end;

procedure TdmOrdemServico.cdsApontamentoHORAChange(Sender: TField);
begin
  ContabilizaApontamentoHoras;
end;

procedure TdmOrdemServico.cdsApontamentoHORAFIMChange(Sender: TField);
begin
  ContabilizaApontamentoHoras;
end;

procedure TdmOrdemServico.cdsCRMOsPrdAfterInsert(DataSet: TDataSet);
begin
  cdsCRMOsPrdCODCOLIGADA.AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
  cdsCRMOsPrdIDCRMORDEMSERVICOPRODUTO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
  cdsCRMOsPrdIDCRMORDEMSERVICO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger
end;

procedure TdmOrdemServico.cdsFLANReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  Application.MessageBox(PChar(e.Message), 'CRMi', MB_ICONWARNING);
end;

procedure TdmOrdemServico.cdsOrdemServicoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadOrdemServico <> NIl then
    frmCadOrdemServico.pRefresh;
end;

procedure TdmOrdemServico.cdsOrdemServicoAfterInsert(DataSet: TDataSet);
var IDCRMMAODEOBRA : Integer;
begin
  cdsOrdemServicoCODCOLIGADA.Value := fGetColigada;
  cdsOrdemServicoTIPO.AsString := 'I';
  //cdsOrdemServicoCLASSE.AsString := 'P';

  { P = PENDENTE
    I = INICIADO
    F = FINALIZADA
    C = CANCELADA }
  cdsOrdemServicoSTATUS.AsString := 'P';
  cdsOrdemServicoDATAEMISSAO.AsDateTime := Now;
  cdsOrdemServicoDATAABERTURA.AsDateTime := Now;
//  cdsOrdemServicoDATAPROGRAMACAO.AsDateTime := Now;
//  cdsOrdemServicoDATAENCERRAMENTO.AsDateTime := Now;
  cdsOrdemServicoDATACRIACAO.AsDateTime := Now;
  cdsOrdemServicoUSUARIOCRIACAO.Value := fGetNomeUsuario;

  IDCRMMAODEOBRA := RetornaIDCRMMAODEOBRA(UpperCase(fGetNomeUsuario));

  if IDCRMMAODEOBRA <> 0 then
  begin
    cdsOrdemServicoIDCRMMAODEOBRA.AsInteger := IDCRMMAODEOBRA;
    cdsOrdemServicoNOMEMAODEOBRA.AsString := SQLExecuteRetornoString('SELECT NOME FROM CRMMAODEOBRA WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMMAODEOBRA = ' + IntToStr(IDCRMMAODEOBRA), 'NOME')
  end;
end;

procedure TdmOrdemServico.cdsOrdemServicoBeforePost(DataSet: TDataSet);
begin
  if (cdsOrdemServico.FieldByName('IDCRMORDEMSERVICO').IsNull) then
  begin
    cdsOrdemServico.FieldByName('IDCRMORDEMSERVICO').AsInteger := GeraCodigo('IDCRMORDEMSERVICO');
    cdsOrdemServicoNUMEROS.AsString := FormatFloat('000000000', cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger);
  end;

  cdsOrdemServicoDATAEMISSAO.AsDateTime := cdsOrdemServicoDATAABERTURA.AsDateTime;
  cdsOrdemServicoDATAALTERACAO.AsDateTime := Now;
  cdsOrdemServicoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmOrdemServico.cdsOrdemServicoIDCRMCLASSEOSChange(Sender: TField);
begin
  if not (cdsOrdemServico.State in [dsInsert,dsEdit]) then cdsOrdemServico.Edit;
    cdsOrdemServicoCLASSE.AsString := cdsClasseOSTIPOCLASSE.AsString;
  if frmCadOrdemServico <> Nil then
  begin
    if cdsOrdemServicoCLASSE.Value = 'P' then
    begin
      frmCadOrdemServico.btInserir.Enabled := False;
      frmCadOrdemServico.btEditar.Enabled := False;
      frmCadOrdemServico.btExcluir.Enabled := False;
    end
    else
    begin
      frmCadOrdemServico.btInserir.Enabled := True;
      frmCadOrdemServico.btEditar.Enabled := True;
      frmCadOrdemServico.btExcluir.Enabled := True;
    end;
  end;
end;

procedure TdmOrdemServico.cdsOrdemServicoIDCRMOBJETOChange(Sender: TField);
begin
  try
    if dmOrdemServico.cdsOrdemServicoIDCRMOBJETO.AsInteger = 0 then
      dmOrdemServico.cdsOrdemServicoCODFILIAL.Clear
    else
      dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger :=  StrToInt(SQLExecuteRetornoString('SELECT CODFILIAL FROM CRMOBJETO WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ' ) OR (CODCOLIGADA = 0) AND IDCRMOBJETO = ' + IntToStr(dmOrdemServico.cdsOrdemServicoIDCRMOBJETO.AsInteger) + ')', 'CODFILIAL'));
  except
    dmOrdemServico.cdsOrdemServicoCODFILIAL.Clear;
  end;
end;

procedure TdmOrdemServico.cdsOrdemServicoTIPOChange(Sender: TField);
begin
  if frmCadOrdemServico <> Nil then
  begin
    if frmCadOrdemServico.dbrTipo.Value = 'I' then
    begin
      frmCadOrdemServico.dbedt_CODCFO.Enabled := False;
      frmCadOrdemServico.dbedt_CODCFO.Color := clBtnFace;
      frmCadOrdemServico.dbedt_NOME.Enabled := False;
      frmCadOrdemServico.dbedt_NOME.Color := clBtnFace;

      if cdsOrdemServico.State <> dsBrowse then
      begin
        cdsOrdemServicoCODCFO.Clear;
        cdsOrdemServicoNOMECLIENTE.Clear;
      end;
    end
    else
    begin
      frmCadOrdemServico.dbedt_CODCFO.Enabled := True;
      frmCadOrdemServico.dbedt_CODCFO.Color := clWindow;
      frmCadOrdemServico.dbedt_NOME.Enabled := True;
      frmCadOrdemServico.dbedt_NOME.Color := clWindow;
    end;
  end;
end;

procedure TdmOrdemServico.cdsOSFinanceiroReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  Application.MessageBox(PChar(e.Message), 'CRMi', MB_ICONWARNING);
end;

procedure TdmOrdemServico.cdsOSFolhaReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  Application.MessageBox(PChar(e.Message), 'CRMi', MB_ICONWARNING);
end;

procedure TdmOrdemServico.cdsOsFuncAfterInsert(DataSet: TDataSet);
begin
  cdsOSFuncCODCOLIGADA.AsInteger := fGetColigada;
  cdsOSFuncIDCRMORDEMSERVICOPRODUTO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
  cdsOSFuncIDCRMORDEMSERVICO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
  cdsOSFuncSTATUS.AsInteger := 0;
end;

procedure TdmOrdemServico.cdsOSIndicadorBeforePost(DataSet: TDataSet);
begin
  cdsOSIndicadorFLAGALTERADO.AsString := 'S';
end;

procedure TdmOrdemServico.cdsOSParcelasFinanAfterEdit(DataSet: TDataSet);
begin
  DataSet.FieldByName('STATUS').AsInteger := 0;
end;

procedure TdmOrdemServico.cdsOSProblemaAfterInsert(DataSet: TDataSet);
begin
  cdsOSProblemaCODCOLIGADA.Value := fGetColigada;
  cdsOSProblemaIDCRMORDEMSERVICO.AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
  cdsOSProblemaDATACRIACAO.AsDateTime := Now;
  cdsOSProblemaUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmOrdemServico.cdsOSProblemaBeforePost(DataSet: TDataSet);
begin
  if (cdsOSProblema.FieldByName('IDCRMORDEMSERVICOPROBLEMA').IsNull) then
    cdsOSProblema.FieldByName('IDCRMORDEMSERVICOPROBLEMA').AsInteger := GeraCodigo('IDCRMORDEMSERVICOPROBLEMA');

  cdsOSProblemaDATAALTERACAO.AsDateTime := Now;
  cdsOSProblemaUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmOrdemServico.cdsOSProdutoAfterInsert(DataSet: TDataSet);
begin
  {STATUS P = PENDENTE (PRODUTO E SERVIÇO), S = SOLICITACAO COMPRA (PRODUTO), B = BAIXADO (PRODUTO), C = CANCELADO (PRODUTO E SERVIÇO) I = SERVIÇO INICIADO (SERVICO), F = SERVIÇO FINALIZADO (SERVIÇO) }
  cdsOSProdutoCODCOLIGADA.Value := fGetColigada;
  cdsOSProdutoIDCRMORDEMSERVICO.AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
  cdsOSProdutoDATACRIACAO.AsDateTime := Now;
  cdsOSProdutoUSUARIOCRIACAO.Value := fGetNomeUsuario;
  cdsOSProdutoSTATUS.AsString := 'P';
  cdsOSProduto.FieldByName('IDCRMORDEMSERVICOPRODUTO').AsInteger := GeraCodigo('IDCRMORDEMSERVICOPRODUTO');
end;

procedure TdmOrdemServico.cdsOSProdutoBeforePost(DataSet: TDataSet);
begin
  cdsOSProdutoDATAALTERACAO.AsDateTime := Now;
  cdsOSProdutoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmOrdemServico.cdsOSProdutoNewRecord(DataSet: TDataSet);
begin
  cdsOSProdutoSEMDESCONTO.AsInteger := 0;
end;

procedure TdmOrdemServico.cdsPFEMPRTReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  Application.MessageBox(PChar(e.Message), 'CRMi', MB_ICONWARNING);
end;

procedure TdmOrdemServico.ContabilizaApontamentoHoras;
begin
  cdsApontamentoQUANTIDADE.AsFloat := 24 * (StrToDateTime( FormatDateTime('DD/MM/YYYY', cdsApontamentoDATAFIM.AsDateTime) + ' ' + FormatDateTime('HH:NN:SS', cdsApontamentoHORAFIM.AsDateTime)) -
    StrToDateTime( FormatDateTime('DD/MM/YYYY', cdsApontamentoDATA.AsDateTime) + ' ' + FormatDateTime('HH:NN:SS', cdsApontamentoHORA.AsDateTime)));
end;

procedure TdmOrdemServico.DataModuleCreate(Sender: TObject);
begin
  cdsFilial.Close;
  sqlFilial.Params[0].AsInteger := fGetColigada;
  cdsFilial.Open;
  cdsClasseOS.Close;
  cdsClasseOS.Params.ParamByName('PColigada').AsInteger := fGetColigada;
  cdsClasseOS.Open;
end;

procedure TdmOrdemServico.excluiItens_PlanoManutencao(CodColigada,
  IdOrdemServico, IdPlanoManutencao: Integer);
var
  qry:TSQLQuery;
begin
  CriaQuery(qry);
  try
    if idPlanoManutencao <> 0 then
    begin
      qry.SQL.Add(' DELETE FROM CRMORDEMSERVICOPRODUTO ');
      qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
      qry.SQL.Add('   AND IDCRMORDEMSERVICO = ' + IntToStr(IdOrdemServico));
      qry.SQL.Add('   AND IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlanoManutencao));
      pExec(qry.SQL.Text);
      qry.SQL.Clear;
      qry.SQL.Add(' DELETE FROM CRMORDEMSERVICOINDICADOR ');
      qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
      qry.SQL.Add('   AND IDCRMORDEMSERVICO = ' + IntToStr(IdOrdemServico));
      qry.SQL.Add('   AND IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlanoManutencao));
      pExec(qry.SQL.Text);
    end
    else
    begin
      qry.SQL.Add(' SELECT COUNT(*) QTDE FROM CRMORDEMSERVICOPRODUTO ');
      qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
      qry.SQL.Add('   AND IDCRMORDEMSERVICO = ' + IntToStr(IdOrdemServico));
      qry.SQL.Add('   AND NVL(IDCRMPLANOMANUTENCAO,0) = ' + IntToStr(IdPlanoManutencao));
      qry.Open;
      if qry.FieldByName('QTDE').AsInteger = 0 then
      begin
        qry.Close;
        qry.SQL.Clear;
        qry.SQL.Add(' DELETE FROM CRMORDEMSERVICOINDICADOR ');
        qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
        qry.SQL.Add('   AND IDCRMORDEMSERVICO = ' + IntToStr(IdOrdemServico));
        qry.SQL.Add('   AND IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlanoManutencao));
        pExec(qry.SQL.Text);
      end;
    end;
  finally
    qry.Close;
    qry.Free;
  end;
end;

procedure TdmOrdemServico.dspOrdemServicoGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMORDEMSERVICO';
end;

procedure TdmOrdemServico.dspOSProdutoGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMORDEMSERVICOPRODUTO';
end;

procedure TdmOrdemServico.dtsOrdemServicoDataChange(Sender: TObject;
  Field: TField);
begin
  cdsOSProblema.Close;
  sqlOSProblema.Params[0].AsInteger := fGetColigada;
  sqlOSProblema.Params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
  cdsOSProblema.Open;

  cdsOSProduto.Close;
  sqlOSProduto.Params[0].AsInteger := fGetColigada;
  sqlOSProduto.Params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
  cdsOSProduto.Open;

  cdsOSIndicador.Close;
  sqlOSIndicador.Params[0].AsInteger := cdsOrdemServicoCODCOLIGADA.AsInteger;
  sqlOSIndicador.Params[1].AsInteger := cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger;
  cdsOSIndicador.Open;
end;

procedure TdmOrdemServico.dtsOrdemServicoStateChange(Sender: TObject);
begin
  if dtsOrdemServico.State = dsEdit then
    if (frmCadOrdemServico <> nil) then
      frmCadOrdemServico.PageControl1.ActivePageIndex := 1;
end;

procedure TdmOrdemServico.dtsOSProdutoDataChange(Sender: TObject;
  Field: TField);
begin
  cdsApontamento.Close;
  sqlApontamento.Params[0].AsInteger := cdsOSProdutoCODCOLIGADA.AsInteger;
  sqlApontamento.Params[1].AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
  sqlApontamento.Params[2].AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
  cdsApontamento.Open;

{  if frmCadOrdemServico <> Nil then
  begin
    frmCadOrdemServico.btInserirApontamento.Enabled := (cdsOSProdutoTIPOPRD.AsString = 'S') and (cdsOrdemServicoSTATUS.AsString = 'I') and (cdsOSProdutoSTATUS.AsString <> 'F');
    frmCadOrdemServico.btEditarApontamento.Enabled := (cdsOSProdutoTIPOPRD.AsString = 'S') and (cdsOrdemServicoSTATUS.AsString = 'I') and (cdsOSProdutoSTATUS.AsString <> 'F');
    frmCadOrdemServico.btExcluirApontamento.Enabled := (cdsOSProdutoTIPOPRD.AsString = 'S') and (cdsOrdemServicoSTATUS.AsString = 'I') and (cdsOSProdutoSTATUS.AsString <> 'F');
  end;}
end;


procedure TdmOrdemServico.EstornarLancamentos(codcoligada,
  idcrmOrdemServicoProduto, idcrmOrdemServico: integer);
var
  qExec, qConsulta : TSQLQuery;
begin
  qConsulta := TSQLQuery.Create(nil);
  qConsulta.SQLConnection := dmPrincipal.Conn;
  qConsulta.SQL.Add(' SELECT IDLAN '+
                    ' FROM CRMOSFINANCEIRO '+
                    ' WHERE CODCOLIGADA ='+ IntToStr(codcoligada) +
                    ' AND IDCRMORDEMSERVICOPRODUTO ='+ IntToStr(idcrmOrdemServicoProduto) +
                    ' AND IDCRMORDEMSERVICO ='+ IntToStr(idcrmOrdemServico) );
  qConsulta.Open;
  if not qConsulta.IsEmpty then
  begin
    qExec := TSQLQuery.Create(nil);
    qExec.SQLConnection := dmPrincipal.Conn;

    qConsulta.First;
    while not qConsulta.Eof do
    begin
      qExec.Close;
      qExec.SQL.Clear;
      qExec.SQL.Add(' DELETE FROM FLANCOMPL '+
                    ' WHERE CODCOLIGADA ='+ IntToStr(codcoligada) +
                    ' AND IDLAN ='+ qConsulta.FieldByName('IDLAN').AsString );
      try
        qExec.ExecSQL(true);
      except
      end;

      qExec.Close;
      qExec.SQL.Clear;
      qExec.SQL.Add(' DELETE FROM FLANRATCCU '+
                    ' WHERE CODCOLIGADA ='+ IntToStr(codcoligada) +
                    ' AND IDLAN ='+ qConsulta.FieldByName('IDLAN').AsString );
      try
        qExec.ExecSQL(true);
      except
      end;

      qExec.Close;
      qExec.SQL.Clear;
      qExec.SQL.Add(' DELETE FROM FLAN '+
                    ' WHERE CODCOLIGADA ='+ IntToStr(codcoligada) +
                    ' AND IDLAN ='+ qConsulta.FieldByName('IDLAN').AsString );
      try
        qExec.ExecSQL(true);
      except
      end;

      qExec.Close;
      qExec.SQL.Clear;
      qExec.SQL.Add(' DELETE FROM CRMOSFINANCEIRO '+
                    ' WHERE CODCOLIGADA ='+ IntToStr(codcoligada) +
                    ' AND IDLAN ='+ qConsulta.FieldByName('IDLAN').AsString );
      try
        qExec.ExecSQL(true);
      except
      end;

      qConsulta.Next;
    end;

    qExec.Free;
  end;
  qConsulta.Free;
end;

function TdmOrdemServico.ExisteIndicadorNaoAlterado: Boolean;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT * FROM CRMORDEMSERVICOINDICADOR WHERE ((CODCOLIGADA = ' + IntToStr(cdsOrdemServicoCODCOLIGADA.AsInteger) + ') OR (CODCOLIGADA = 0)) ' +
                           '    AND IDCRMORDEMSERVICO = ' + IntToStr(cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger) + ' AND NVL(FLAGALTERADO, ''N'') = ''N'' ';
    sqlAux1.Open;

    Result := not sqlAux1.IsEmpty;
  end;
end;

function TdmOrdemServico.ExisteItemNaoProcessado(IdOrdem: Integer): Boolean;
begin
  with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT * FROM CRMORDEMSERVICOPRODUTO ' +
                             '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                             '    AND STATUS NOT IN (''B'', ''C'', ''F'') ' +
                             '    AND IDCRMORDEMSERVICO = ' + IntToStr(IdOrdem);
      sqlAux1.Open;

      Result := not sqlAux1.IsEmpty;
    end;
end;

function TdmOrdemServico.ExisteItemSemSaldoOrdem(IdOrdem: Integer): Boolean;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT * FROM CRMORDEMSERVICOPRODUTO ' +
                           '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                           '    AND IDCRMORDEMSERVICO = ' + IntToStr(IdOrdem);
    sqlAux1.Open;

    Result := False;

    while not sqlAux1.Eof do
    begin
      sqlAux2.Close;
      sqlAux2.CommandText := ' SELECT SALDOFISICO2 ' +
                             '   FROM TPRDLOC ' +
                             '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                             '    AND CODFILIAL = ' + IntToStr(sqlAux1.FieldByName('CODFILIAL').AsInteger) +
                             '    AND IDPRD = ' + IntToStr(sqlAux1.FieldByName('IDPRD').AsInteger);
      sqlAux2.Open;

      if (sqlAux1.FieldByName('QUANTIDADE').AsFloat > sqlAux2.FieldByName('SALDOFISICO2').AsFloat) then
      begin
        Result := True;
        Break;
      end;

      sqlAux1.Next;
    end;
  end;
end;

function TdmOrdemServico.ExisteItemSemSaldoPlano(IdPlano: Integer): Boolean;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT A.*, B.IDPRD, B.QUANTIDADE FROM CRMPLANOMANUTENCAO A, CRMPLANOMANUTENCAOPRODUTO B, TPRD C ' +
                           '  WHERE A.CODCOLIGADA = ' + IntToStr(fGetColigada) +
                           '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                           '    AND ((B.CODCOLIGADA = C.CODCOLIGADA) OR (C.CODCOLIGADA = 0)) ' +
                           '    AND B.IDPRD = C.IDPRD ' +
                           '    AND C.TIPO <> ''S'' '+
                           '    AND A.IDCRMPLANOMANUTENCAO = B.IDCRMPLANOMANUTENCAO ' +
                           '    AND A.IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlano);
    sqlAux1.Open;

    Result := False;

    while not sqlAux1.Eof do
    begin
      sqlAux2.Close;
      sqlAux2.CommandText := ' SELECT SALDOFISICO2 ' +
                             '   FROM TPRDLOC ' +
                             '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                             '    AND CODFILIAL = ' + IntToStr(sqlAux1.FieldByName('CODFILIAL').AsInteger) +
                             '    AND IDPRD = ' + IntToStr(sqlAux1.FieldByName('IDPRD').AsInteger);
      sqlAux2.Open;

      if sqlAux1.FieldByName('QUANTIDADE').AsFloat > sqlAux2.FieldByName('SALDOFISICO2').AsFloat then
      begin
        Result := True;
        Break;
      end;

      sqlAux1.Next;
    end;
  end;
end;

function TdmOrdemServico.GeraItensOS(CodColigada, IdOrdemServico, IdObjeto,
  IdPlano: Integer): boolean;
var
  qry,qryAux:TSQLQuery;
  usuario:string;
  codFilial:integer;
  data:TDateTime;
begin

  CriaQuery(qry);
  CriaQuery(qryAux);

  try
    qry.SQL.Add(' SELECT CODFILIAL FROM CRMORDEMSERVICO ');
    qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
    qry.SQL.Add('   AND IDCRMORDEMSERVICO = ' + IntToStr(IdOrdemServico));
    qry.Open;
    codFilial := qry.FieldByName('CODFILIAL').AsInteger;

    qryAux.SQL.Add(' SELECT IDPRD, CODUND, CODLOC ,QUANTIDADE, IDCRMPLANOMANUTENCAO ');
    qryAux.SQL.Add(' FROM CRMPLANOMANUTENCAOPRODUTO ');
    qryAux.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
    qryAux.SQL.Add('   AND IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlano));
    qryAux.Open;

    while not qryAux.Eof do
    begin
      qry.Close;
      qry.SQL.Clear;
      qry.SQL.Add(' INSERT INTO CRMORDEMSERVICOPRODUTO(CODCOLIGADA,               ');
      qry.SQL.Add('                                    IDCRMORDEMSERVICOPRODUTO,  ');
      qry.SQL.Add('                                    IDCRMORDEMSERVICO,         ');
      qry.SQL.Add('                                    IDPRD,                     ');
      qry.SQL.Add('                                    STATUS,                    ');
      qry.SQL.Add('                                    CODUND,                    ');
      qry.SQL.Add('                                    CODLOC,                    ');
      qry.SQL.Add('                                    CUSTOMEDIO,                ');
      qry.SQL.Add('                                    QUANTIDADE,                ');
      qry.SQL.Add('                                    DATACRIACAO,               ');
      qry.SQL.Add('                                    USUARIOCRIACAO,            ');
      qry.SQL.Add('                                    DATAALTERACAO,             ');
      qry.SQL.Add('                                    USUARIOALTERACAO,          ');
      qry.SQL.Add('                                    IDCRMPLANOMANUTENCAO)      ');
      qry.SQL.Add(' VALUES ( ' + IntToStr(CodColigada) + ',                       ');
      qry.SQL.Add('          ' + IntToStr(GeraCodigo('IDCRMORDEMSERVICOPRODUTO',CodColigada)) + ', ');
      qry.SQL.Add('          ' + IntToStr(IdOrdemServico) + ',                             ');
      qry.SQL.Add('          ' + qryAux.FieldByName('IDPRD').AsString + ',        ');
      qry.SQL.Add('              ''P'' ,                                          ');
      qry.SQL.Add('          ' + QuotedStr(qryAux.FieldByName('CODUND').AsString) + ', ');
      qry.SQL.Add('          ' + QuotedStr(qryAux.FieldByName('CODLOC').AsString) + ', ');
      qry.SQL.Add('          ' + FormataFloatSQL(fGetCustoMedioProduto(CodColigada, CodFilial, qryAux.FieldByName('IDPRD').AsInteger, qryAux.FieldByName('CODLOC').AsString)) + ', ');
      qry.SQL.Add('          ' + FormataFloatSQL(qryAux.FieldByName('QUANTIDADE').AsFloat) + ', ');
      //qry.SQL.Add('          ' + QuotedStr(FormatDateTime('YYYY-MM-DD', data)) + ',       ');
      qry.SQL.Add('          To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY',data)) + ',''DD/MM/YYYY''), ');
      qry.SQL.Add('          ' + QuotedStr(usuario) + ',                                  ');
      //qry.SQL.Add('          ' + QuotedStr(FormatDateTime('YYYY-MM-DD', data)) + ',       ');
      qry.SQL.Add('          To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY',data)) + ',''DD/MM/YYYY''), ');
      qry.SQL.Add('          ' + QuotedStr(usuario) + ',                                  ');
      qry.SQL.Add('          ' + qryAux.FieldByName('IDCRMPLANOMANUTENCAO').AsString + ') ');
      pExec(qry.SQL.Text);
      qryAux.Next;
    end;

    insereIndicadorOrdemServico(CodColigada,IdOrdemServico,IdObjeto,IdPlano);

    result := true;

  finally
    qry.Close;
    qry.Free;
    qryAux.Close;
    qryAux.Free;
  end;
end;

procedure TdmOrdemServico.GeraMovimento(OrdemServico: Integer;
  TipoMovimento: String; StatusOrdemProduto: String);
var IdMov, IdMovRATCCU, NSeq : Integer;
    Status, Serie, varCODTDO, varCODEVENTO, varNumeroMov, varSolicitante : String;
    Quantidade : Real;
begin
  with dmPrincipal do
  begin

    Status := 'A';

    IdMov := GeraCodigoRM('IDMOV','T');

    if TipoMovimento = SQLExecuteRetornoString('SELECT CODTMVBAIXAESTOQUEOFICINA FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fGetColigada), 'CODTMVBAIXAESTOQUEOFICINA') then
      IdMovRATCCU := GeraCodigoRM('IDMOVRATCCU','T')
    else
      IdMovRATCCU := -1;

    Serie := SQLExecuteRetornoString('SELECT SERIE FROM TTMVSERIE WHERE CODCOLIGADA = ' + IntToStr(cdsOrdemServicoCODCOLIGADA.AsInteger) + ' AND CODTMV = ' + QuotedStr(TipoMovimento) + ' AND PRINCIPAL = 1 ' , 'SERIE');

    varCODEVENTO := SQLExecuteRetornoString('SELECT CODEVENTO FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(cdsOrdemServicoCODCOLIGADA.AsInteger) + ' AND CODTMV = ' + QuotedStr(TipoMovimento), 'CODEVENTO');

    if varCODEVENTO = '' then
      varCODEVENTO := 'NULL'
    else
      varCODEVENTO := QuotedStr(varCODEVENTO);

    varCODTDO := SQLExecuteRetornoString('SELECT CODTDO FROM TTMVEXT WHERE CODCOLIGADA = ' + IntToStr(cdsOrdemServicoCODCOLIGADA.AsInteger) + ' AND CODTMV = ' + QuotedStr(TipoMovimento), 'CODTDO');

    if varCODTDO = '' then
      varCODTDO := 'NULL'
    else
      varCODTDO := QuotedStr(varCODTDO);

    varSolicitante := SQLExecuteRetornoString('SELECT DISTINCT CODVEN FROM CRMMAODEOBRA WHERE IDCRMMAODEOBRA = ' + IntToStr(cdsOrdemServicoIDCRMMAODEOBRA.AsInteger) , 'CODVEN');

    varNumeroMov := IntToStr(GeraCodigoRM(Serie + '00000' + cdsOrdemServicoCODFILIAL.AsString, 'T'));
    case length(varNumeroMov) of
      1: varNumeroMov := '00000' + varNumeroMov;
      2: varNumeroMov := '0000' + varNumeroMov;
      3: varNumeroMov := '000' + varNumeroMov;
      4: varNumeroMov := '00' + varNumeroMov;
      5: varNumeroMov := '0' + varNumeroMov;
      6: varNumeroMov := varNumeroMov;
    end;

    PExec(' INSERT INTO TMOV(CODCOLIGADA, ' +
          '                  IDMOV, ' +
          '                  CODFILIAL, ' +
          '                  CODLOC, ' +
          '                  NUMEROMOV, ' +
          '                  SERIE, ' +
          '                  CODTMV, ' +
          '                  STATUS, ' +
          '                  DATAEMISSAO, ' +
          '                  DATASAIDA, ' +
          '                  DATAMOVIMENTO, ' +
          '                  CODCCUSTO, ' +
          '                  CODUSUARIO, ' +
          '                  CODEVENTO, ' +
          '                  HORULTIMAALTERACAO, ' +
          '                  USUARIOCRIACAO, ' +
          '                  DATACRIACAO, ' +
          '                  DATAENTREGA, '+
          '                  CODTDO, ' +
          '                  INTEGRAAPLICACAO, ' +
          '                  CODTB1FLX, '+
          '                  CODVEN2, '+
          '                  RECCREATEDBY, ' +
          '                  RECCREATEDON, ' +
          '                  RECMODIFIEDBY, ' +
          '                  RECMODIFIEDON) ' +
          '           VALUES(' +
          {CODCOLIGADA}        IntToStr(cdsOrdemServicoCODCOLIGADA.AsInteger) + ', ' +
          {IDMOV}              IntToStr(IdMov) + ', ' +
          {CODFILIAL}          IntToStr(cdsOrdemServicoCODFILIAL.AsInteger) + ', ' +
          {CODLOC}             TrocaPor(QuotedStrNaoVazio(SQLExecuteRetornoString('SELECT CODLOC FROM TLOC WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND INATIVO = 0 AND CODFILIAL = ' + QuotedStr(cdsOrdemServicoCODFILIAL.AsString) , 'CODLOC')), 'NULL') + ', ' +
          {NUMEROMOV}          QuotedStr(varNumeroMov) + ', ' +
          {SERIE}              QuotedStr(Serie) + ', ' +
          {CODTMV}             QuotedStr(TipoMovimento) + ', ' +
          {STATUS}             QuotedStr(Status) + ', ' +
          {DATAEMISSAO}        'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
          {DATASAIDA}          'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
          {DATAMOVIMENTO}      'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',cdsOrdemServicoDATAEMISSAO.AsDateTime)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
          {CODCCUSTO}          QuotedStr(cdsOrdemServicoCODCCUSTO.AsString) + ', ' +
          {CODUSUARIO}         QuotedStr(fGetNomeUsuario) + ', ' +
          {CODEVENTO}          varCODEVENTO + ', ' +
          {HORULTIMAALTERACAO} 'To_Date(' + QuotedStr(FormatDateTime('HH:MM:SS',Now)) + ',''HH24:MI:SS''), ' +
          {USUARIOCRIACAO}     QuotedStr(fGetNomeUsuario) + ', ' +
          {DATACRIACAO}        'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
          {DATAENTREGA}        'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS', cdsOrdemServicoDATAENTREGA.AsDateTime)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
          {CODTDO}             varCODTDO + ', ' +
          {INTEGRAAPLICACAO}   QuotedStr('T') + ', ' +
          {CODTB1FLX}          QuotedStr(cdsOrdemServicoCODTB1FLX.AsString) + ', ' +
          {CODVEN2}            QuotedStr(varSolicitante) + ', ' +
          {RECCREATEDBY}       QuotedStr(fGetNomeUsuario) + ', ' +
          {RECCREATEDON}       'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
          {RECMODIFIEDBY}      QuotedStr(fGetNomeUsuario) + ', ' +
          {RECMODIFIEDON}      'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS'') ' +
          ')');

    NSeq := 1;

    sqlAux2.Close;
    sqlAux2.CommandText := ' SELECT * FROM CRMORDEMSERVICOPRODUTO ' +
                           '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                           '    AND IDCRMORDEMSERVICO = ' + IntToStr(OrdemServico) +
                           '    AND IDMOV IS NULL ';
    sqlAux2.Open;
    sqlAux2.First;
    while not sqlAux2.Eof do
    begin
      PExec(' INSERT INTO TITMMOV(CODCOLIGADA, ' +
            '                     IDMOV, ' +
            '                     NSEQITMMOV, ' +
            '                     NUMEROSEQUENCIAL, ' +
            '                     IDPRD, ' +
            '                     CODLOC, ' +
            '                     QUANTIDADE, ' +
            '                     DATAEMISSAO, ' +
            '                     CODTB1FAT, ' +
            '                     CODTB2FAT, ' +
            '                     CODTB3FAT, ' +
            '                     CODTB4FAT, ' +
            '                     CODTB5FAT, ' +
            '                     CODUND, ' +
            '                     QUANTIDADEARECEBER, ' +
            '                     CODCCUSTO, ' +
            '                     QUANTIDADEORIGINAL, ' +
            '                     CODFILIAL, ' +
            '                     QUANTIDADESEPARADA, ' +
            '                     QUANTIDADETOTAL, ' +
            '                     RECCREATEDBY, ' +
            '                     RECCREATEDON, ' +
            '                     RECMODIFIEDBY, ' +
            '                     RECMODIFIEDON) ' +
            '              VALUES( ' +
            {CODCOLIGADA}        IntToStr(cdsOrdemServicoCODCOLIGADA.AsInteger) + ', ' +
            {IDMOV}              IntToStr(IdMov) + ', ' +
            {NSEQITMMOV}         IntToStr(NSeq) + ', ' +
            {NUMEROSEQUENCIAL}   IntToStr(NSeq) + ', ' +
            {IDPRD}              IntToStr(sqlAux2.FieldByName('IDPRD').AsInteger) + ', ' +
            {CODLOC}             QuotedStr(sqlAux2.FieldByName('CODLOC').AsString) + ', ' +
            {QUANTIDADE}         FormataFloatSQL(sqlAux2.FieldByName('QUANTIDADE').AsFloat) + ', ' +
            {DATAEMISSAO}        'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
            {CODTB1FAT}          TrocaPor(QuotedStrNaoVazio(SQLExecuteRetornoString('SELECT CODTB1FAT FROM TPRD WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDPRD = ' + sqlAux2.FieldByName('IDPRD').AsString , 'CODTB1FAT')), 'NULL') + ', ' +
            {CODTB2FAT}          TrocaPor(QuotedStrNaoVazio(SQLExecuteRetornoString('SELECT CODTB2FAT FROM TPRD WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDPRD = ' + sqlAux2.FieldByName('IDPRD').AsString , 'CODTB2FAT')), 'NULL') + ', ' +
            {CODTB3FAT}          TrocaPor(QuotedStrNaoVazio(SQLExecuteRetornoString('SELECT CODTB3FAT FROM TPRD WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDPRD = ' + sqlAux2.FieldByName('IDPRD').AsString , 'CODTB3FAT')), 'NULL') + ', ' +
            {CODTB4FAT}          TrocaPor(QuotedStrNaoVazio(SQLExecuteRetornoString('SELECT CODTB4FAT FROM TPRD WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDPRD = ' + sqlAux2.FieldByName('IDPRD').AsString , 'CODTB4FAT')), 'NULL') + ', ' +
            {CODTB5FAT}          TrocaPor(QuotedStrNaoVazio(SQLExecuteRetornoString('SELECT CODTB5FAT FROM TPRD WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDPRD = ' + sqlAux2.FieldByName('IDPRD').AsString , 'CODTB5FAT')), 'NULL') + ', ' +
            {CODUND}             QuotedStr(sqlAux2.FieldByName('CODUND').AsString) + ', ' +
            {QUANTIDADEARECEBER} FormataFloatSQL(sqlAux2.FieldByName('QUANTIDADE').AsFloat) + ', ' +
            {CODCCUSTO}          QuotedStr(cdsOrdemServicoCODCCUSTO.AsString) + ', ' +
            {QUANTIDADEORIGINAL} FormataFloatSQL(sqlAux2.FieldByName('QUANTIDADE').AsFloat) + ', ' +
            {CODFILIAL}          IntToStr(cdsOrdemServicoCODFILIAL.AsInteger) + ', ' +
            {QUANTIDADESEPARADA} FormataFloatSQL(sqlAux2.FieldByName('QUANTIDADE').AsFloat) + ', ' +
            {QUANTIDADETOTAL}    FormataFloatSQL(sqlAux2.FieldByName('QUANTIDADE').AsFloat) + ', ' +
            {RECCREATEDBY}       QuotedStr(fGetNomeUsuario) + ', ' +
            {RECCREATEDON}       'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
            {RECMODIFIEDBY}      QuotedStr(fGetNomeUsuario) + ', ' +
            {RECMODIFIEDON}      'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS'') ' +
            ')');

      PExec(' UPDATE CRMORDEMSERVICOPRODUTO SET IDMOV = ' + IntToStr(IdMov) + ' WHERE CODCOLIGADA = ' + IntToStr(sqlAux2.FieldByName('CODCOLIGADA').AsInteger) +
                      '    AND IDCRMORDEMSERVICOPRODUTO = ' + IntToStr(sqlAux2.FieldByName('IDCRMORDEMSERVICOPRODUTO').AsInteger));

      Inc(NSeq);
      sqlAux2.Next;
    end;
  end;
  PExec(' UPDATE CRMORDEMSERVICO SET STATUS = ''S'' '+
        ' WHERE CODCOLIGADA = ' + IntToStr(cdsOrdemServicoCODCOLIGADA.AsInteger) +
        ' AND IDCRMORDEMSERVICO = ' + IntToStr(cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger));
end;

function TdmOrdemServico.GeraOS(CodColigada, IdObjeto: Integer): Integer;
var
  qry:TSQLQuery;
  numOS, idMaoObra,codFilial, idClasse:integer;
  numeroS,codCCusto, usuario, classeOS:string;
  data:TDateTime;
begin
  result := 0;
  CriaQuery(qry);

  try
    try
      numOS := GeraCodigo('IDCRMORDEMSERVICO',CodColigada);
      numeroS := FormatFloat('000000000', numOS);
      data := Now;
      usuario := fGetNomeUsuario;
      idMaoObra := RetornaIDCRMMAODEOBRA(UpperCase(fGetNomeUsuario));

      qry.SQL.Add(' SELECT NVL(CRMPARAMETROS.IDCRMCLASSEOS,0) IDCRMCLASSEOS, NVL(CRMCLASSEOS.TIPOCLASSE,''P'') TIPOCLASSE ');
      qry.SQL.Add(' FROM CRMPARAMETROS ');
      qry.SQL.Add(' LEFT OUTER JOIN CRMCLASSEOS ON CRMCLASSEOS.CODCOLIGADA = CRMPARAMETROS.CODCOLIGADA AND CRMCLASSEOS.IDCRMCLASSEOS = CRMPARAMETROS.IDCRMCLASSEOS ');
      qry.SQL.Add(' WHERE CRMPARAMETROS.CODCOLIGADA = ' + IntToStr(fGetColigada));
      qry.Open;

      if qry.FieldByName('IDCRMCLASSEOS').AsInteger = 0 then
      begin
        idClasse := 0;
        classeOS := 'P'
      end
      else
      begin
        idClasse := qry.FieldByName('IDCRMCLASSEOS').AsInteger;
        classeOS := qry.FieldByName('TIPOCLASSE').AsString;
      end;

      qry.SQL.Clear;
      qry.SQL.Add(' SELECT CODFILIAL, ');
      qry.SQL.Add('        CODCCUSTO  ');
      qry.SQL.Add(' FROM CRMOBJETO    ');
      qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
      qry.SQL.Add('   AND IDCRMOBJETO = ' + IntToStr(IdObjeto));
      qry.Open;
      codFilial := qry.FieldByName('CODFILIAL').AsInteger;
      codCCusto := qry.FieldByName('CODCCUSTO').AsString;

      qry.Close;
      qry.SQL.Clear;
      qry.SQL.Add(' INSERT INTO CRMORDEMSERVICO(CODCOLIGADA,       ');
      qry.SQL.Add('                             IDCRMORDEMSERVICO, ');
      qry.SQL.Add('                             NUMEROS,           ');
      qry.SQL.Add('                             TIPO,              ');
      if idClasse > 0 then
        qry.SQL.Add('                             IDCRMCLASSEOS,     ');
      qry.SQL.Add('                             CLASSE,            ');
      qry.SQL.Add('                             DATAEMISSAO,       ');
      qry.SQL.Add('                             DATAABERTURA,      ');
      qry.SQL.Add('                             DATAPROGRAMACAO,   ');
      if idMaoObra <> 0 then
        qry.SQL.Add('                             IDCRMMAODEOBRA,    ');
      qry.SQL.Add('                             IDCRMOBJETO,       ');
      qry.SQL.Add('                             CODFILIAL,         ');
      qry.SQL.Add('                             CODCCUSTO,         ');
      qry.SQL.Add('                             DATACRIACAO,       ');
      qry.SQL.Add('                             USUARIOCRIACAO,    ');
      qry.SQL.Add('                             DATAALTERACAO,     ');
      qry.SQL.Add('                             USUARIOALTERACAO,  ');
      qry.SQL.Add('                             STATUS)            ');
      qry.SQL.Add(' VALUES ( ' + intToStr(CodColigada) + ',        ');
      qry.SQL.Add('          ' + intToStr(numOS) + ',              ');
      qry.SQL.Add('          ' + quotedStr(numeroS) + ',           ');
      qry.SQL.Add('          ''I'', ');
      if idClasse > 0 then
        qry.SQL.Add('          ' + intToStr(idClasse) + ',           ');
      qry.SQL.Add('          ' + QuotedStr(classeOS)+ ',           ');
      //qry.SQL.Add('          ' + QuotedStr(FormatDateTime('YYYY-MM-DD', data))  + ',  ');
      qry.SQL.Add(           'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY',data)) + ',''DD/MM/YYYY''), ');
      //qry.SQL.Add('          ' + QuotedStr(FormatDateTime('YYYY-MM-DD', data))  + ',  ');
      qry.SQL.Add(           'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY',data)) + ',''DD/MM/YYYY''), ');
      //qry.SQL.Add('          ' + QuotedStr(FormatDateTime('YYYY-MM-DD', data))  + ',  ');
      qry.SQL.Add(           'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY',data)) + ',''DD/MM/YYYY''), ');
      if idMaoObra <> 0 then
        qry.SQL.Add('          ' + IntToStr(idMaoObra)  + ',  ');
      qry.SQL.Add('          ' + IntToStr(idObjeto)   + ',  ');
      qry.SQL.Add('          ' + IntToStr(codFilial)  + ',  ');
      qry.SQL.Add('          ' + QuotedStr(codCCusto) + ',  ');
      //qry.SQL.Add('          ' + QuotedStr(FormatDateTime('YYYY-MM-DD', data))  + ',  ');
      qry.SQL.Add(           'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY',data)) + ',''DD/MM/YYYY''), ');
      qry.SQL.Add('          ' + QuotedStr(usuario)   + ',  ');
      //qry.SQL.Add('          ' + QuotedStr(FormatDateTime('YYYY-MM-DD', data))  + ',  ');
      qry.SQL.Add(           'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY',data)) + ',''DD/MM/YYYY''), ');
      qry.SQL.Add('          ' + QuotedStr(usuario)   + ',  ');
      qry.SQL.Add('          ''P'')                         ');
      pExec(qry.SQL.Text);

      result := numOS;

    except
      result := 0;
    end;

  finally
    qry.Close;
    qry.Free;
  end;
end;


procedure TdmOrdemServico.insereIndicadorOrdemServico(CodColigada,IdOrdemServico,IdObjeto,IdPlanoManutencao:integer);
var
  qry,qry_aux:TSQLQuery;
  codUND:string;
  codObjIndicador,limite,tolerancia,ultimaOS:integer;
  posicaoAtual,posicaoLimite,posicaoTolerancia:real;
begin
  CriaQuery(qry);
  CriaQuery(qry_aux);
  try

    if IdPlanoManutencao <> 0 then
    begin
      qry.SQL.Add(' SELECT CODUND, LIMITEPLANO, TOLERANCIA ');
      qry.SQL.Add(' FROM CRMPLANOMANUTENCAO                ');
      qry.SQL.Add(' WHERE IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlanoManutencao));
      qry.SQL.Add('   AND CODCOLIGADA = ' + IntToStr(CodColigada));
      qry.Open;
      codUND := qry.FieldByName('CODUND').AsString;
      limite := qry.FieldByName('LIMITEPLANO').AsInteger;
      tolerancia := qry.FieldByName('TOLERANCIA').AsInteger;
    end
    else
    begin
      codUND := '';
      limite := 0;
      tolerancia := 0;
    end;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add(' SELECT A.IDCRMOBJETOINDICADORUSO, ');
    qry.SQL.Add('        A.POSICAOATUALINDICADORUSO ');
    qry.SQL.Add(' FROM CRMOBJETOINDICADORUSO A ');
    qry.SQL.Add(' INNER JOIN CRMINDICADORUSO B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMINDICADORUSO = A.IDCRMINDICADORUSO ');
    qry.SQL.Add(' WHERE A.CODCOLIGADA = ' + IntToStr(CodColigada));
    qry.SQL.Add('   AND A.IDCRMOBJETO = ' + IntToStr(IdObjeto));
    qry.SQL.Add('   AND NVL(A.ATIVO,''N'') = ''S'' ');
    if codUND <> '' then
      qry.SQL.Add('   AND B.CODUND = ' + QuotedStr(codUND));
    qry.Open;
    while not qry.Eof  do
    begin
      codObjIndicador := qry.FieldByName('IDCRMOBJETOINDICADORUSO').AsInteger;
      posicaoAtual := qry.FieldByName('POSICAOATUALINDICADORUSO').AsFloat;

      if IdPlanoManutencao <> 0 then
      begin
        qry_aux.Close;
        qry_aux.SQL.Clear;
        qry_aux.SQL.Add(' SELECT NVL(MAX(A.IDCRMORDEMSERVICO),0) IDCRMORDEMSERVICO ');
        qry_aux.SQL.Add(' FROM CRMORDEMSERVICOINDICADOR A ');
        qry_aux.SQL.Add(' INNER JOIN CRMORDEMSERVICO B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMORDEMSERVICO = A.IDCRMORDEMSERVICO ');
        qry_aux.SQL.Add(' WHERE A.CODCOLIGADA = ' + IntToStr(CodColigada));
        qry_aux.SQL.Add('   AND A.IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlanoManutencao));
        qry_aux.SQL.Add('   AND A.IDCRMOBJETOINDICADORUSO = ' + IntToStr(codObjIndicador));
        qry_aux.SQL.Add('   AND B.IDCRMOBJETO = ' + IntToStr(IdObjeto));
        qry_aux.SQL.Add('   AND B.Status = ''F'' ');
        qry_aux.Open;
        ultimaOS := qry_aux.FieldByName('IDCRMORDEMSERVICO').AsInteger;
        if ultimaOS = 0 then // não tem OS
        begin
          posicaoLimite := posicaoAtual;
          posicaoTolerancia := posicaoAtual;
        end
        else
        begin
          qry_aux.Close;
          qry_aux.SQL.Clear;
          qry_aux.SQL.Add(' SELECT POSICAOATUAL ');
          qry_aux.SQL.Add(' FROM CRMORDEMSERVICOINDICADOR ');
          qry_aux.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
          qry_aux.SQL.Add('   AND IDCRMORDEMSERVICO = ' + IntToStr(ultimaOS));
          qry_aux.SQL.Add('   AND IDCRMOBJETOINDICADORUSO = ' + IntToStr(codObjIndicador));
          qry_aux.SQL.Add('   AND IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlanoManutencao));
          qry_aux.Open;
          posicaoLimite := qry_aux.FieldByName('POSICAOATUAL').AsFloat + limite;
          posicaoTolerancia := posicaoLimite + tolerancia;
        end;
      end
      else
      begin
        posicaoLimite := 0;
        posicaoTolerancia := 0;
      end;

      qry_aux.Close;
      qry_aux.SQL.Clear;
      qry_aux.SQL.Add(' INSERT INTO CRMORDEMSERVICOINDICADOR (CODCOLIGADA,             ');
      qry_aux.SQL.Add('                                       IDCRMORDEMSERVICO,       ');
      qry_aux.SQL.Add('                                       IDCRMOBJETOINDICADORUSO, ');
      qry_aux.SQL.Add('                                       IDCRMPLANOMANUTENCAO,    ');
      qry_aux.SQL.Add('                                       POSICAOATUAL,            ');
      qry_aux.SQL.Add('                                       POSICAOLIMITE,           ');
      qry_aux.SQL.Add('                                       POSICAOTOLERANCIA,       ');
      qry_aux.SQL.Add('                                       DATACRIACAO,             ');
      qry_aux.SQL.Add('                                       USUARIOCRIACAO,          ');
      qry_aux.SQL.Add('                                       DATAALTERACAO,           ');
      qry_aux.SQL.Add('                                       USUARIOALTERACAO)        ');
      qry_aux.SQL.Add(' VALUES ( ' + IntToStr(CodColigada) + ',') ;
      qry_aux.SQL.Add('          ' + IntToStr(IdOrdemServico) + ',');
      qry_aux.SQL.Add('          ' + IntToStr(codObjIndicador) + ',');
      qry_aux.SQL.Add('          ' + IntToStr(IdPlanoManutencao) + ',');
      qry_aux.SQL.Add('          ' + FloatToStr(posicaoAtual) + ',');
      qry_aux.SQL.Add('          ' + FloatToStr(posicaoLimite) + ',');
      qry_aux.SQL.Add('          ' + FloatToStr(posicaoTolerancia) + ',');
      qry_aux.SQL.Add('              (Select sysdate from dual), ');
      qry_aux.SQL.Add('          ' + QuotedStr(fGetNomeUsuario)  + ',');
      qry_aux.SQL.Add('              (Select sysdate from dual), ');
      qry_aux.SQL.Add('          ' + QuotedStr(fGetNomeUsuario)  + ')');
      pExec(qry_aux.SQL.Text);
      if posicaoLimite = 0 then
      begin
        qry_aux.Close;
        qry_aux.SQL.Clear;
        qry_aux.SQL.Add(' UPDATE CRMORDEMSERVICOINDICADOR SET POSICAOLIMITE = NULL, POSICAOTOLERANCIA = NULL ');
        qry_aux.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
        qry_aux.SQL.Add('   AND IDCRMORDEMSERVICO = ' + IntToStr(IdOrdemServico));
        qry_aux.SQL.Add('   AND IDCRMOBJETOINDICADORUSO = ' + IntToStr(codObjIndicador));
        qry_aux.SQL.Add('   AND IDCRMPLANOMANUTENCAO = 0  ');
        pExec(qry_aux.SQL.Text);
      end;
      qry.Next;
    end; // end do while

  finally
    qry.Close;
    qry.Free;
    qry_aux.Close;
    qry_aux.Free;
  end;
end;

function TdmOrdemServico.InserirParcelas(Codtdo: String): String;
var
  flan : TFlan;
  sIdlan : String;
  i, total : integer;
  qAux : TSQLQuery;
  valorTotal : double;
begin
  sIdlan := '';
  cdsosParcelasFinan.Last;
  total := cdsOSParcelasFinanTOTAL.Value;
  cdsosParcelasFinan.First;
  i := 1;
  while not cdsosParcelasFinan.Eof do
  begin
    flan := TFLAN.Create;
    Flan.Idlan := GeraCodigoRM('IDLAN', 'F',fGetColigada);
    flan.Codtdo := Codtdo;
    flan.NumeroDocumento := cdsOrdemServicoPLACA.AsString + ':'+
                            cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsString +
                            '-'+ IntToStr(i)+'/'+ IntToStr(total);
    flan.Usuario := fGetNomeUsuario;
    flan.UsuarioCriacao := fGetNomeUsuario;
    flan.Pagrec := 2;
    flan.StatusLan := 0;
    flan.Codcolxcx := 3;
    flan.Nfoudup := 0;
    flan.Codccusto := cdsOrdemServicoCODCCUSTO.AsString;
    flan.Historico := cdsOrdemServicoCLASSE.AsString +' : '+ cdsOSProdutoDESCRICAOPRODUTO.AsString +
                      ' - FROTA: '+ cdsOrdemServicoNUMEROS.AsString +'- '+ IntToStr(i)+'/'+ IntToStr(total);
    flan.DataCriacao := date;
    flan.DataVencimento := cdsOSParcelasFinanVENCIMENTO.AsDateTime;
    flan.DataEmissao := cdsOSParcelasFinanVENCIMENTO.AsDateTime;
    flan.DataPrevBaixa := cdsOSParcelasFinanVENCIMENTO.AsDateTime;
    valorTotal := cdsOSProdutoVALOR.AsFloat * cdsOSProdutoQUANTIDADE.AsFloat;
    flan.ValorOriginal := cdsOSParcelasFinanVALOR.AsFloat;//  (valorTotal * cdsOSParcelasFinanPERCENTUAL.AsFloat) / 100;
    flan.valorServico := cdsOSParcelasFinanVALOR.AsFloat;//(valorTotal * cdsOSParcelasFinanPERCENTUAL.AsFloat) / 100;
    flan.ValorJuros := 0;
    flan.ValorDesconto := 0;
    flan.Codcolcfo := cdsCRMOsPrdCODCOLCFO.AsInteger;
    flan.Codcfo := cdsCRMOsPrdCODCFO.AsString;
    flan.Codcolcxa := cdsCRMOsPrdCODCOLCXA.AsInteger;
    flan.Codcxa := cdsCRMOsPrdCODCXA.AsString;
    flan.Codtdo := codtdo;
    flan.CodFilial := cdsOrdemServicoCODFILIAL.AsString;
    flan.SerieDocumento := '@@@';
    flan.Codtb1flx := cdsCRMOsPrdCODTB1FLX.AsString;
    flan.Codtborcamento := cdsCRMOsPrdCODTBORCAMENTO.AsString;
    flan.Codcoltborcamento := cdsCRMOsPrdCODCOLTBORCAMENTO.AsInteger;
    flan.Tipocontabillan := 2;
    flan.CodMoeValorOriginal := 'R$';
    flan.InssEmOutraEmpresa := 0;
    flan.Reutilizacao := 0;
    flan.CodAplicacao := 'F';
    flan.BaixaAutorizada := 0;
    flan.LibAutorizada := 0;
    flan.NumBloqueios := 1;
    i := i + 1;
    if flan.Insert then
    begin
      if sIdlan = '' then
        sIdlan := IntToStr(flan.Idlan)
      else
        sIdlan := sIdlan +', '+ IntToStr(flan.Idlan);
    end;

    //Gera Rateio Centro de Custo.
    flan.IdRatCcu := GeraCodigoRM('IDRATCCU', 'F',fGetColigada);
    flan.InsertRateioCentroCusto;

    cdsOSFinanceiro.Close;
    cdsOSFinanceiro.Open;

    cdsOSFinanceiro.Append;
    cdsOSFinanceiroCODCOLIGADA.AsInteger := fGetColigada;
    cdsOSFinanceiroIDCRMORDEMSERVICOPRODUTO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsInteger;
    cdsOSFinanceiroIDCRMORDEMSERVICO.AsInteger := cdsOSProdutoIDCRMORDEMSERVICO.AsInteger;
    cdsOSFinanceiroIDLAN.AsInteger := flan.Idlan;
    cdsOSFinanceiroDATAINTEGRACAO.AsDateTime := date;
    cdsOSFinanceiroUSUARIOINTEGRACAO.AsString := fGetNomeUsuario;
    cdsOSFinanceiro.Post;
    cdsOSFinanceiro.ApplyUpdates(0);

    flan.Free;

    cdsOSParcelasFinan.Next;
  end;

  result := sIdlan;

end;

function TdmOrdemServico.SaldoItem(Produto: Integer; Filial: Integer; Local: String): Real;
var sqlAux : TSQLQuery;
begin
  sqlAux := TSQLQuery.Create(Self);
  sqlAux.SQLConnection := dmPrincipal.Conn;

  with dmPrincipal do
  begin
    sqlAux.Close;
    sqlAux.CommandText := ' SELECT SALDOFISICO2 FROM TPRDLOC WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                           ' AND CODFILIAL = ' + IntToStr(Filial) + ' AND IDPRD = ' + IntToStr(Produto) +
                           ' AND CODLOC = ' + QuotedStr(Local);
    sqlAux.Open;

    Result := sqlAux.FieldByName('SALDOFISICO2').AsFloat;
  end;

  sqlAux.Destroy;
end;

procedure TdmOrdemServico.sqlRelOSCalcFields(DataSet: TDataSet);
begin
  sqlRelOSINDICADORATUALOBJETO.AsString := SQLExecuteRetornoString(' SELECT A.POSICAOATUAL, ' +
                                                                   '        C.CODUND ' +
                                                                   '  FROM CRMORDEMSERVICOINDICADOR A, ' +
                                                                   '       CRMOBJETOINDICADORUSO B, ' +
                                                                   '       CRMINDICADORUSO C ' +
                                                                   ' WHERE A.CODCOLIGADA = ' + IntToStr(fGetColigada) +
                                                                   '   AND A.IDCRMORDEMSERVICO = ' + IntToStr(sqlRelOSIDCRMORDEMSERVICO.AsInteger) +
                                                                   '   AND ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) ' +
                                                                   '   AND A.IDCRMOBJETOINDICADORUSO = B.IDCRMOBJETOINDICADORUSO ' +
                                                                   '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                                                                   '   AND ((B.IDCRMINDICADORUSO = C.IDCRMINDICADORUSO) OR (C.CODCOLIGADA = 0)) ', 'POSICAOATUAL') +
                                                                   ' / ' +
                                                                   SQLExecuteRetornoString(' SELECT A.POSICAOATUAL, ' +
                                                                   '        C.CODUND ' +
                                                                   '  FROM CRMORDEMSERVICOINDICADOR A, ' +
                                                                   '       CRMOBJETOINDICADORUSO B, ' +
                                                                   '       CRMINDICADORUSO C ' +
                                                                   ' WHERE A.CODCOLIGADA = ' + IntToStr(fGetColigada) +
                                                                   '   AND A.IDCRMORDEMSERVICO = ' + IntToStr(sqlRelOSIDCRMORDEMSERVICO.AsInteger) +
                                                                   '   AND ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) ' +
                                                                   '   AND A.IDCRMOBJETOINDICADORUSO = B.IDCRMOBJETOINDICADORUSO ' +
                                                                   '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                                                                   '   AND ((B.IDCRMINDICADORUSO = C.IDCRMINDICADORUSO) OR (C.CODCOLIGADA = 0)) ', 'CODUND');
end;

function TdmOrdemServico.VerificaFolhaBaixada: boolean;
var
  qConsulta : TSQLQuery;
  chapa, codigo : String;
begin
  qConsulta := TSQLQuery.Create(nil);
  qConsulta.SQLConnection := dmPrincipal.Conn;
  if not cdsApontamento.IsEmpty then
  begin
    qConsulta.SQL.Clear;
    qConsulta.SQL.Add(' SELECT CHAPA, CODIGO '+
                      ' FROM CRMOSFOLHA      '+
                      ' WHERE CODCOLIGADA ='+ cdsOSProdutoCODCOLIGADA.AsString +
                      ' AND IDCRMORDEMSERVICOPRODUTO ='+ cdsOSProdutoIDCRMORDEMSERVICOPRODUTO.AsString +
                      ' AND IDCRMORDEMSERVICO ='+ cdsOSProdutoIDCRMORDEMSERVICO.AsString );
    qConsulta.Open;
    if not qConsulta.IsEmpty then
    begin
      chapa := qConsulta.FieldByName('CHAPA').AsString;
      codigo := qConsulta.FieldByName('CODIGO').AsString;
      qConsulta.Close;
      qConsulta.SQL.Clear;
      qConsulta.SQL.Add(' SELECT NROPARCPAGAS '+
                        ' FROM PFEMPRT        '+
                        ' WHERE CODCOLIGADA ='+ cdsOSProdutoCODCOLIGADA.AsString +
                        ' AND CHAPA ='+ QuotedStr(chapa) +
                        ' AND CODIGO ='+ QuotedStr(codigo) );
      qConsulta.Open;
      if qConsulta.FieldByName('NROPARCPAGAS').AsInteger > 0 then
        result := true
      else
        result := false;
    end;
  end;
  qConsulta.Free;
end;

function TdmOrdemServico.VerificaLancamentosBaixados(codcoligada,
  idcrmOrdemServicoProduto, idcrmOrdemServico: integer): boolean;
var
  qConsulta, qLan : TSQLQuery;
  baixado : Boolean;
begin
  with dmOrdemServico do
  begin
    if cdsOSProdutoSTATUSFINANCEIRO.AsString = 'S' then
    begin
      baixado := false;
      qConsulta := TSQLQuery.Create(nil);
      qConsulta.SQLConnection := dmPrincipal.Conn;
      qConsulta.SQL.Add(' SELECT IDLAN '+
                        ' FROM CRMOSFINANCEIRO '+
                        ' WHERE CODCOLIGADA ='+ IntToStr(codcoligada) +
                        ' AND IDCRMORDEMSERVICOPRODUTO ='+ IntToStr(idcrmOrdemServicoProduto) +
                        ' AND IDCRMORDEMSERVICO ='+ IntToStr(idcrmOrdemServico) );
      qConsulta.Open;
      if not qConsulta.IsEmpty then
      begin
        qLan := TSQLQuery.Create(nil);
        qLan.SQLConnection := dmPrincipal.Conn;

        qConsulta.First;
        while not qConsulta.Eof do
        begin
          qLan.Close;
          qLan.SQL.Clear;
          qLan.SQL.Add(' SELECT STATUSLAN '+
                       ' FROM FLAN        '+
                       ' WHERE CODCOLIGADA ='+ IntToStr(codcoligada) +
                       ' AND IDLAN ='+ qConsulta.FieldByName('IDLAN').AsString );
          qLan.Open;
          if not qLan.IsEmpty then
          begin
            if qLan.FieldByName('STATUSLAN').AsInteger = 1 then
              baixado := true;
          end;

          qConsulta.Next;
        end;
        qLan.Free;
      end;
      qConsulta.Free;
    end;
  end;
  result := baixado;
end;

procedure TdmOrdemServico.ProcessaOrdemServico(OrdemServico: Integer);
begin
  with dmPrincipal do
  begin
    sqlAux3.Close;
    sqlAux3.CommandText := ' SELECT A.*, B.TIPO TIPOITEM FROM CRMORDEMSERVICOPRODUTO A ' +
                           ' INNER JOIN TPRD B ON B.IDPRD = A.IDPRD AND B.CODCOLIGADA = A.CODCOLIGADA ' +
                           ' WHERE A.CODCOLIGADA = ' + IntToStr(dmOrdemServico.cdsOrdemServicoCODCOLIGADA.AsInteger) +
                           '   AND A.IDCRMORDEMSERVICO = ' + IntToStr(dmOrdemServico.cdsOrdemServicoIDCRMORDEMSERVICO.AsInteger) +
                           '   AND A.STATUS IN (''P'', ''I'') ';
//                           '   AND B.Tipo   = ''P'' ';
    sqlAux3.Open;

    while not sqlAux3.Eof do
    begin
      if sqlAux3.FieldByName('TIPOITEM').AsString = 'S' then
      begin
        pExec(' UPDATE CRMORDEMSERVICOPRODUTO SET STATUS = ''F'' ' +
              '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
              '    AND IDCRMORDEMSERVICOPRODUTO = ' + IntToStr(sqlAux3.FieldByName('IDCRMORDEMSERVICOPRODUTO').AsInteger));
      end
      {else if SaldoItem(sqlAux3.FieldByName('IDPRD').AsInteger, dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger, sqlAux3.FieldByName('CODLOC').AsString) >= sqlAux3.FieldByName('QUANTIDADE').AsFloat then
      begin
        BaixaEstoque(sqlAux3.FieldByName('IDPRD').AsInteger, dmOrdemServico.cdsOrdemServicoCODFILIAL.AsInteger, sqlAux3.FieldByName('CODLOC').AsString, sqlAux3.FieldByName('QUANTIDADE').AsFloat);

        pExec(' UPDATE CRMORDEMSERVICOPRODUTO SET STATUS = ''B'' ' +
              '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
              '    AND IDCRMORDEMSERVICOPRODUTO = ' + IntToStr(sqlAux3.FieldByName('IDCRMORDEMSERVICOPRODUTO').AsInteger));

        GeraMovimento(OrdemServico, SQLExecuteRetornoString('SELECT CODTMVBAIXAESTOQUEOFICINA FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fGetColigada), 'CODTMVBAIXAESTOQUEOFICINA'), 'B');
      end
      }else
      begin
        pExec(' UPDATE CRMORDEMSERVICOPRODUTO SET STATUS = ''S'' ' +
              '  WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
              '    AND IDCRMORDEMSERVICOPRODUTO = ' + IntToStr(sqlAux3.FieldByName('IDCRMORDEMSERVICOPRODUTO').AsInteger));

        GeraMovimento(OrdemServico, SQLExecuteRetornoString('SELECT CODTMVSOLICITACAOCOMPRAOFICINA FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fGetColigada), 'CODTMVSOLICITACAOCOMPRAOFICINA'), 'S');
      end;

      sqlAux3.Next;
    end;
  end;
end;

end.

