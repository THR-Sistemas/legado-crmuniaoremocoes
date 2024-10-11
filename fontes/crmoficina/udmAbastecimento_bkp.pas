unit udmAbastecimento;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmAbastecimento = class(TDataModule)
    dspAbastecimento: TDataSetProvider;
    cdsAbastecimento: TClientDataSet;
    sqlAbastecimento: TSQLDataSet;
    dtsAbastecimento: TDataSource;
    sqlAbastecimentoCODCOLIGADA: TFMTBCDField;
    sqlAbastecimentoIDCRMABASTECIMENTO: TFMTBCDField;
    sqlAbastecimentoDATA: TSQLTimeStampField;
    sqlAbastecimentoNUMERODOCUMENTO: TWideStringField;
    sqlAbastecimentoIDCRMOBJETO: TFMTBCDField;
    sqlAbastecimentoCODCFO: TWideStringField;
    sqlAbastecimentoCHAPA: TWideStringField;
    sqlAbastecimentoINDICADORINICIAL: TFMTBCDField;
    sqlAbastecimentoINDICADORFINAL: TFMTBCDField;
    sqlAbastecimentoIDCRMCOMBUSTIVEL: TFMTBCDField;
    sqlAbastecimentoPRECOUNITARIO: TFMTBCDField;
    sqlAbastecimentoQUANTIDADE: TFMTBCDField;
    sqlAbastecimentoVALORTOTAL: TFMTBCDField;
    sqlAbastecimentoMEDIACONSUMO: TFMTBCDField;
    sqlAbastecimentoOBSERVACAO: TMemoField;
    sqlAbastecimentoDATACRIACAO: TSQLTimeStampField;
    sqlAbastecimentoUSUARIOCRIACAO: TWideStringField;
    sqlAbastecimentoDATAALTERACAO: TSQLTimeStampField;
    sqlAbastecimentoUSUARIOALTERACAO: TWideStringField;
    sqlAbastecimentoINDICADORUSO: TFMTBCDField;
    sqlAbastecimentoIDCRMINDICADORUSO1: TFMTBCDField;
    sqlAbastecimentoPOSICAOINICIALINDICADORUSO1: TFMTBCDField;
    sqlAbastecimentoPOSICAOATUALINDICADORUSO1: TFMTBCDField;
    sqlAbastecimentoMEDIAINDICADORUSO1: TFMTBCDField;
    sqlAbastecimentoIDCRMINDICADORUSO2: TFMTBCDField;
    sqlAbastecimentoPOSICAOINICIALINDICADORUSO2: TFMTBCDField;
    sqlAbastecimentoPOSICAOATUALINDICADORUSO2: TFMTBCDField;
    sqlAbastecimentoMEDIAINDICADORUSO2: TFMTBCDField;
    sqlAbastecimentoIDCRMINDICADORUSO3: TFMTBCDField;
    sqlAbastecimentoPOSICAOINICIALINDICADORUSO3: TFMTBCDField;
    sqlAbastecimentoPOSICAOATUALINDICADORUSO3: TFMTBCDField;
    sqlAbastecimentoMEDIAINDICADORUSO3: TFMTBCDField;
    sqlAbastecimentoIDCRMINDICADORUSO4: TFMTBCDField;
    sqlAbastecimentoPOSICAOINICIALINDICADORUSO4: TFMTBCDField;
    sqlAbastecimentoPOSICAOATUALINDICADORUSO4: TFMTBCDField;
    sqlAbastecimentoMEDIAINDICADORUSO4: TFMTBCDField;
    sqlAbastecimentoIDCRMINDICADORUSO5: TFMTBCDField;
    sqlAbastecimentoPOSICAOINICIALINDICADORUSO5: TFMTBCDField;
    sqlAbastecimentoPOSICAOATUALINDICADORUSO5: TFMTBCDField;
    sqlAbastecimentoMEDIAINDICADORUSO5: TFMTBCDField;
    sqlAbastecimentoCODLOC: TWideStringField;
    sqlAbastecimentoCODFILIAL: TFMTBCDField;
    sqlAbastecimentoATUALIZAESTOQUE: TWideStringField;
    sqlAbastecimentoNUMERONOTA: TFMTBCDField;
    sqlAbastecimentoNOMEFORNECEDOR: TWideStringField;
    sqlAbastecimentoNOMECHAPA: TWideStringField;
    sqlAbastecimentoDESCRICAOOBJETO: TWideStringField;
    sqlAbastecimentoDESCRICAOCOMBUSTIVEL: TWideStringField;
    sqlAbastecimentoDESCRICAOINDICADOR1: TWideStringField;
    sqlAbastecimentoUNDINDICADOR1: TWideStringField;
    sqlAbastecimentoDESCRICAOINDICADOR2: TWideStringField;
    sqlAbastecimentoUNDINDICADOR2: TWideStringField;
    sqlAbastecimentoDESCRICAOINDICADOR3: TWideStringField;
    sqlAbastecimentoUNDINDICADOR3: TWideStringField;
    sqlAbastecimentoDESCRICAOINDICADOR4: TWideStringField;
    sqlAbastecimentoUNDINDICADOR4: TWideStringField;
    sqlAbastecimentoDESCRICAOINDICADOR5: TWideStringField;
    sqlAbastecimentoUNDINDICADOR5: TWideStringField;
    sqlAbastecimentoDESCRICAOLOCALESTOQUE: TWideStringField;
    sqlAbastecimentoCODFILIALOBJETO: TFMTBCDField;
    sqlAbastecimentoIDPRDCOMBUSTIVEL: TFMTBCDField;
    sqlAbastecimentoPREFIXO: TWideStringField;
    sqlAbastecimentoCODCCUSTO: TWideStringField;
    sqlAbastecimentoNOMECUSTO: TWideStringField;
    cdsAbastecimentoCODCOLIGADA: TFMTBCDField;
    cdsAbastecimentoIDCRMABASTECIMENTO: TFMTBCDField;
    cdsAbastecimentoDATA: TSQLTimeStampField;
    cdsAbastecimentoNUMERODOCUMENTO: TWideStringField;
    cdsAbastecimentoIDCRMOBJETO: TFMTBCDField;
    cdsAbastecimentoCODCFO: TWideStringField;
    cdsAbastecimentoCHAPA: TWideStringField;
    cdsAbastecimentoINDICADORINICIAL: TFMTBCDField;
    cdsAbastecimentoINDICADORFINAL: TFMTBCDField;
    cdsAbastecimentoIDCRMCOMBUSTIVEL: TFMTBCDField;
    cdsAbastecimentoPRECOUNITARIO: TFMTBCDField;
    cdsAbastecimentoQUANTIDADE: TFMTBCDField;
    cdsAbastecimentoVALORTOTAL: TFMTBCDField;
    cdsAbastecimentoMEDIACONSUMO: TFMTBCDField;
    cdsAbastecimentoOBSERVACAO: TMemoField;
    cdsAbastecimentoDATACRIACAO: TSQLTimeStampField;
    cdsAbastecimentoUSUARIOCRIACAO: TWideStringField;
    cdsAbastecimentoDATAALTERACAO: TSQLTimeStampField;
    cdsAbastecimentoUSUARIOALTERACAO: TWideStringField;
    cdsAbastecimentoINDICADORUSO: TFMTBCDField;
    cdsAbastecimentoIDCRMINDICADORUSO1: TFMTBCDField;
    cdsAbastecimentoPOSICAOINICIALINDICADORUSO1: TFMTBCDField;
    cdsAbastecimentoPOSICAOATUALINDICADORUSO1: TFMTBCDField;
    cdsAbastecimentoMEDIAINDICADORUSO1: TFMTBCDField;
    cdsAbastecimentoIDCRMINDICADORUSO2: TFMTBCDField;
    cdsAbastecimentoPOSICAOINICIALINDICADORUSO2: TFMTBCDField;
    cdsAbastecimentoPOSICAOATUALINDICADORUSO2: TFMTBCDField;
    cdsAbastecimentoMEDIAINDICADORUSO2: TFMTBCDField;
    cdsAbastecimentoIDCRMINDICADORUSO3: TFMTBCDField;
    cdsAbastecimentoPOSICAOINICIALINDICADORUSO3: TFMTBCDField;
    cdsAbastecimentoPOSICAOATUALINDICADORUSO3: TFMTBCDField;
    cdsAbastecimentoMEDIAINDICADORUSO3: TFMTBCDField;
    cdsAbastecimentoIDCRMINDICADORUSO4: TFMTBCDField;
    cdsAbastecimentoPOSICAOINICIALINDICADORUSO4: TFMTBCDField;
    cdsAbastecimentoPOSICAOATUALINDICADORUSO4: TFMTBCDField;
    cdsAbastecimentoMEDIAINDICADORUSO4: TFMTBCDField;
    cdsAbastecimentoIDCRMINDICADORUSO5: TFMTBCDField;
    cdsAbastecimentoPOSICAOINICIALINDICADORUSO5: TFMTBCDField;
    cdsAbastecimentoPOSICAOATUALINDICADORUSO5: TFMTBCDField;
    cdsAbastecimentoMEDIAINDICADORUSO5: TFMTBCDField;
    cdsAbastecimentoCODLOC: TWideStringField;
    cdsAbastecimentoCODFILIAL: TFMTBCDField;
    cdsAbastecimentoATUALIZAESTOQUE: TWideStringField;
    cdsAbastecimentoNUMERONOTA: TFMTBCDField;
    cdsAbastecimentoNOMEFORNECEDOR: TWideStringField;
    cdsAbastecimentoNOMECHAPA: TWideStringField;
    cdsAbastecimentoDESCRICAOOBJETO: TWideStringField;
    cdsAbastecimentoDESCRICAOCOMBUSTIVEL: TWideStringField;
    cdsAbastecimentoDESCRICAOINDICADOR1: TWideStringField;
    cdsAbastecimentoUNDINDICADOR1: TWideStringField;
    cdsAbastecimentoDESCRICAOINDICADOR2: TWideStringField;
    cdsAbastecimentoUNDINDICADOR2: TWideStringField;
    cdsAbastecimentoDESCRICAOINDICADOR3: TWideStringField;
    cdsAbastecimentoUNDINDICADOR3: TWideStringField;
    cdsAbastecimentoDESCRICAOINDICADOR4: TWideStringField;
    cdsAbastecimentoUNDINDICADOR4: TWideStringField;
    cdsAbastecimentoDESCRICAOINDICADOR5: TWideStringField;
    cdsAbastecimentoUNDINDICADOR5: TWideStringField;
    cdsAbastecimentoDESCRICAOLOCALESTOQUE: TWideStringField;
    cdsAbastecimentoCODFILIALOBJETO: TFMTBCDField;
    cdsAbastecimentoIDPRDCOMBUSTIVEL: TFMTBCDField;
    cdsAbastecimentoPREFIXO: TWideStringField;
    cdsAbastecimentoCODCCUSTO: TWideStringField;
    cdsAbastecimentoNOMECUSTO: TWideStringField;
    procedure cdsAbastecimentoBeforePost(DataSet: TDataSet);
    procedure cdsAbastecimentoAfterInsert(DataSet: TDataSet);
    procedure dtsAbastecimentoStateChange(Sender: TObject);
    procedure cdsAbastecimentoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsAbastecimentoIDCRMOBJETOChange(Sender: TField);
    procedure AtualizaIndicadorObjeto(CodColigada,IdObjeto,IdIndicador: Integer; PosicaoAtual:Real);
    procedure AtualizaIndicadorPneuObjeto(IdObjeto: Integer; Quantidade: Real);
    procedure cdsAbastecimentoQUANTIDADEChange(Sender: TField);
    procedure cdsAbastecimentoPRECOUNITARIOChange(Sender: TField);
    procedure cdsAbastecimentoAfterPost(DataSet: TDataSet);
    procedure AlimentaHistoricoAbastecimento(IdAbastecimento: Integer);
    procedure cdsAbastecimentoBeforeDelete(DataSet: TDataSet);
    function UltimoAbastecimentoObjeto(IdObjeto: Integer): Integer;
    procedure dtsAbastecimentoDataChange(Sender: TObject; Field: TField);
    procedure cdsAbastecimentoPOSICAOATUALINDICADORUSO1Change(Sender: TField);
    procedure cdsAbastecimentoPOSICAOATUALINDICADORUSO2Change(Sender: TField);
    procedure cdsAbastecimentoPOSICAOATUALINDICADORUSO3Change(Sender: TField);
    procedure cdsAbastecimentoPOSICAOATUALINDICADORUSO4Change(Sender: TField);
    procedure cdsAbastecimentoPOSICAOATUALINDICADORUSO5Change(Sender: TField);
    procedure cdsAbastecimentoCODLOCChange(Sender: TField);
    procedure DataModuleCreate(Sender: TObject);
    procedure dspAbastecimentoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
  private
    { Private declarations }
    function retornaSaldo(CodColigada,CodFilial,IdPrd:Integer;CodLoc:String):Real;
  public
    { Public declarations }
    CodUndControle : String;
    procedure carregaIndicadoresObjeto;
    function ObterCustoMedio(CodColigada, CodFilial, IdPrd: integer; CodLoc:String):Real;
    function baixaEstoque(CodColigada,CodFilial,IdPrd, IdAbastecimento:Integer;CodLoc:String;Quantidade:Real):Boolean;
    function estornoEstoque(CodColigada,CodFilial,IdPrd:Integer;CodLoc:String;Quantidade:Real):Boolean;
  end;

