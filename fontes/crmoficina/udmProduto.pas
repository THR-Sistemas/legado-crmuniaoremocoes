unit udmProduto;

interface

uses
  SysUtils, Classes, FMTBcd, DB, SqlExpr, DBClient, Provider, SimpleDS, Dialogs,
  Data.DBXMSSQL, Data.DBXOracle;

type
  TdmProduto = class(TDataModule)
    sqlPrd: TSQLDataSet;
    dspPrd: TDataSetProvider;
    cdsPrd: TClientDataSet;
    dtsPrd: TDataSource;
    sqlPrdDef: TSQLDataSet;
    dspPrdDef: TDataSetProvider;
    cdsPrdDef: TClientDataSet;
    dtsPrdDef: TDataSource;
    sqlFil: TSimpleDataSet;
    sqlFilCODCOLIGADA: TSmallintField;
    sqlFilIDPRD: TIntegerField;
    sqlFilCODFILIAL: TSmallintField;
    sqlFilPRECO: TFMTBCDField;
    sqlFilESTOCAVEL: TSmallintField;
    sqlFilCONSIGNADO: TSmallintField;
    sqlFilPRIORIDADE: TSmallintField;
    sqlFilRECCREATEDBY: TStringField;
    sqlFilRECCREATEDON: TSQLTimeStampField;
    sqlFilRECMODIFIEDBY: TStringField;
    sqlFilRECMODIFIEDON: TSQLTimeStampField;
    dtsPrdLocInfo: TDataSource;
    sqlPrdLocInfo: TSQLDataSet;
    dspPrdLocInfo: TDataSetProvider;
    cdsPrdLocInfo: TClientDataSet;
    sqlPrdCODCOLPRD: TFMTBCDField;
    sqlPrdIDPRD: TFMTBCDField;
    sqlPrdTIPO: TWideStringField;
    sqlPrdULTIMONIVEL: TFMTBCDField;
    sqlPrdINATIVO: TFMTBCDField;
    sqlPrdPESAVEL: TFMTBCDField;
    sqlPrdCODIGOPRD: TWideStringField;
    sqlPrdCODIGOAUXILIAR: TWideStringField;
    sqlPrdNOMEFANTASIA: TWideStringField;
    sqlPrdDTCADASTRAMENTO: TSQLTimeStampField;
    sqlPrdUSUARIOCRIACAO: TWideStringField;
    sqlPrdDATAULTALTERACAO: TSQLTimeStampField;
    sqlPrdCODUSUARIO: TWideStringField;
    sqlPrdDESCRICAO: TWideStringField;
    sqlPrdDESCRICAOAUX: TWideStringField;
    sqlPrdREFERENCIACCF: TWideStringField;
    sqlPrdNUMEROCCF: TWideStringField;
    sqlPrdCODIGOEX: TWideStringField;
    sqlPrdREFERENCIACP: TFMTBCDField;
    sqlPrdCODIGOREDUZIDO: TWideStringField;
    sqlPrdRECCREATEDBY: TWideStringField;
    sqlPrdRECCREATEDON: TSQLTimeStampField;
    sqlPrdRECMODIFIEDBY: TWideStringField;
    sqlPrdRECMODIFIEDON: TSQLTimeStampField;
    sqlPrdCODFAB: TWideStringField;
    sqlPrdNOMEFAB: TWideStringField;
    sqlPrdCODTB1FAT: TWideStringField;
    sqlPrdNOMETRIBUTACAO: TWideStringField;
    sqlPrdCODTB2FAT: TWideStringField;
    sqlPrdTIPOPRODUTO: TWideStringField;
    sqlPrdCODTB3FAT: TWideStringField;
    sqlPrdGRUPOPRODUTOS: TWideStringField;
    sqlPrdCODUNDCONTROLE: TWideStringField;
    sqlPrdUNDCONTROLE_NOME: TWideStringField;
    sqlPrdCODUNDCOMPRA: TWideStringField;
    sqlPrdUNDCOMPRA_NOME: TWideStringField;
    sqlPrdCODUNDVENDA: TWideStringField;
    sqlPrdUNDVENDA_NOME: TWideStringField;
    cdsPrdCODCOLPRD: TFMTBCDField;
    cdsPrdIDPRD: TFMTBCDField;
    cdsPrdTIPO: TWideStringField;
    cdsPrdULTIMONIVEL: TFMTBCDField;
    cdsPrdINATIVO: TFMTBCDField;
    cdsPrdPESAVEL: TFMTBCDField;
    cdsPrdCODIGOPRD: TWideStringField;
    cdsPrdCODIGOAUXILIAR: TWideStringField;
    cdsPrdNOMEFANTASIA: TWideStringField;
    cdsPrdDTCADASTRAMENTO: TSQLTimeStampField;
    cdsPrdUSUARIOCRIACAO: TWideStringField;
    cdsPrdDATAULTALTERACAO: TSQLTimeStampField;
    cdsPrdCODUSUARIO: TWideStringField;
    cdsPrdDESCRICAO: TWideStringField;
    cdsPrdDESCRICAOAUX: TWideStringField;
    cdsPrdREFERENCIACCF: TWideStringField;
    cdsPrdNUMEROCCF: TWideStringField;
    cdsPrdCODIGOEX: TWideStringField;
    cdsPrdREFERENCIACP: TFMTBCDField;
    cdsPrdCODIGOREDUZIDO: TWideStringField;
    cdsPrdRECCREATEDBY: TWideStringField;
    cdsPrdRECCREATEDON: TSQLTimeStampField;
    cdsPrdRECMODIFIEDBY: TWideStringField;
    cdsPrdRECMODIFIEDON: TSQLTimeStampField;
    cdsPrdCODFAB: TWideStringField;
    cdsPrdNOMEFAB: TWideStringField;
    cdsPrdCODTB1FAT: TWideStringField;
    cdsPrdNOMETRIBUTACAO: TWideStringField;
    cdsPrdCODTB2FAT: TWideStringField;
    cdsPrdTIPOPRODUTO: TWideStringField;
    cdsPrdCODTB3FAT: TWideStringField;
    cdsPrdGRUPOPRODUTOS: TWideStringField;
    cdsPrdCODUNDCONTROLE: TWideStringField;
    cdsPrdUNDCONTROLE_NOME: TWideStringField;
    cdsPrdCODUNDCOMPRA: TWideStringField;
    cdsPrdUNDCOMPRA_NOME: TWideStringField;
    cdsPrdCODUNDVENDA: TWideStringField;
    cdsPrdUNDVENDA_NOME: TWideStringField;
    sqlPrdDefCODCOLIGADA: TFMTBCDField;
    sqlPrdDefIDPRD: TFMTBCDField;
    sqlPrdDefCODFAB: TWideStringField;
    sqlPrdDefNUMNOFABRIC: TWideStringField;
    sqlPrdDefCODTB1FAT: TWideStringField;
    sqlPrdDefCODTB2FAT: TWideStringField;
    sqlPrdDefCODTB3FAT: TWideStringField;
    sqlPrdDefCODUNDCONTROLE: TWideStringField;
    sqlPrdDefCODUNDCOMPRA: TWideStringField;
    sqlPrdDefCODUNDVENDA: TWideStringField;
    sqlPrdDefRECCREATEDBY: TWideStringField;
    sqlPrdDefRECCREATEDON: TSQLTimeStampField;
    sqlPrdDefRECMODIFIEDBY: TWideStringField;
    sqlPrdDefRECMODIFIEDON: TSQLTimeStampField;
    sqlPrdDefNOMEFAB: TWideStringField;
    sqlPrdDefNOMETRIBUTACAO: TWideStringField;
    sqlPrdDefTIPOPRODUTO: TWideStringField;
    sqlPrdDefGRUPOPRODUTOS: TWideStringField;
    sqlPrdDefUNDCONTROLE_NOME: TWideStringField;
    sqlPrdDefUNDCOMPRA_NOME: TWideStringField;
    sqlPrdDefUNDVENDA_NOME: TWideStringField;
    cdsPrdDefCODCOLIGADA: TFMTBCDField;
    cdsPrdDefIDPRD: TFMTBCDField;
    cdsPrdDefCODFAB: TWideStringField;
    cdsPrdDefNUMNOFABRIC: TWideStringField;
    cdsPrdDefCODTB1FAT: TWideStringField;
    cdsPrdDefCODTB2FAT: TWideStringField;
    cdsPrdDefCODTB3FAT: TWideStringField;
    cdsPrdDefCODUNDCONTROLE: TWideStringField;
    cdsPrdDefCODUNDCOMPRA: TWideStringField;
    cdsPrdDefCODUNDVENDA: TWideStringField;
    cdsPrdDefRECCREATEDBY: TWideStringField;
    cdsPrdDefRECCREATEDON: TSQLTimeStampField;
    cdsPrdDefRECMODIFIEDBY: TWideStringField;
    cdsPrdDefRECMODIFIEDON: TSQLTimeStampField;
    cdsPrdDefNOMEFAB: TWideStringField;
    cdsPrdDefNOMETRIBUTACAO: TWideStringField;
    cdsPrdDefTIPOPRODUTO: TWideStringField;
    cdsPrdDefGRUPOPRODUTOS: TWideStringField;
    cdsPrdDefUNDCONTROLE_NOME: TWideStringField;
    cdsPrdDefUNDCOMPRA_NOME: TWideStringField;
    cdsPrdDefUNDVENDA_NOME: TWideStringField;
    sqlPrdLocInfoCODLOC: TWideStringField;
    sqlPrdLocInfoSALDFISMIN: TFMTBCDField;
    sqlPrdLocInfoSALDOFISMAX: TFMTBCDField;
    sqlPrdLocInfoPONTOREPOSICAO: TFMTBCDField;
    cdsPrdLocInfoCODLOC: TWideStringField;
    cdsPrdLocInfoSALDFISMIN: TFMTBCDField;
    cdsPrdLocInfoSALDOFISMAX: TFMTBCDField;
    cdsPrdLocInfoPONTOREPOSICAO: TFMTBCDField;
    cdsParcelasFinan: TClientDataSet;
    dtsParcelasFinan: TDataSource;
    sqlPrdCRM: TSQLDataSet;
    sqlPrdCRMCODCOLPRD: TFMTBCDField;
    sqlPrdCRMIDPRD: TFMTBCDField;
    sqlPrdCRMGERAFINANCEIRO: TFMTBCDField;
    sqlPrdCRMGERAFOLHA: TFMTBCDField;
    sqlPrdCRMPARCFINANCEIRO: TFMTBCDField;
    sqlPrdCRMPARCFOLHA: TFMTBCDField;
    dspPrdCRM: TDataSetProvider;
    cdsPrdCRM: TClientDataSet;
    cdsPrdCRMCODCOLPRD: TFMTBCDField;
    cdsPrdCRMIDPRD: TFMTBCDField;
    cdsPrdCRMGERAFINANCEIRO: TFMTBCDField;
    cdsPrdCRMGERAFOLHA: TFMTBCDField;
    cdsPrdCRMPARCFINANCEIRO: TFMTBCDField;
    cdsPrdCRMPARCFOLHA: TFMTBCDField;
    sqlPrdCRMVENCFINANCEIRO: TSQLTimeStampField;
    cdsPrdCRMVENCFINANCEIRO: TSQLTimeStampField;
    sqlParcelasFinan: TSQLDataSet;
    sqlParcelasFinanCODCOLPRD: TFMTBCDField;
    sqlParcelasFinanIDPRD: TFMTBCDField;
    sqlParcelasFinanIDPARC: TFMTBCDField;
    sqlParcelasFinanPERCENTUAL: TFMTBCDField;
    sqlParcelasFinanVENCIMENTO: TSQLTimeStampField;
    dspParcelasFinan: TDataSetProvider;
    cdsParcelasFinanCODCOLPRD: TFMTBCDField;
    cdsParcelasFinanIDPRD: TFMTBCDField;
    cdsParcelasFinanIDPARC: TFMTBCDField;
    cdsParcelasFinanPERCENTUAL: TFMTBCDField;
    cdsParcelasFinanVENCIMENTO: TSQLTimeStampField;
    dtsPrdCRM: TDataSource;
    sqlPrdCRMVENCFOLHA: TSQLTimeStampField;
    cdsPrdCRMVENCFOLHA: TSQLTimeStampField;
    sqlParcelasFolha: TSQLDataSet;
    sqlParcelasFolhaCODCOLPRD: TFMTBCDField;
    sqlParcelasFolhaIDPRD: TFMTBCDField;
    sqlParcelasFolhaIDPARC: TFMTBCDField;
    sqlParcelasFolhaPERCENTUAL: TFMTBCDField;
    sqlParcelasFolhaVENCIMENTO: TSQLTimeStampField;
    dspParcelasFolha: TDataSetProvider;
    cdsParcelasFolha: TClientDataSet;
    cdsParcelasFolhaCODCOLPRD: TFMTBCDField;
    cdsParcelasFolhaIDPRD: TFMTBCDField;
    cdsParcelasFolhaIDPARC: TFMTBCDField;
    cdsParcelasFolhaPERCENTUAL: TFMTBCDField;
    cdsParcelasFolhaVENCIMENTO: TSQLTimeStampField;
    dtsParcelasFolha: TDataSource;
    sqlPrdCRMCODINTERNO: TWideStringField;
    sqlPrdCRMCODINTERNODESC: TWideStringField;
    cdsPrdCRMCODINTERNO: TWideStringField;
    cdsPrdCRMCODINTERNODESC: TWideStringField;
    sqlPrdCRMDESCRICAOEVENTO: TWideStringField;
    cdsPrdCRMDESCRICAOEVENTO: TWideStringField;
    sqlPrdCRMCODTDO: TWideStringField;
    sqlPrdCRMCODTDODESC: TWideStringField;
    cdsPrdCRMCODTDO: TWideStringField;
    cdsPrdCRMCODTDODESC: TWideStringField;
    sqlPrdCRMCODIGO: TWideStringField;
    cdsPrdCRMCODIGO: TWideStringField;
    sqlPrdCRMPERCENTUALDESCONTO: TFMTBCDField;
    sqlPrdCRMNUMEROPARCELAS: TFMTBCDField;
    cdsPrdCRMPERCENTUALDESCONTO: TFMTBCDField;
    cdsPrdCRMNUMEROPARCELAS: TFMTBCDField;
    sqlPrdCRMOBRIGATORIOANEXO: TFMTBCDField;
    cdsPrdCRMOBRIGATORIOANEXO: TFMTBCDField;
    sqlDescontoFilial: TSQLDataSet;
    sqlDescontoFilialCODCOLIGADA: TFMTBCDField;
    sqlDescontoFilialIDPRD: TFMTBCDField;
    sqlDescontoFilialCODFILIAL: TFMTBCDField;
    sqlDescontoFilialDESCONTO: TFMTBCDField;
    sqlDescontoFilialNOMEFANTASIA: TWideStringField;
    dspDescontoFilial: TDataSetProvider;
    cdsDescontoFilial: TClientDataSet;
    cdsDescontoFilialCODCOLIGADA: TFMTBCDField;
    cdsDescontoFilialIDPRD: TFMTBCDField;
    cdsDescontoFilialCODFILIAL: TFMTBCDField;
    cdsDescontoFilialDESCONTO: TFMTBCDField;
    cdsDescontoFilialNOMEFANTASIA: TWideStringField;
    dtsDescontoFilial: TDataSource;
    procedure cdsPrdReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsPrdAfterInsert(DataSet: TDataSet);
    procedure dtsPrdStateChange(Sender: TObject);
    procedure dtsPrdDefStateChange(Sender: TObject);
    procedure cdsPrdDefReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure dspPrdGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure dspPrdDefGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsPrdDefAfterInsert(DataSet: TDataSet);
    procedure dspPrdLocInfoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsPrdLocInfoReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure dtsPrdCRMStateChange(Sender: TObject);
    procedure dspPrdCRMGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsPrdCRMReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsParcelasFinanReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsDescontoFilialAfterInsert(DataSet: TDataSet);
    procedure cdsDescontoFilialReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmProduto: TdmProduto;

