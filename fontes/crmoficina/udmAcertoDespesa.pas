unit udmAcertoDespesa;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider, FMX.Dialogs, Vcl.Graphics;

type
  TdmAcertoDespesa = class(TDataModule)
    dspAcertoDespesa: TDataSetProvider;
    cdsAcertoDespesa: TClientDataSet;
    sqlAcertoDespesa: TSQLDataSet;
    dtsAcertoDespesa: TDataSource;
    sqlAcertoDespesaCODCOLIGADA: TFMTBCDField;
    sqlAcertoDespesaIDCRMACERTODESPESA: TFMTBCDField;
    sqlAcertoDespesaCODFILIAL: TWideStringField;
    sqlAcertoDespesaDATASOLICITACAO: TSQLTimeStampField;
    sqlAcertoDespesaIDCRMMOTIVO: TFMTBCDField;
    sqlAcertoDespesaSALDOCONTACAIXA: TFMTBCDField;
    cdsAcertoDespesaCODCOLIGADA: TFMTBCDField;
    cdsAcertoDespesaIDCRMACERTODESPESA: TFMTBCDField;
    cdsAcertoDespesaCODFILIAL: TWideStringField;
    cdsAcertoDespesaDATASOLICITACAO: TSQLTimeStampField;
    cdsAcertoDespesaIDCRMMOTIVO: TFMTBCDField;
    cdsAcertoDespesaSALDOCONTACAIXA: TFMTBCDField;
    sqlAcertoDespesaIDCRMUSUARIOSOLICITANTE: TFMTBCDField;
    cdsAcertoDespesaIDCRMUSUARIOSOLICITANTE: TFMTBCDField;
    sqlAcertoDespesaNOMEUSUARIO: TWideStringField;
    sqlAcertoDespesaFILIAL: TWideStringField;
    sqlAcertoDespesaMOTIVO: TWideStringField;
    cdsAcertoDespesaNOMEUSUARIO: TWideStringField;
    cdsAcertoDespesaFILIAL: TWideStringField;
    cdsAcertoDespesaMOTIVO: TWideStringField;
    sqlSaldo: TSQLDataSet;
    sqlSaldoVALOR: TFMTBCDField;
    sqlAcertoDespesaItem: TSQLDataSet;
    sqlAcertoDespesaItemCODCOLIGADA: TFMTBCDField;
    sqlAcertoDespesaItemIDCRMACERTODESPESA: TFMTBCDField;
    sqlAcertoDespesaItemSEQ: TFMTBCDField;
    sqlAcertoDespesaItemTIPODOCUMENTO: TWideStringField;
    sqlAcertoDespesaItemIDCRMTIPODESPESA: TFMTBCDField;
    sqlAcertoDespesaItemDATADESPESA: TSQLTimeStampField;
    dspAcertoDespesaItem: TDataSetProvider;
    cdsAcertoDespesaItem: TClientDataSet;
    cdsAcertoDespesaItemCODCOLIGADA: TFMTBCDField;
    cdsAcertoDespesaItemIDCRMACERTODESPESA: TFMTBCDField;
    cdsAcertoDespesaItemSEQ: TFMTBCDField;
    cdsAcertoDespesaItemTIPODOCUMENTO: TWideStringField;
    cdsAcertoDespesaItemIDCRMTIPODESPESA: TFMTBCDField;
    cdsAcertoDespesaItemDATADESPESA: TSQLTimeStampField;
    dtsAcertoDespesaItem: TDataSource;
    sqlAcertoDespesaItemTIPODESPESA: TWideStringField;
    cdsAcertoDespesaItemTIPODESPESA: TWideStringField;
    cdsAcertoDespesaItemID: TAggregateField;
    sqlAcertoDespesaCODCOLFILIAL: TFMTBCDField;
    cdsAcertoDespesaCODCOLFILIAL: TFMTBCDField;
    sqlAcertoItemCC: TSQLDataSet;
    sqlAcertoItemCCCODCOLIGADA: TFMTBCDField;
    sqlAcertoItemCCIDCRMACERTODESPESA: TFMTBCDField;
    sqlAcertoItemCCSEQ: TFMTBCDField;
    sqlAcertoItemCCCODCCUSTO: TWideStringField;
    dspAcertoItemCC: TDataSetProvider;
    cdsAcertoItemCC: TClientDataSet;
    cdsAcertoItemCCCODCOLIGADA: TFMTBCDField;
    cdsAcertoItemCCIDCRMACERTODESPESA: TFMTBCDField;
    cdsAcertoItemCCSEQ: TFMTBCDField;
    cdsAcertoItemCCCODCCUSTO: TWideStringField;
    dtsAcertoItemCC: TDataSource;
    sqlAcertoItemCCCENTROCUSTO: TWideStringField;
    cdsAcertoItemCCCENTROCUSTO: TWideStringField;
    cdsTemp: TClientDataSet;
    cdsTempCODCCUSTO: TStringField;
    cdsTempDESCRICAO: TStringField;
    dtsTemp: TDataSource;
    sqlAcertoDespesaSTATUS: TWideStringField;
    cdsAcertoDespesaSTATUS: TWideStringField;
    sqlAcertoDespesaItemCODTB1FLX: TWideStringField;
    cdsAcertoDespesaItemCODTB1FLX: TWideStringField;
    sqlAcertoItemCCVALOR: TFMTBCDField;
    cdsAcertoItemCCVALOR: TFMTBCDField;
    cdsTempVALOR: TFloatField;
    sqlAcertoDespesaItemVALORTOTAL: TFMTBCDField;
    cdsAcertoDespesaItemVALORTOTAL: TFMTBCDField;
    sqlAcertoDespesaItemIDLAN: TFMTBCDField;
    cdsAcertoDespesaItemIDLAN: TFMTBCDField;
    sqlFLAN: TSQLDataSet;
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
    sqlFLANINSSEMOUTRAEMPRESA: TFMTBCDField;
    sqlFLANREUTILIZACAO: TFMTBCDField;
    sqlFLANVALORSERVICO: TFMTBCDField;
    sqlFLANCODAPLICACAO: TWideStringField;
    sqlFLANNUMBLOQUEIOS: TFMTBCDField;
    dspFLAN: TDataSetProvider;
    cdsFLAN: TClientDataSet;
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
    cdsFLANINSSEMOUTRAEMPRESA: TFMTBCDField;
    cdsFLANREUTILIZACAO: TFMTBCDField;
    cdsFLANVALORSERVICO: TFMTBCDField;
    cdsFLANCODAPLICACAO: TWideStringField;
    cdsFLANNUMBLOQUEIOS: TFMTBCDField;
    sqlAnexos: TSQLDataSet;
    sqlAnexosCODCOLIGADA: TFMTBCDField;
    sqlAnexosIDCRMACERTODESPESA: TFMTBCDField;
    sqlAnexosSEQ: TFMTBCDField;
    sqlAnexosIDCRMANEXO: TFMTBCDField;
    sqlAnexosCAMINHO: TWideStringField;
    sqlAnexosUSUARIOANEXO: TWideStringField;
    sqlAnexosDATAANEXO: TSQLTimeStampField;
    dspAnexos: TDataSetProvider;
    cdsAnexos: TClientDataSet;
    cdsAnexosCODCOLIGADA: TFMTBCDField;
    cdsAnexosIDCRMACERTODESPESA: TFMTBCDField;
    cdsAnexosSEQ: TFMTBCDField;
    cdsAnexosIDCRMANEXO: TFMTBCDField;
    cdsAnexosCAMINHO: TWideStringField;
    cdsAnexosUSUARIOANEXO: TWideStringField;
    cdsAnexosDATAANEXO: TSQLTimeStampField;
    dtsAnexos: TDataSource;
    cdsAnexosID: TAggregateField;
    sqlAcertoDespesaItemCODTBORCAMENTO: TWideStringField;
    sqlAcertoDespesaItemCODCOLTBORCAMENTO: TFMTBCDField;
    cdsAcertoDespesaItemCODTBORCAMENTO: TWideStringField;
    cdsAcertoDespesaItemCODCOLTBORCAMENTO: TFMTBCDField;
    procedure cdsAcertoDespesaAfterInsert(DataSet: TDataSet);
    procedure dtsAcertoDespesaStateChange(Sender: TObject);
    procedure cdsAcertoDespesaAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsAcertoDespesaItemAfterInsert(DataSet: TDataSet);
    procedure cdsAcertoItemCCAfterInsert(DataSet: TDataSet);
    procedure dspAcertoDespesaItemGetTableName(Sender: TObject;
      DataSet: TDataSet; var TableName: string);
    procedure cdsFLANReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsAnexosAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    function editaAcerto : boolean;
  end;