var
  dmAbastecimento: TdmAbastecimento;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadAbastecimento, udmPrincipal, Math;

{$R *.dfm}

procedure TdmAbastecimento.AlimentaHistoricoAbastecimento(
  IdAbastecimento: Integer);
begin
(*  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT * FROM CRMABASTECIMENTOHISTORICO WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
                           '    AND IDCRMABASTECIMENTO = ' + IntToStr(IdAbastecimento);
    sqlAux1.Open;

    if sqlAux1.IsEmpty then
    begin
      if (cdsAbastecimentoUNDINDICADOR1.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat)))
      else if (cdsAbastecimentoUNDINDICADOR2.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat)))
      else if (cdsAbastecimentoUNDINDICADOR3.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat)))
      else if (cdsAbastecimentoUNDINDICADOR4.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat)))
      else if (cdsAbastecimentoUNDINDICADOR5.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat)));

      if cdsAbastecimentoIDCRMINDICADORUSO1.AsString <> '' then
        SQLExecute('INSERT INTO CRMABASTECIMENTOHISTORICO(CODCOLIGADA, IDCRMABASTECIMENTO, IDCRMOBJETO, IDCRMINDICADORUSO, INDICADORINICIAL, INDICADORFINAL, INDICADORUSO) ' +
                   ' VALUES(' + IntToStr(cdsAbastecimentoCODCOLIGADA.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO1.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO1.AsInteger) + ')');

      if cdsAbastecimentoIDCRMINDICADORUSO2.AsString <> '' then
        SQLExecute('INSERT INTO CRMABASTECIMENTOHISTORICO(CODCOLIGADA, IDCRMABASTECIMENTO, IDCRMOBJETO, IDCRMINDICADORUSO, INDICADORINICIAL, INDICADORFINAL, INDICADORUSO) ' +
                   ' VALUES(' + IntToStr(cdsAbastecimentoCODCOLIGADA.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO2.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO2.AsInteger) + ')');

      if cdsAbastecimentoIDCRMINDICADORUSO3.AsString <> '' then
        SQLExecute('INSERT INTO CRMABASTECIMENTOHISTORICO(CODCOLIGADA, IDCRMABASTECIMENTO, IDCRMOBJETO, IDCRMINDICADORUSO, INDICADORINICIAL, INDICADORFINAL, INDICADORUSO) ' +
                   ' VALUES(' + IntToStr(cdsAbastecimentoCODCOLIGADA.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO3.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO3.AsInteger) + ')');

      if cdsAbastecimentoIDCRMINDICADORUSO4.AsString <> '' then
        SQLExecute('INSERT INTO CRMABASTECIMENTOHISTORICO(CODCOLIGADA, IDCRMABASTECIMENTO, IDCRMOBJETO, IDCRMINDICADORUSO, INDICADORINICIAL, INDICADORFINAL, INDICADORUSO) ' +
                   ' VALUES(' + IntToStr(cdsAbastecimentoCODCOLIGADA.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO4.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO4.AsInteger) + ')');

      if cdsAbastecimentoIDCRMINDICADORUSO5.AsString <> '' then
        SQLExecute('INSERT INTO CRMABASTECIMENTOHISTORICO(CODCOLIGADA, IDCRMABASTECIMENTO, IDCRMOBJETO, IDCRMINDICADORUSO, INDICADORINICIAL, INDICADORFINAL, INDICADORUSO) ' +
                   ' VALUES(' + IntToStr(cdsAbastecimentoCODCOLIGADA.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO5.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO5.AsInteger) + ')');
    end
    else
    begin
      if (cdsAbastecimentoUNDINDICADOR1.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat) * -1))
      else if (cdsAbastecimentoUNDINDICADOR2.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat) * -1))
      else if (cdsAbastecimentoUNDINDICADOR3.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat) * -1))
      else if (cdsAbastecimentoUNDINDICADOR4.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat) * -1))
      else if (cdsAbastecimentoUNDINDICADOR5.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat) * -1));

      SQLExecute(' DELETE FROM CRMABASTECIMENTOHISTORICO WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
                 '   AND IDCRMABASTECIMENTO = ' + IntToStr(IdAbastecimento));

      if cdsAbastecimentoIDCRMINDICADORUSO1.AsString <> '' then
        SQLExecute('INSERT INTO CRMABASTECIMENTOHISTORICO(CODCOLIGADA, IDCRMABASTECIMENTO, IDCRMOBJETO, IDCRMINDICADORUSO, INDICADORINICIAL, INDICADORFINAL, INDICADORUSO) ' +
                   ' VALUES(' + IntToStr(cdsAbastecimentoCODCOLIGADA.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO1.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO1.AsInteger) + ')');

      if cdsAbastecimentoIDCRMINDICADORUSO2.AsString <> '' then
        SQLExecute('INSERT INTO CRMABASTECIMENTOHISTORICO(CODCOLIGADA, IDCRMABASTECIMENTO, IDCRMOBJETO, IDCRMINDICADORUSO, INDICADORINICIAL, INDICADORFINAL, INDICADORUSO) ' +
                   ' VALUES(' + IntToStr(cdsAbastecimentoCODCOLIGADA.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO2.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO2.AsInteger) + ')');

      if cdsAbastecimentoIDCRMINDICADORUSO3.AsString <> '' then
        SQLExecute('INSERT INTO CRMABASTECIMENTOHISTORICO(CODCOLIGADA, IDCRMABASTECIMENTO, IDCRMOBJETO, IDCRMINDICADORUSO, INDICADORINICIAL, INDICADORFINAL, INDICADORUSO) ' +
                   ' VALUES(' + IntToStr(cdsAbastecimentoCODCOLIGADA.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO3.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO3.AsInteger) + ')');

      if cdsAbastecimentoIDCRMINDICADORUSO4.AsString <> '' then
        SQLExecute('INSERT INTO CRMABASTECIMENTOHISTORICO(CODCOLIGADA, IDCRMABASTECIMENTO, IDCRMOBJETO, IDCRMINDICADORUSO, INDICADORINICIAL, INDICADORFINAL, INDICADORUSO) ' +
                   ' VALUES(' + IntToStr(cdsAbastecimentoCODCOLIGADA.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO4.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO4.AsInteger) + ')');

      if cdsAbastecimentoIDCRMINDICADORUSO5.AsString <> '' then
        SQLExecute('INSERT INTO CRMABASTECIMENTOHISTORICO(CODCOLIGADA, IDCRMABASTECIMENTO, IDCRMOBJETO, IDCRMINDICADORUSO, INDICADORINICIAL, INDICADORFINAL, INDICADORUSO) ' +
                   ' VALUES(' + IntToStr(cdsAbastecimentoCODCOLIGADA.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO5.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsInteger) + ', ' +
                                IntToStr(cdsAbastecimentoIDCRMINDICADORUSO5.AsInteger) + ')');

      if (cdsAbastecimentoUNDINDICADOR1.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat)))
      else if (cdsAbastecimentoUNDINDICADOR2.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat)))
      else if (cdsAbastecimentoUNDINDICADOR3.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat)))
      else if (cdsAbastecimentoUNDINDICADOR4.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat)))
      else if (cdsAbastecimentoUNDINDICADOR5.AsString = CodUndControle) then
        AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat)));
    end;
  end;  *)
