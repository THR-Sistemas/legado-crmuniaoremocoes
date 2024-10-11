unit udmClasseOS;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmClasseOS = class(TDataModule)
    sqlClasseOS: TSQLDataSet;
    dspClasseOS: TDataSetProvider;
    cdsClasseOS: TClientDataSet;
    dtsClasseOS: TDataSource;
    sqlClasseOSCODCOLIGADA: TFMTBCDField;
    sqlClasseOSIDCRMCLASSEOS: TFMTBCDField;
    sqlClasseOSDESCRICAO: TWideStringField;
    sqlClasseOSTIPOCLASSE: TWideStringField;
    cdsClasseOSCODCOLIGADA: TFMTBCDField;
    cdsClasseOSIDCRMCLASSEOS: TFMTBCDField;
    cdsClasseOSDESCRICAO: TWideStringField;
    cdsClasseOSTIPOCLASSE: TWideStringField;
    sqlClasseOSWORKFLOWRH: TWideStringField;
    cdsClasseOSWORKFLOWRH: TWideStringField;
    sqlClasseOSWORKFLOWFINAN: TWideStringField;
    cdsClasseOSWORKFLOWFINAN: TWideStringField;
    sqlClasseOSDESCONTORH: TFMTBCDField;
    cdsClasseOSDESCONTORH: TFMTBCDField;
    procedure cdsClasseOSAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsClasseOSAfterInsert(DataSet: TDataSet);
    procedure cdsClasseOSBeforePost(DataSet: TDataSet);
    procedure dtsClasseOSStateChange(Sender: TObject);
    procedure cdsClasseOSNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmClasseOS: TdmClasseOS;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadClasseOS;

{$R *.dfm}

procedure TdmClasseOS.cdsClasseOSAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadClasseOS <> NIl then
    frmCadClasseOS.pRefresh;
end;

procedure TdmClasseOS.cdsClasseOSAfterInsert(DataSet: TDataSet);
begin
  cdsClasseOSCODCOLIGADA.Value := fGetColigada;
//  cdsClasseOSTIPOCLASSE.AsString := 'P';
end;

procedure TdmClasseOS.cdsClasseOSBeforePost(DataSet: TDataSet);
begin
  if (cdsClasseOS.FieldByName('IDCRMCLASSEOS').IsNull) then
    cdsClasseOS.FieldByName('IDCRMCLASSEOS').AsInteger := GeraCodigo('IDCRMCLASSEOS');
end;

procedure TdmClasseOS.cdsClasseOSNewRecord(DataSet: TDataSet);
begin
  cdsClasseOSDESCONTORH.AsInteger := 0;
end;

procedure TdmClasseOS.dtsClasseOSStateChange(Sender: TObject);
begin
  if dtsClasseOS.State = dsEdit then
    if (frmCadClasseOS <> nil) then
      frmCadClasseOS.PageControl1.ActivePageIndex := 1;
end;

end.