var
  dmAcertoDespesa: TdmAcertoDespesa;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadAcertoDespesa, udmPrincipal;

{$R *.dfm}

procedure TdmAcertoDespesa.cdsAcertoDespesaAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadAcertoDespesa <> NIl then
    frmCadAcertoDespesa.pRefresh;
end;

procedure TdmAcertoDespesa.cdsAcertoDespesaAfterInsert(DataSet: TDataSet);
begin
  cdsAcertoDespesaCODCOLIGADA.Value := fGetColigada;
  cdsAcertoDespesa.FieldByName('IDCRMACERTODESPESA').AsInteger := GeraCodigo('IDCRMACERTODESPESA');
  cdsAcertoDespesaIDCRMUSUARIOSOLICITANTE.AsInteger := fGetUsuario;
  cdsAcertoDespesaDATASOLICITACAO.AsDateTime := date;
  cdsAcertoDespesaSTATUS.AsString := 'A';

  with dmPrincipal.sqlAux1 do
  begin
    close;
    CommandText := ' SELECT A.CODFILIAL, A.NOME, B.NOMEFANTASIA, A.CODCOLFILIAL  '+
                   ' FROM CRMUSUARIO A '+
                   ' INNER JOIN GFILIAL B ON A.CODFILIAL = B.CODFILIAL AND '+
                                        ' A.CODCOLFILIAL = B.CODCOLIGADA   '+
                   ' WHERE A.IDCRMUSUARIO = '+ IntToStr(fGetUsuario);
    open;
    if not IsEmpty then
    begin
      cdsAcertoDespesaCODFILIAL.AsString := fieldByName('CODFILIAL').AsString;
      cdsAcertoDespesaFILIAL.AsString := fieldByName('NOMEFANTASIA').AsString;
      cdsAcertoDespesaNOMEUSUARIO.AsString := fieldByName('NOME').AsString;
      cdsAcertoDespesaCODCOLFILIAL.AsInteger := fieldByName('CODCOLFILIAL').AsInteger;

      if cdsAcertoDespesaCODFILIAL.AsInteger <> 1 then
      begin
        close;
        CommandText := ' SELECT CODCXA FROM FCFODEF WHERE CODCOLIGADA = '+ IntToStr(fGetColigada) +
                       ' AND CODFILIAL = '+ cdsAcertoDespesaCODFILIAL.AsString;
        open;
        if not IsEmpty then
        begin
          sqlSaldo.Close;
          sqlSaldo.ParamByName('CODCXA').AsString := fieldByName('CODCXA').AsString;
          sqlSaldo.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
          sqlSaldo.ParamByName('DATA').AsString := DateToStr(date);
          sqlSaldo.Open;
          if not sqlSaldo.IsEmpty then
            cdsAcertoDespesaSALDOCONTACAIXA.AsFloat := sqlSaldoVALOR.AsFloat;
        end;
      end;
    end;
  end;