end;

// mudança na rotina: o indicador de uso atual está na tabela CRMOBJETOINDICADORUSO e não mais na tabela CRMOBJETO
procedure TdmAbastecimento.AtualizaIndicadorObjeto(CodColigada,IdObjeto,IdIndicador: Integer; PosicaoAtual:Real);
begin
  with dmPrincipal do
  begin
    //sqlAux1.Close;
    //sqlAux1.CommandText := ' UPDATE CRMOBJETO SET INDICADOR = ISNULL((SELECT MAX(INDICADORFINAL) FROM CRMABASTECIMENTO WHERE IDCRMOBJETO = ' + IntToStr(IdObjeto) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) + ' ), INDICADOR)' +
    //                       ' WHERE IDCRMOBJETO = ' + IntToStr(IdObjeto) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
    pExec(' UPDATE CRMOBJETOINDICADORUSO SET POSICAOATUALINDICADORUSO = ' + FloatToStr(PosicaoAtual) +
                           ' WHERE CODCOLIGADA = ' + IntToStr(CodColigada) +
                           '   AND IDCRMOBJETO = ' + IntToStr(IdObjeto) +
                           '   AND IDCRMINDICADORUSO = ' + IntToStr(IdIndicador));

  end;
end;

procedure TdmAbastecimento.AtualizaIndicadorPneuObjeto(IdObjeto: Integer;
  Quantidade: Real);