implementation

uses udmPrincipal, untFuncoes, untCadProduto;

{$R *.dfm}

procedure TdmProduto.cdsDescontoFilialAfterInsert(DataSet: TDataSet);
begin
  cdsDescontoFilialCODCOLIGADA.AsInteger := cdsPrdCODCOLPRD.AsInteger;
  cdsDescontoFilialIDPRD.AsInteger := cdsPrdIDPRD.AsInteger;
end;

procedure TdmProduto.cdsDescontoFilialReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmProduto.cdsParcelasFinanReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmProduto.cdsPrdAfterInsert(DataSet: TDataSet);
begin
  cdsPrdCODCOLPRD.AsInteger := fGetColigada;
  cdsPrdULTIMONIVEL.AsInteger := 0;
  cdsPrdINATIVO.AsInteger := 0;
  cdsPrdPESAVEL.AsInteger := 0;
  cdsPrdTIPO.AsString := 'P';
  cdsPrdRECCREATEDBY.AsString := fGetNomeUsuario;
  cdsPrdRECCREATEDON.AsDateTime := Now;
  cdsPrdDTCADASTRAMENTO.AsDateTime := Now;
  cdsPrdUSUARIOCRIACAO.AsString := fGetNomeUsuario;
end;

procedure TdmProduto.cdsPrdCRMReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmProduto.cdsPrdDefAfterInsert(DataSet: TDataSet);
begin
  cdsPrdDefRECCREATEDBY.AsString := fGetNomeUsuario;
  cdsPrdDefRECCREATEDON.AsDateTime := Now;