end;

procedure TdmAcertoDespesa.cdsAcertoDespesaItemAfterInsert(DataSet: TDataSet);
begin
  cdsAcertoDespesaItemCODCOLIGADA.AsInteger := fGetColigada;
  cdsAcertoDespesaItemIDCRMACERTODESPESA.AsInteger := cdsAcertoDespesaIDCRMACERTODESPESA.AsInteger;
  cdsAcertoDespesaItemSEQ.AsInteger := StrToIntDef(cdsAcertoDespesaItemID.asstring,0) + 1;
end;

procedure TdmAcertoDespesa.cdsAcertoItemCCAfterInsert(DataSet: TDataSet);
begin
  cdsAcertoItemCCCODCOLIGADA.AsInteger := fGetColigada;
  cdsAcertoItemCCIDCRMACERTODESPESA.AsInteger := cdsAcertoDespesaIDCRMACERTODESPESA.AsInteger;
  cdsAcertoItemCCSEQ.AsInteger := cdsAcertoDespesaItemSEQ.AsInteger;
end;

procedure TdmAcertoDespesa.cdsAnexosAfterInsert(DataSet: TDataSet);
begin
  cdsAnexosCODCOLIGADA.AsInteger := fGetColigada;
  cdsAnexosIDCRMACERTODESPESA.AsInteger := cdsAcertoDespesaIDCRMACERTODESPESA.AsInteger;
  cdsAnexosSEQ.AsInteger := cdsAcertoDespesaItemSEQ.AsInteger;
end;

procedure TdmAcertoDespesa.cdsFLANReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmAcertoDespesa.dspAcertoDespesaItemGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMACERTODESPESAITEM';
end;

procedure TdmAcertoDespesa.dtsAcertoDespesaStateChange(Sender: TObject);
begin
  if dtsAcertoDespesa.State = dsEdit then
    if (frmCadAcertoDespesa <> nil) then
      frmCadAcertoDespesa.PageControl1.ActivePageIndex := 1;
end;

function TdmAcertoDespesa.editaAcerto: boolean;
begin
  with dmPrincipal, sqlAux1 do
  begin
    close;
    commandText := ' SELECT EDITAACERTO FROM CRMUSUARIO '+
                   ' WHERE IDCRMUSUARIO ='+ IntToStr(fGetUsuario);
    open;
    if not isEmpty then
    begin
      if fieldByName('EDITAACERTO').AsInteger = 1 then
        result := true
      else
        result := false;
    end;
  end;
end;

end.