begin
  pExec(' UPDATE CRMPNEU SET KMACUMULADA = NVL(KMACUMULADA, 0) + (' + FormataFloatSQL(Quantidade) + ') ' +
             '  WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
             '    AND IDCRMOBJETO = ' + IntToStr(IdObjeto));
end;

function TdmAbastecimento.baixaEstoque(CodColigada, CodFilial, IdPrd, IdAbastecimento: Integer;
  CodLoc: String; Quantidade: Real): Boolean;
var
  qry:TSQLQuery;
begin
  CriaQuery(qry);
  try
    try
      if retornaSaldo(CodColigada,CodFilial,IdPrd,CodLoc) >= Quantidade then
      begin
        qry.SQL.Add(' UPDATE TPRDLOC SET SALDOFISICO2 = NVL(SALDOFISICO2,0) - ' + FormataFloatSQL(Quantidade));
        //qry.SQL.Add('                   ,CUSTOMEDIO   = ' + FormataFloatSQL(Valor));
        qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
        qry.SQL.Add('   AND CODFILIAL = ' + IntToStr(CodFilial));
        qry.SQL.Add('   AND CODLOC = ' + QuotedStr(CodLoc));
        qry.SQL.Add('   AND IDPRD = ' + IntToStr(IdPrd));
        pExec(qry.SQL.Text);
        qry.Close;
        qry.SQL.Clear;
        qry.SQL.Add(' UPDATE CRMABASTECIMENTO SET ATUALIZAESTOQUE = 1 ');
        qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
        qry.SQL.Add('   AND IDCRMABASTECIMENTO = ' + IntToStr(IdAbastecimento));
        pExec(qry.SQL.Text);
        result := true;
      end
      else
        result := false;
    except
      result := false;
    end;
  finally
    qry.Close;
    qry.Free;
  end;
end;

procedure TdmAbastecimento.carregaIndicadoresObjeto;
var
  qry:TSQLQuery;
