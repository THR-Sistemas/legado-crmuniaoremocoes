unit udmManutencaoPreventiva;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmManutencaoPreventiva = class(TDataModule)
    dspManutencaoPreventiva: TDataSetProvider;
    cdsManutencaoPreventiva: TClientDataSet;
    sqlManutencaoPreventiva: TSQLDataSet;
    dtsManutencaoPreventiva: TDataSource;
    dspOrdemServico: TDataSetProvider;
    cdsOrdemServico: TClientDataSet;
    sqlOrdemServico: TSQLDataSet;
    dtsOrdemServico: TDataSource;
    sqlManutencaoPreventivaSITUACAO: TWideStringField;
    sqlManutencaoPreventivaIDCRMOBJETO: TFMTBCDField;
    sqlManutencaoPreventivaDESCRICAOOBJETO: TWideStringField;
    sqlManutencaoPreventivaPLACA: TWideStringField;
    sqlManutencaoPreventivaIDCRMMODELOOBJETO: TFMTBCDField;
    sqlManutencaoPreventivaDESCRICAOMODELOOBJETO: TWideStringField;
    sqlManutencaoPreventivaIDCRMTIPOOBJETO: TFMTBCDField;
    sqlManutencaoPreventivaDESCRICAOTIPOOBJETO: TWideStringField;
    sqlManutencaoPreventivaDESCRICAO: TWideStringField;
    sqlManutencaoPreventivaLIMITEPLANO: TFMTBCDField;
    sqlManutencaoPreventivaTOLERANCIA: TFMTBCDField;
    sqlManutencaoPreventivaIDCRMPLANOMANUTENCAO: TFMTBCDField;
    cdsManutencaoPreventivaSITUACAO: TWideStringField;
    cdsManutencaoPreventivaIDCRMOBJETO: TFMTBCDField;
    cdsManutencaoPreventivaDESCRICAOOBJETO: TWideStringField;
    cdsManutencaoPreventivaPLACA: TWideStringField;
    cdsManutencaoPreventivaIDCRMMODELOOBJETO: TFMTBCDField;
    cdsManutencaoPreventivaDESCRICAOMODELOOBJETO: TWideStringField;
    cdsManutencaoPreventivaIDCRMTIPOOBJETO: TFMTBCDField;
    cdsManutencaoPreventivaDESCRICAOTIPOOBJETO: TWideStringField;
    cdsManutencaoPreventivaDESCRICAO: TWideStringField;
    cdsManutencaoPreventivaLIMITEPLANO: TFMTBCDField;
    cdsManutencaoPreventivaTOLERANCIA: TFMTBCDField;
    cdsManutencaoPreventivaIDCRMPLANOMANUTENCAO: TFMTBCDField;
    sqlOrdemServicoCODCOLIGADA: TFMTBCDField;
    sqlOrdemServicoIDCRMORDEMSERVICO: TFMTBCDField;
    sqlOrdemServicoNUMEROS: TWideStringField;
    sqlOrdemServicoTIPO: TWideStringField;
    sqlOrdemServicoCLASSE: TWideStringField;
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
    sqlOrdemServicoNOMECLIENTE: TWideStringField;
    sqlOrdemServicoNOMEMAODEOBRA: TWideStringField;
    sqlOrdemServicoDESCRICAOOBJETO: TWideStringField;
    sqlOrdemServicoNOMEFILIAL: TWideStringField;
    sqlOrdemServicoNOMECENTROCUSTO: TWideStringField;
    cdsOrdemServicoCODCOLIGADA: TFMTBCDField;
    cdsOrdemServicoIDCRMORDEMSERVICO: TFMTBCDField;
    cdsOrdemServicoNUMEROS: TWideStringField;
    cdsOrdemServicoTIPO: TWideStringField;
    cdsOrdemServicoCLASSE: TWideStringField;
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
    cdsOrdemServicoNOMECLIENTE: TWideStringField;
    cdsOrdemServicoNOMEMAODEOBRA: TWideStringField;
    cdsOrdemServicoDESCRICAOOBJETO: TWideStringField;
    cdsOrdemServicoNOMEFILIAL: TWideStringField;
    cdsOrdemServicoNOMECENTROCUSTO: TWideStringField;
    sqlManutencaoPreventivaPOSICAOATUALINDICADORUSO: TFMTBCDField;
    cdsManutencaoPreventivaPOSICAOATUALINDICADORUSO: TFMTBCDField;
    sqlManutencaoPreventivaCODUND: TWideStringField;
    cdsManutencaoPreventivaCODUND: TWideStringField;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmManutencaoPreventiva: TdmManutencaoPreventiva;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmManutencaoPreventiva.DataModuleCreate(Sender: TObject);
begin
  cdsOrdemServico.Close;
  cdsOrdemServico.Open;
end;

end.
