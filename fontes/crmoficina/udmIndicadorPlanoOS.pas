unit udmIndicadorPlanoOS;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.Provider, Datasnap.DBClient, Dialogs;

type
  TdmIndicadorPlanoOS = class(TDataModule)
    sqlIndicadorPlanoOS: TSQLDataSet;
    dspIndicadorPlanoOS: TDataSetProvider;
    cdsIndicadorPlanoOS: TClientDataSet;
    dtsIndicadorPlanoOS: TDataSource;
    sqlIndicadorPlanoOSGERAOS: TFMTBCDField;
    sqlIndicadorPlanoOSIDCRMOBJETO: TFMTBCDField;
    sqlIndicadorPlanoOSDESCRICAO: TWideStringField;
    sqlIndicadorPlanoOSPLACA: TWideStringField;
    sqlIndicadorPlanoOSIDCRMPLANOMANUTENCAO: TFMTBCDField;
    sqlIndicadorPlanoOSDESCRICAOPLANO: TWideStringField;
    sqlIndicadorPlanoOSCODUND: TWideStringField;
    sqlIndicadorPlanoOSPOSICAOATUALINDICADORUSO: TFMTBCDField;
    sqlIndicadorPlanoOSPOSICAOLIMITE: TFMTBCDField;
    sqlIndicadorPlanoOSPOSICAOTOLERANCIA: TFMTBCDField;
    sqlIndicadorPlanoOSIDCRMOBJETOINDICADORUSO: TFMTBCDField;
    sqlIndicadorPlanoOSCODCOLIGADA: TFMTBCDField;
    cdsIndicadorPlanoOSGERAOS: TFMTBCDField;
    cdsIndicadorPlanoOSIDCRMOBJETO: TFMTBCDField;
    cdsIndicadorPlanoOSDESCRICAO: TWideStringField;
    cdsIndicadorPlanoOSPLACA: TWideStringField;
    cdsIndicadorPlanoOSIDCRMPLANOMANUTENCAO: TFMTBCDField;
    cdsIndicadorPlanoOSDESCRICAOPLANO: TWideStringField;
    cdsIndicadorPlanoOSCODUND: TWideStringField;
    cdsIndicadorPlanoOSPOSICAOATUALINDICADORUSO: TFMTBCDField;
    cdsIndicadorPlanoOSPOSICAOLIMITE: TFMTBCDField;
    cdsIndicadorPlanoOSPOSICAOTOLERANCIA: TFMTBCDField;
    cdsIndicadorPlanoOSIDCRMOBJETOINDICADORUSO: TFMTBCDField;
    cdsIndicadorPlanoOSCODCOLIGADA: TFMTBCDField;
    procedure cdsIndicadorPlanoOSReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure dspIndicadorPlanoOSGetTableName(Sender: TObject;
      DataSet: TDataSet; var TableName: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmIndicadorPlanoOS: TdmIndicadorPlanoOS;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal;

{$R *.dfm}

procedure TdmIndicadorPlanoOS.cdsIndicadorPlanoOSReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmIndicadorPlanoOS.dspIndicadorPlanoOSGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMOBJETOINDICADORUSO';
end;

end.