begin
  CriaQuery(qry);

  try
    cdsAbastecimentoIDCRMOBJETO.OnChange := nil;

    if not (cdsAbastecimento.State in [dsInsert, dsEdit]) then cdsAbastecimento.Edit;
    cdsAbastecimentoIDCRMINDICADORUSO1.Clear;
    cdsAbastecimentoDESCRICAOINDICADOR1.Clear;
    cdsAbastecimentoUNDINDICADOR1.Clear;
    cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.Clear;
    cdsAbastecimentoPOSICAOATUALINDICADORUSO1.Clear;
    cdsAbastecimentoIDCRMINDICADORUSO2.Clear;
    cdsAbastecimentoDESCRICAOINDICADOR2.Clear;
    cdsAbastecimentoUNDINDICADOR2.Clear;
    cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.Clear;
    cdsAbastecimentoPOSICAOATUALINDICADORUSO2.Clear;
    cdsAbastecimentoIDCRMINDICADORUSO3.Clear;
    cdsAbastecimentoDESCRICAOINDICADOR3.Clear;
    cdsAbastecimentoUNDINDICADOR3.Clear;
    cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.Clear;
    cdsAbastecimentoPOSICAOATUALINDICADORUSO3.Clear;
    cdsAbastecimentoIDCRMINDICADORUSO4.Clear;
    cdsAbastecimentoDESCRICAOINDICADOR4.Clear;
    cdsAbastecimentoUNDINDICADOR4.Clear;
    cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.Clear;
    cdsAbastecimentoPOSICAOATUALINDICADORUSO4.Clear;
    cdsAbastecimentoIDCRMINDICADORUSO5.Clear;
    cdsAbastecimentoDESCRICAOINDICADOR5.Clear;
    cdsAbastecimentoUNDINDICADOR5.Clear;
    cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.Clear;
    cdsAbastecimentoPOSICAOATUALINDICADORUSO5.Clear;

    qry.SQL.Add(' SELECT                             ');
    qry.SQL.Add(' ROWNUM AS LINHA,                   ');
    qry.SQL.Add('        A.IDCRMINDICADORUSO,        ');
    qry.SQL.Add('        B.DESCRICAO,                ');
    qry.SQL.Add('        B.CODUND,                   ');
    qry.SQL.Add('        A.POSICAOATUALINDICADORUSO  ');
    qry.SQL.Add(' FROM CRMOBJETOINDICADORUSO A       ');
    qry.SQL.Add(' INNER JOIN CRMINDICADORUSO B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMINDICADORUSO = A.IDCRMINDICADORUSO ');
    qry.SQL.Add(' WHERE A.CODCOLIGADA = :CODCOLIGADA ');
    qry.SQL.Add('   AND A.IDCRMOBJETO = :IDCRMOBJETO ');
    qry.SQL.Add('   AND NVL(A.ATIVO,''N'') = ''S''   ');
    qry.SQL.Add('   AND ROWNUM < 6                   ');
    qry.SQL.Add(' ORDER BY A.IDCRMOBJETOINDICADORUSO ');
    qry.ParamByName('CODCOLIGADA').AsInteger := dmAbastecimento.cdsAbastecimentoCODCOLIGADA.AsInteger;
    qry.ParamByName('IDCRMOBJETO').AsInteger := dmAbastecimento.cdsAbastecimentoIDCRMOBJETO.AsInteger;
    qry.Open;

    while not qry.Eof do
    begin
      if not (cdsAbastecimento.State in [dsInsert, dsEdit]) then cdsAbastecimento.Edit;
      if qry.FieldByName('LINHA').AsInteger = 1 then
      begin
        cdsAbastecimentoIDCRMINDICADORUSO1.AsInteger := qry.FieldByName('IDCRMINDICADORUSO').AsInteger;
        cdsAbastecimentoDESCRICAOINDICADOR1.AsString := qry.FieldByName('DESCRICAO').AsString;
        cdsAbastecimentoUNDINDICADOR1.AsString := qry.FieldByName('CODUND').AsString;
        cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat := qry.FieldByName('POSICAOATUALINDICADORUSO').AsFloat
      end
      else if qry.FieldByName('LINHA').AsInteger = 2 then
      begin
        cdsAbastecimentoIDCRMINDICADORUSO2.AsInteger := qry.FieldByName('IDCRMINDICADORUSO').AsInteger;
        cdsAbastecimentoDESCRICAOINDICADOR2.AsString := qry.FieldByName('DESCRICAO').AsString;
        cdsAbastecimentoUNDINDICADOR2.AsString := qry.FieldByName('CODUND').AsString;
        cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat := qry.FieldByName('POSICAOATUALINDICADORUSO').AsFloat
      end
      else if qry.FieldByName('LINHA').AsInteger = 3 then
      begin
        cdsAbastecimentoIDCRMINDICADORUSO3.AsInteger := qry.FieldByName('IDCRMINDICADORUSO').AsInteger;
        cdsAbastecimentoDESCRICAOINDICADOR3.AsString := qry.FieldByName('DESCRICAO').AsString;
        cdsAbastecimentoUNDINDICADOR3.AsString := qry.FieldByName('CODUND').AsString;
        cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat := qry.FieldByName('POSICAOATUALINDICADORUSO').AsFloat
      end
      else if qry.FieldByName('LINHA').AsInteger = 4 then
      begin
        cdsAbastecimentoIDCRMINDICADORUSO4.AsInteger := qry.FieldByName('IDCRMINDICADORUSO').AsInteger;
        cdsAbastecimentoDESCRICAOINDICADOR4.AsString := qry.FieldByName('DESCRICAO').AsString;
        cdsAbastecimentoUNDINDICADOR4.AsString := qry.FieldByName('CODUND').AsString;
        cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat := qry.FieldByName('POSICAOATUALINDICADORUSO').AsFloat
      end
      else if qry.FieldByName('LINHA').AsInteger = 5 then
      begin
        cdsAbastecimentoIDCRMINDICADORUSO5.AsInteger := qry.FieldByName('IDCRMINDICADORUSO').AsInteger;
        cdsAbastecimentoDESCRICAOINDICADOR5.AsString := qry.FieldByName('DESCRICAO').AsString;
        cdsAbastecimentoUNDINDICADOR5.AsString := qry.FieldByName('CODUND').AsString;
        cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat := qry.FieldByName('POSICAOATUALINDICADORUSO').AsFloat
      end;

      qry.Next;
    end;
  finally
    qry.Close;
    qry.Free;
    cdsAbastecimentoIDCRMOBJETO.OnChange := cdsAbastecimentoIDCRMOBJETOChange;
  end;
end;

procedure TdmAbastecimento.cdsAbastecimentoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if cdsAbastecimentoIDCRMINDICADORUSO1.AsInteger > 0 then
    AtualizaIndicadorObjeto(cdsAbastecimentoCODCOLIGADA.AsInteger,
                            cdsAbastecimentoIDCRMOBJETO.AsInteger,
                            cdsAbastecimentoIDCRMINDICADORUSO1.AsInteger,
                            cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat);

  if cdsAbastecimentoIDCRMINDICADORUSO2.AsInteger > 0 then
    AtualizaIndicadorObjeto(cdsAbastecimentoCODCOLIGADA.AsInteger,
                            cdsAbastecimentoIDCRMOBJETO.AsInteger,
                            cdsAbastecimentoIDCRMINDICADORUSO2.AsInteger,
                            cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat);

  if cdsAbastecimentoIDCRMINDICADORUSO3.AsInteger > 0 then
    AtualizaIndicadorObjeto(cdsAbastecimentoCODCOLIGADA.AsInteger,
                            cdsAbastecimentoIDCRMOBJETO.AsInteger,
                            cdsAbastecimentoIDCRMINDICADORUSO3.AsInteger,
                            cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat);

  if cdsAbastecimentoIDCRMINDICADORUSO4.AsInteger > 0 then
    AtualizaIndicadorObjeto(cdsAbastecimentoCODCOLIGADA.AsInteger,
                            cdsAbastecimentoIDCRMOBJETO.AsInteger,
                            cdsAbastecimentoIDCRMINDICADORUSO4.AsInteger,
                            cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat);

  if cdsAbastecimentoIDCRMINDICADORUSO5.AsInteger > 0 then
    AtualizaIndicadorObjeto(cdsAbastecimentoCODCOLIGADA.AsInteger,
                            cdsAbastecimentoIDCRMOBJETO.AsInteger,
                            cdsAbastecimentoIDCRMINDICADORUSO5.AsInteger,
                            cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat);

  if frmCadAbastecimento <> NIl then
    frmCadAbastecimento.pRefresh;
