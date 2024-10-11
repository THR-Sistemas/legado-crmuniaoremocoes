unit udmAprovacaoRH;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmAprovacaoRH = class(TDataModule)
    sqlAprovacaoRH: TSQLDataSet;
    dspAprovacaoRH: TDataSetProvider;
    cdsAprovacaoRH: TClientDataSet;
    sqlAprovacaoRHCODCOLIGADA: TFMTBCDField;
    sqlAprovacaoRHIDCRMAPROVACAO: TFMTBCDField;
    sqlAprovacaoRHIDCRMORDEMSERVICO: TFMTBCDField;
    sqlAprovacaoRHIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    sqlAprovacaoRHCHAPA: TWideStringField;
    sqlAprovacaoRHSTATUS: TWideStringField;
    sqlAprovacaoRHCLASSE: TWideStringField;
    sqlAprovacaoRHITEM: TWideStringField;
    sqlAprovacaoRHFUNCIONARIO: TWideStringField;
    sqlAprovacaoRHVALORMULTA: TFMTBCDField;
    sqlAprovacaoRHSALARIO: TFMTBCDField;
    sqlAprovacaoRHOBJETO: TWideStringField;
    sqlAprovacaoRHPLACA: TWideStringField;
    sqlAprovacaoRHFILIAL: TWideStringField;
    sqlAprovacaoRHRESPONSAVELOS: TWideStringField;
    sqlAprovacaoRHCODINTERNO: TWideStringField;
    sqlAprovacaoRHCODINTERNODESC: TWideStringField;
    sqlAprovacaoRHCODIGO: TWideStringField;
    sqlAprovacaoRHCODIGODESC: TWideStringField;
    sqlAprovacaoRHNUMEROPARCELAS: TFMTBCDField;
    sqlAprovacaoRHPERCENTUALDESCONTO: TFMTBCDField;
    cdsAprovacaoRHCODCOLIGADA: TFMTBCDField;
    cdsAprovacaoRHIDCRMAPROVACAO: TFMTBCDField;
    cdsAprovacaoRHIDCRMORDEMSERVICO: TFMTBCDField;
    cdsAprovacaoRHIDCRMORDEMSERVICOPRODUTO: TFMTBCDField;
    cdsAprovacaoRHCHAPA: TWideStringField;
    cdsAprovacaoRHSTATUS: TWideStringField;
    cdsAprovacaoRHCLASSE: TWideStringField;
    cdsAprovacaoRHITEM: TWideStringField;
    cdsAprovacaoRHFUNCIONARIO: TWideStringField;
    cdsAprovacaoRHVALORMULTA: TFMTBCDField;
    cdsAprovacaoRHSALARIO: TFMTBCDField;
    cdsAprovacaoRHOBJETO: TWideStringField;
    cdsAprovacaoRHPLACA: TWideStringField;
    cdsAprovacaoRHFILIAL: TWideStringField;
    cdsAprovacaoRHRESPONSAVELOS: TWideStringField;
    cdsAprovacaoRHCODINTERNO: TWideStringField;
    cdsAprovacaoRHCODINTERNODESC: TWideStringField;
    cdsAprovacaoRHCODIGO: TWideStringField;
    cdsAprovacaoRHCODIGODESC: TWideStringField;
    cdsAprovacaoRHNUMEROPARCELAS: TFMTBCDField;
    cdsAprovacaoRHPERCENTUALDESCONTO: TFMTBCDField;
    dtsAprovacaoRH: TDataSource;
    sqlAprovacaoRHVALORDESCONTO: TFMTBCDField;
    cdsAprovacaoRHVALORDESCONTO: TFMTBCDField;
    sqlAprovacaoRHNUMFUNC: TFMTBCDField;
    cdsAprovacaoRHNUMFUNC: TFMTBCDField;
    sqlAprovacaoRHVALORFINAL: TFMTBCDField;
    cdsAprovacaoRHVALORFINAL: TFMTBCDField;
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
    sqlAprovacaoRHUSUARIOAPROVACAO: TWideStringField;
    sqlAprovacaoRHDATAAPROVACAO: TSQLTimeStampField;
    cdsAprovacaoRHUSUARIOAPROVACAO: TWideStringField;
    cdsAprovacaoRHDATAAPROVACAO: TSQLTimeStampField;
    sqlAprovacaoRHCODIGOGERADO: TWideStringField;
    cdsAprovacaoRHCODIGOGERADO: TWideStringField;
    sqlAprovacaoRHDATADESCONTO: TSQLTimeStampField;
    cdsAprovacaoRHDATADESCONTO: TSQLTimeStampField;
    sqlAprovacaoRHASSUNTO: TMemoField;
    cdsAprovacaoRHASSUNTO: TMemoField;
    sqlAprovacaoRHOBSERVACAO: TBlobField;
    cdsAprovacaoRHOBSERVACAO: TBlobField;
    sqlAprovacaoRHNUMEROS: TWideStringField;
    sqlAprovacaoRHDATAEMISSAO: TSQLTimeStampField;
    cdsAprovacaoRHNUMEROS: TWideStringField;
    cdsAprovacaoRHDATAEMISSAO: TSQLTimeStampField;
    sqlAprovacaoRHSITUACAO: TWideStringField;
    cdsAprovacaoRHSITUACAO: TWideStringField;
    procedure dtsAprovacaoRHStateChange(Sender: TObject);
    procedure dspAprovacaoRHGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
  private
    { Private declarations }
  public
    { Public declarations }
    function AprovarDesconto : boolean;
  end;