end;

procedure TdmProduto.cdsPrdDefReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmProduto.cdsPrdLocInfoReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmProduto.cdsPrdReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmProduto.dspPrdCRMGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'CRMPRODUTO';
end;

procedure TdmProduto.dspPrdDefGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'TPRODUTODEF';
end;

procedure TdmProduto.dspPrdGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'TPRODUTO';
end;

procedure TdmProduto.dspPrdLocInfoGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'TPRDLOCINFO';
end;

procedure TdmProduto.dtsPrdCRMStateChange(Sender: TObject);
begin
  if (dtsPrdCRM.State = dsEdit)  then
  begin
    if (frmCadProduto <> nil) then
      frmCadProduto.PageControl1.ActivePageIndex := 1;
  end;
end;

procedure TdmProduto.dtsPrdDefStateChange(Sender: TObject);
begin
  if (dtsPrdDef.State = dsEdit)  then
  begin
    if (frmCadProduto <> nil) then
      frmCadProduto.PageControl1.ActivePageIndex := 1;
  end
  else
    if (dtsPrdDef.State = dsBrowse)  then
      if (frmCadProduto <> nil) then
       frmCadProduto.PageControl1.ActivePageIndex := 0;
end;

procedure TdmProduto.dtsPrdStateChange(Sender: TObject);
begin
  if (dtsPrd.State = dsEdit)  then
  begin
    if (frmCadProduto <> nil) then
      frmCadProduto.PageControl1.ActivePageIndex := 1;
  end
  else
    if (dtsPrd.State = dsBrowse)  then
      if (frmCadProduto <> nil) then
       frmCadProduto.PageControl1.ActivePageIndex := 0;
end;

end.