end;

procedure TdmAbastecimento.cdsAbastecimentoAfterInsert(DataSet: TDataSet);
begin
  cdsAbastecimentoCODCOLIGADA.Value := fGetColigada;
  cdsAbastecimentoDATA.AsDateTime := Now;
  cdsAbastecimentoDATACRIACAO.AsDateTime := Now;
  cdsAbastecimentoUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmAbastecimento.cdsAbastecimentoAfterPost(DataSet: TDataSet);
begin
//  AlimentaHistoricoAbastecimento(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger);
end;

procedure TdmAbastecimento.cdsAbastecimentoBeforeDelete(DataSet: TDataSet);
var CodUndPneu : String;
begin
  CodUndPneu := SQLExecuteRetornoString('SELECT CODUNDPNEU FROM CRMOBJETO WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                                        '   AND IDCRMOBJETO = ' + IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger), 'CODUNDPNEU');

//  if (cdsAbastecimentoUNDINDICADOR1.AsString = CodUndControle) then
  if (cdsAbastecimentoUNDINDICADOR1.AsString = CodUndPneu) then
    AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat) * -1))
  else if (cdsAbastecimentoUNDINDICADOR2.AsString = CodUndPneu) then
    AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat) * -1))
  else if (cdsAbastecimentoUNDINDICADOR3.AsString = CodUndPneu) then
    AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat) * -1))
  else if (cdsAbastecimentoUNDINDICADOR4.AsString = CodUndPneu) then
    AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat) * -1))
  else if (cdsAbastecimentoUNDINDICADOR5.AsString = CodUndPneu) then
    AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat) * -1));

//  SQLExecute(' DELETE FROM CRMABASTECIMENTOHISTORICO WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
//             '   AND IDCRMABASTECIMENTO = ' + IntToStr(cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger));
end;

procedure TdmAbastecimento.cdsAbastecimentoBeforePost(DataSet: TDataSet);
var CodUndPneu : String;
begin
  CodUndPneu := SQLExecuteRetornoString('SELECT CODUNDPNEU FROM CRMOBJETO WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                                        '   AND IDCRMOBJETO = ' + IntToStr(cdsAbastecimentoIDCRMOBJETO.AsInteger), 'CODUNDPNEU');

  if (cdsAbastecimento.FieldByName('IDCRMABASTECIMENTO').IsNull) then
  begin
    cdsAbastecimento.FieldByName('IDCRMABASTECIMENTO').AsInteger := GeraCodigo('IDCRMABASTECIMENTO');

    if (cdsAbastecimentoUNDINDICADOR1.AsString = CodUndPneu) then
      AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat)))
    else if (cdsAbastecimentoUNDINDICADOR2.AsString = CodUndPneu) then
      AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat)))
    else if (cdsAbastecimentoUNDINDICADOR3.AsString = CodUndPneu) then
      AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat)))
    else if (cdsAbastecimentoUNDINDICADOR4.AsString = CodUndPneu) then
      AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat)))
    else if (cdsAbastecimentoUNDINDICADOR5.AsString = CodUndPneu) then
      AtualizaIndicadorPneuObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger, ((cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat)));
  end;

  cdsAbastecimentoDATAALTERACAO.AsDateTime := Now;
  cdsAbastecimentoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmAbastecimento.cdsAbastecimentoCODLOCChange(Sender: TField);
begin
  if (cdsAbastecimentoCODCOLIGADA.AsInteger <> 0) and (cdsAbastecimentoCODFILIAL.AsInteger <> 0)
  and (cdsAbastecimentoIDPRDCOMBUSTIVEL.AsInteger <> 0) and (cdsAbastecimentoCODLOC.AsString <> '') then

  if not (cdsAbastecimento.State in [dsInsert,dsEdit]) then cdsAbastecimento.Edit;
  cdsAbastecimentoPRECOUNITARIO.AsFloat := ObterCustoMedio(cdsAbastecimentoCODCOLIGADA.AsInteger,
                                                           cdsAbastecimentoCODFILIAL.AsInteger,
                                                           cdsAbastecimentoIDPRDCOMBUSTIVEL.AsInteger,
                                                           cdsAbastecimentoCODLOC.AsString);
end;

procedure TdmAbastecimento.cdsAbastecimentoIDCRMOBJETOChange(Sender: TField);
begin
  {if cdsAbastecimentoIDCRMOBJETO.AsInteger <> 0 then
    cdsAbastecimentoINDICADORINICIAL.AsInteger := fGetIndicadorAtual(cdsAbastecimentoIDCRMOBJETO.AsInteger)
  else
    cdsAbastecimentoINDICADORINICIAL.AsInteger := 0;}

  if (cdsAbastecimento.State = dsInsert) and (frmCadAbastecimento <> nil) then
    frmCadAbastecimento.phabilita_desabilitaIndicadores;
end;

procedure TdmAbastecimento.cdsAbastecimentoPOSICAOATUALINDICADORUSO1Change(
  Sender: TField);
begin
  if (cdsAbastecimentoIDCRMINDICADORUSO1.AsInteger > 0) and (cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat > cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat) then
    try
      cdsAbastecimentoMEDIAINDICADORUSO1.AsFloat := (cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat) /  IfThen(cdsAbastecimentoQUANTIDADE.AsFloat>0,cdsAbastecimentoQUANTIDADE.AsFloat,1.0);
    except
      cdsAbastecimentoMEDIAINDICADORUSO1.AsFloat := 0;
    end;
end;

procedure TdmAbastecimento.cdsAbastecimentoPOSICAOATUALINDICADORUSO2Change(
  Sender: TField);
begin
  if (cdsAbastecimentoIDCRMINDICADORUSO2.AsInteger > 0) and (cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat > cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat) then
    try
      cdsAbastecimentoMEDIAINDICADORUSO2.AsFloat := (cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat) /  IfThen(cdsAbastecimentoQUANTIDADE.AsFloat>0, cdsAbastecimentoQUANTIDADE.AsFloat,1.0);
    except
      cdsAbastecimentoMEDIAINDICADORUSO2.AsFloat := 0;
    end;