var
  dmAprovacaoRH: TdmAprovacaoRH;

implementation

uses udmPrincipal, untCadAprovacaoRH, untFuncoes;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

function TdmAprovacaoRH.AprovarDesconto: boolean;

  function tipoCodigo(chapa : String) : String;
  var
    valor : integer;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT CODIGO '+
                             ' FROM PFEMPRT          '+
                             ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                             ' AND CHAPA ='+ QuotedStr(chapa) +
                             ' ORDER BY TO_NUMBER(CODIGO) DESC ';
      sqlAux1.Open;
      if not sqlAux1.IsEmpty then
      begin
        valor := sqlAux1.FieldByName('CODIGO').AsInteger;
        case Length(IntToStr(valor + 1)) of
          1: result := '00'+ IntToStr(valor + 1);
          2: result := '0'+ IntToStr(valor + 1);
          3: result := IntToStr(valor + 1);
        end;
      end
      else
        result  := '001';
    end;
  end;

var
  codigo : String;
  erro : boolean;
begin
  if cdsAprovacaoRHSTATUS.AsString = 'P' then
  begin
    codigo := tipoCodigo(cdsAprovacaoRHCHAPA.AsString);
    cdsPFEMPRT.Close;
    cdsPFEMPRT.Open;
    cdsPFEMPRT.Append;
    cdsPFEMPRTCODCOLIGADA.AsInteger := cdsAprovacaoRHCODCOLIGADA.AsInteger;
    cdsPFEMPRTCHAPA.AsString := cdsAprovacaoRHCHAPA.AsString;
    cdsPFEMPRTCODIGO.AsString := codigo;
    cdsPFEMPRTCODEVENTO.AsString := cdsAprovacaoRHCODIGO.AsString;
    cdsPFEMPRTDTEMPRESTIMO.AsDateTime := date;
    cdsPFEMPRTVALORORIGINAL.AsFloat :=  cdsAprovacaoRHVALORDESCONTO.AsFloat;
    cdsPFEMPRTNROPARCELAS.AsFloat := cdsAprovacaoRHNUMEROPARCELAS.AsFloat;
    cdsPFEMPRTPERIODICIDADE.AsInteger := 1;
    cdsPFEMPRTSALDODEVEDOR.AsFloat := cdsAprovacaoRHVALORDESCONTO.AsFloat;
    cdsPFEMPRTNROPARCPAGAS.AsInteger := 0;
    cdsPFEMPRTAPLICACAO.AsString := 'P';
    cdsPFEMPRTINICIODESCONTO.AsDateTime := cdsAprovacaoRHDATADESCONTO.AsDateTime;
    cdsPFEMPRTTIPOEMPRESTIMO.AsString := cdsAprovacaoRHCODINTERNO.AsString;
    cdsPFEMPRTOBSERVACAO.AsString := 'LANÇAMENTO GERADO PELO CRMi FROTAS Nº DA O.S : ' +
                                      cdsAprovacaoRHIDCRMORDEMSERVICO.AsString;
    cdsPFEMPRT.Post;
    if (cdsPFEMPRT.ApplyUpdates(0) > 0) then
      erro := true
    else
      erro := false;

    if not erro then
    begin
      cdsAprovacaoRH.Edit;
      cdsAprovacaoRHUSUARIOAPROVACAO.AsString := fGetNomeUsuario;
      cdsAprovacaoRHDATAAPROVACAO.AsDateTime := date;
      cdsAprovacaoRHSTATUS.AsString := 'F';
      cdsAprovacaoRHCODIGOGERADO.AsString := codigo;
      cdsAprovacaoRH.Post;
      cdsAprovacaoRH.ApplyUpdates(0);
    end;

    result := not erro;
  end;
end;

procedure TdmAprovacaoRH.dspAprovacaoRHGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMAPROVACAORH';
end;

procedure TdmAprovacaoRH.dtsAprovacaoRHStateChange(Sender: TObject);
begin
  if dtsAprovacaoRH.State = dsEdit then
    if (frmCadAprovacaoRH <> nil) then
      frmCadAprovacaoRH.PageControl1.ActivePageIndex := 1;
end;

end.