end;

procedure TdmAbastecimento.cdsAbastecimentoPOSICAOATUALINDICADORUSO3Change(
  Sender: TField);
begin
  if (cdsAbastecimentoIDCRMINDICADORUSO3.AsInteger > 0) and (cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat > cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat) then
    try
      cdsAbastecimentoMEDIAINDICADORUSO3.AsFloat := (cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat) /  IfThen(cdsAbastecimentoQUANTIDADE.AsFloat>0,cdsAbastecimentoQUANTIDADE.AsFloat,1.0);
    except
      cdsAbastecimentoMEDIAINDICADORUSO3.AsFloat := 0;
    end;
end;

procedure TdmAbastecimento.cdsAbastecimentoPOSICAOATUALINDICADORUSO4Change(
  Sender: TField);
begin
  if (cdsAbastecimentoIDCRMINDICADORUSO4.AsInteger > 0) and (cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat > cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat) then
    try
      cdsAbastecimentoMEDIAINDICADORUSO4.AsFloat := (cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat) /  IfThen(cdsAbastecimentoQUANTIDADE.AsFloat > 0, cdsAbastecimentoQUANTIDADE.AsFloat, 1.0);
    except
      cdsAbastecimentoMEDIAINDICADORUSO4.AsFloat := 0;
    end;
end;

procedure TdmAbastecimento.cdsAbastecimentoPOSICAOATUALINDICADORUSO5Change(
  Sender: TField);
begin
  if (cdsAbastecimentoIDCRMINDICADORUSO5.AsInteger > 0) and (cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat > cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat) then
    try
      cdsAbastecimentoMEDIAINDICADORUSO5.AsFloat := (cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat) /  IfThen(cdsAbastecimentoQUANTIDADE.AsFloat > 0, cdsAbastecimentoQUANTIDADE.AsFloat, 1);
    except
      cdsAbastecimentoMEDIAINDICADORUSO5.AsFloat := 0;
    end;
end;

procedure TdmAbastecimento.cdsAbastecimentoPRECOUNITARIOChange(Sender: TField);
begin
  cdsAbastecimentoVALORTOTAL.AsFloat := cdsAbastecimentoPRECOUNITARIO.AsFloat * cdsAbastecimentoQUANTIDADE.AsFloat;
end;

procedure TdmAbastecimento.cdsAbastecimentoQUANTIDADEChange(Sender: TField);
begin
  cdsAbastecimentoVALORTOTAL.AsFloat := cdsAbastecimentoPRECOUNITARIO.AsFloat * cdsAbastecimentoQUANTIDADE.AsFloat;
  if (cdsAbastecimentoIDCRMINDICADORUSO1.AsInteger > 0) and (cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat > cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat) then
    try
      cdsAbastecimentoMEDIAINDICADORUSO1.AsFloat := (cdsAbastecimentoPOSICAOATUALINDICADORUSO1.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO1.AsFloat) /  IfThen(cdsAbastecimentoQUANTIDADE.AsFloat > 0, cdsAbastecimentoQUANTIDADE.AsFloat, 1.0);
    except
      cdsAbastecimentoMEDIAINDICADORUSO1.AsFloat := 0;
    end;

  if (cdsAbastecimentoIDCRMINDICADORUSO2.AsInteger > 0) and (cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat > cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat) then
    try
      cdsAbastecimentoMEDIAINDICADORUSO2.AsFloat := (cdsAbastecimentoPOSICAOATUALINDICADORUSO2.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO2.AsFloat) /  IfThen(cdsAbastecimentoQUANTIDADE.AsFloat > 0, cdsAbastecimentoQUANTIDADE.AsFloat, 1.0);
    except
      cdsAbastecimentoMEDIAINDICADORUSO2.AsFloat := 0;
    end;

  if (cdsAbastecimentoIDCRMINDICADORUSO3.AsInteger > 0) and (cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat > cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat) then
    try
      cdsAbastecimentoMEDIAINDICADORUSO3.AsFloat := (cdsAbastecimentoPOSICAOATUALINDICADORUSO3.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO3.AsFloat) /  IfThen(cdsAbastecimentoQUANTIDADE.AsFloat > 0, cdsAbastecimentoQUANTIDADE.AsFloat, 1.0);
    except
      cdsAbastecimentoMEDIAINDICADORUSO3.AsFloat := 0;
    end;

  if (cdsAbastecimentoIDCRMINDICADORUSO4.AsInteger > 0) and (cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat > cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat) then
    try
      cdsAbastecimentoMEDIAINDICADORUSO4.AsFloat := (cdsAbastecimentoPOSICAOATUALINDICADORUSO4.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO4.AsFloat) /  IfThen(cdsAbastecimentoQUANTIDADE.AsFloat > 0, cdsAbastecimentoQUANTIDADE.AsFloat, 1.0);
    except
      cdsAbastecimentoMEDIAINDICADORUSO4.AsFloat := 0;
    end;

  if (cdsAbastecimentoIDCRMINDICADORUSO5.AsInteger > 0) and (cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat > cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat) then
    try
      cdsAbastecimentoMEDIAINDICADORUSO5.AsFloat := (cdsAbastecimentoPOSICAOATUALINDICADORUSO5.AsFloat - cdsAbastecimentoPOSICAOINICIALINDICADORUSO5.AsFloat) /  IfThen(cdsAbastecimentoQUANTIDADE.AsFloat > 0, cdsAbastecimentoQUANTIDADE.AsFloat, 1.0);
    except
      cdsAbastecimentoMEDIAINDICADORUSO5.AsFloat := 0;
    end;
end;

procedure TdmAbastecimento.DataModuleCreate(Sender: TObject);
begin
  dmPrincipal.cdsParametros.Close;
  dmPrincipal.sqlParametros.Params[0].AsInteger := fGetColigada;
  dmPrincipal.cdsParametros.Open;

  CodUndControle := dmPrincipal.cdsParametros.FieldByName('CODUNDCONTROLEPNEU').AsString;
end;

procedure TdmAbastecimento.dspAbastecimentoGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMABASTECIMENTO';
end;

procedure TdmAbastecimento.dtsAbastecimentoDataChange(Sender: TObject;
  Field: TField);
begin
  if (frmCadAbastecimento <> nil) then
  begin
    if (cdsAbastecimento.State = dsInsert) {or (cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger = UltimoAbastecimentoObjeto(cdsAbastecimentoIDCRMOBJETO.AsInteger))} then
    begin
      //cdsAbastecimentoINDICADORFINAL.ReadOnly := False;
      frmCadAbastecimento.dbe_IDCRMINDICADORUSO1.ReadOnly        := False;
      frmCadAbastecimento.dbe_IDCRMINDICADORUSO2.ReadOnly        := False;
      frmCadAbastecimento.dbe_IDCRMINDICADORUSO3.ReadOnly        := False;
      frmCadAbastecimento.dbe_IDCRMINDICADORUSO4.ReadOnly        := False;
      frmCadAbastecimento.dbe_IDCRMINDICADORUSO5.ReadOnly        := False;
      frmCadAbastecimento.dbe_POSICAOATUALINDICADORUSO1.ReadOnly := False;
      frmCadAbastecimento.dbe_POSICAOATUALINDICADORUSO2.ReadOnly := False;
      frmCadAbastecimento.dbe_POSICAOATUALINDICADORUSO3.ReadOnly := False;
      frmCadAbastecimento.dbe_POSICAOATUALINDICADORUSO4.ReadOnly := False;
      frmCadAbastecimento.dbe_POSICAOATUALINDICADORUSO5.ReadOnly := False;
      frmCadAbastecimento.dbedt_IDCRMOBJETO.ReadOnly             := False;
      frmCadAbastecimento.dbedt_IDCRMCOMBUSTIVEL.ReadOnly        := False;
      frmCadAbastecimento.dbQtd.ReadOnly                         := False;
      frmCadAbastecimento.lbAviso.Visible                        := False;
    end
    else
    begin
      //cdsAbastecimentoINDICADORFINAL.ReadOnly := True;
      frmCadAbastecimento.dbe_IDCRMINDICADORUSO1.ReadOnly        := True;
      frmCadAbastecimento.dbe_IDCRMINDICADORUSO2.ReadOnly        := True;
      frmCadAbastecimento.dbe_IDCRMINDICADORUSO3.ReadOnly        := True;
      frmCadAbastecimento.dbe_IDCRMINDICADORUSO4.ReadOnly        := True;
      frmCadAbastecimento.dbe_IDCRMINDICADORUSO5.ReadOnly        := True;
      frmCadAbastecimento.dbe_POSICAOATUALINDICADORUSO1.ReadOnly := True;
      frmCadAbastecimento.dbe_POSICAOATUALINDICADORUSO2.ReadOnly := True;
      frmCadAbastecimento.dbe_POSICAOATUALINDICADORUSO3.ReadOnly := True;
      frmCadAbastecimento.dbe_POSICAOATUALINDICADORUSO4.ReadOnly := True;
      frmCadAbastecimento.dbe_POSICAOATUALINDICADORUSO5.ReadOnly := True;
      frmCadAbastecimento.dbedt_IDCRMOBJETO.ReadOnly             := True;
      frmCadAbastecimento.dbedt_IDCRMCOMBUSTIVEL.ReadOnly        := True;
      frmCadAbastecimento.dbQtd.ReadOnly                         := True;
      frmCadAbastecimento.lbAviso.Visible := frmCadAbastecimento.tsIndicadores.TabVisible;
    end;
  end;
end;

procedure TdmAbastecimento.dtsAbastecimentoStateChange(Sender: TObject);
begin
  if dtsAbastecimento.State = dsEdit then
    if (frmCadAbastecimento <> nil) then
      frmCadAbastecimento.PageControl1.ActivePageIndex := 1;
end;

function TdmAbastecimento.estornoEstoque(CodColigada, CodFilial, IdPrd: Integer;
  CodLoc: String; Quantidade: Real): Boolean;
var
  qry:TSQLQuery;
begin
  CriaQuery(qry);
  try
    try
      qry.SQL.Add(' UPDATE TPRDLOC SET SALDOFISICO2 = NVL(SALDOFISICO2,0) + ' + FormataFloatSQL(Quantidade));
      qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
      qry.SQL.Add('   AND CODFILIAL = ' + IntToStr(CodFilial));
      qry.SQL.Add('   AND CODLOC = ' + QuotedStr(CodLoc));
      qry.SQL.Add('   AND IDPRD = ' + IntToStr(IdPrd));
      pExec(qry.SQL.Text);
      result := true;
    except
      result := false;
    end;
  finally

  end;
end;

function TdmAbastecimento.ObterCustoMedio(CodColigada, CodFilial, IdPrd: integer; CodLoc:String): Real;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT NVL(CUSTOMEDIO,0) CUSTOMEDIO ' +
                           ' FROM TPRDLOC ' +
                           ' WHERE CODCOLIGADA = ' + IntToStr(CodColigada) +
                           '   AND CODFILIAL   = ' + IntToStr(CodFilial) +
                           '   AND CODLOC      = ' + QuotedStr(CodLoc) +
                           '   AND IDPRD       = ' + IntToStr(IdPrd);
    sqlAux1.Open;
    Result := sqlAux1.FieldByName('CUSTOMEDIO').AsFloat;
  end;
end;

function TdmAbastecimento.retornaSaldo(CodColigada, CodFilial, IdPrd: Integer;
  CodLoc: String): Real;
var
  qry:TSQLQuery;
begin
  CriaQuery(qry);
  try
    try
      qry.SQL.Add(' SELECT NVL(SUM(NVL(SALDOFISICO2,0)),0) SALDOFISICO2 ');
      qry.SQL.Add(' FROM TPRDLOC ');
      qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
      qry.SQL.Add('   AND CODFILIAL = ' + IntToStr(CodFilial));
      qry.SQL.Add('   AND CODLOC = ' + QuotedStr(CodLoc));
      qry.SQL.Add('   AND IDPRD = ' + IntToStr(IdPrd));
      qry.Open;
      result := qry.FieldByName('SALDOFISICO2').AsFloat;
    except
      result := 0.0;
    end;
  finally
    qry.Close;
    qry.Free;
  end;
end;

function TdmAbastecimento.UltimoAbastecimentoObjeto(IdObjeto: Integer): Integer;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT MAX(IDCRMABASTECIMENTO) IDCRMABASTECIMENTO FROM CRMABASTECIMENTO WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0))' +
                           '   AND IDCRMOBJETO = ' + IntToStr(IdObjeto);
    sqlAux1.Open;

    Result := sqlAux1.FieldByName('IDCRMABASTECIMENTO').AsInteger;
  end;
end;

end.
