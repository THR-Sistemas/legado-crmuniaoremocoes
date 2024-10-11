unit udmMaodeObra;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmMaodeObra = class(TDataModule)
    dspMaodeObra: TDataSetProvider;
    cdsMaodeObra: TClientDataSet;
    sqlMaodeObra: TSQLDataSet;
    dtsMaodeObra: TDataSource;
    dspFuncao: TDataSetProvider;
    cdsFuncao: TClientDataSet;
    sqlFuncao: TSQLDataSet;
    dtsFuncao: TDataSource;
    dspUsu: TDataSetProvider;
    cdsUsu: TClientDataSet;
    sqlUsu: TSQLDataSet;
    dtsUsu: TDataSource;
    sqlMaodeObraCODCOLIGADA: TFMTBCDField;
    sqlMaodeObraIDCRMMAODEOBRA: TFMTBCDField;
    sqlMaodeObraIDCRMFUNCAO: TFMTBCDField;
    sqlMaodeObraNOME: TWideStringField;
    sqlMaodeObraSALARIO: TFMTBCDField;
    sqlMaodeObraCUSTOHORA: TFMTBCDField;
    sqlMaodeObraATIVO: TWideStringField;
    sqlMaodeObraDATACRIACAO: TSQLTimeStampField;
    sqlMaodeObraUSUARIOCRIACAO: TWideStringField;
    sqlMaodeObraDATAALTERACAO: TSQLTimeStampField;
    sqlMaodeObraUSUARIOALTERACAO: TWideStringField;
    sqlMaodeObraCODIGO: TWideStringField;
    sqlMaodeObraCODUSUARIO: TWideStringField;
    cdsMaodeObraCODCOLIGADA: TFMTBCDField;
    cdsMaodeObraIDCRMMAODEOBRA: TFMTBCDField;
    cdsMaodeObraIDCRMFUNCAO: TFMTBCDField;
    cdsMaodeObraNOME: TWideStringField;
    cdsMaodeObraSALARIO: TFMTBCDField;
    cdsMaodeObraCUSTOHORA: TFMTBCDField;
    cdsMaodeObraATIVO: TWideStringField;
    cdsMaodeObraDATACRIACAO: TSQLTimeStampField;
    cdsMaodeObraUSUARIOCRIACAO: TWideStringField;
    cdsMaodeObraDATAALTERACAO: TSQLTimeStampField;
    cdsMaodeObraUSUARIOALTERACAO: TWideStringField;
    cdsMaodeObraCODIGO: TWideStringField;
    cdsMaodeObraCODUSUARIO: TWideStringField;
    sqlFuncaoIDCRMFUNCAO: TFMTBCDField;
    sqlFuncaoDESCRICAO: TWideStringField;
    cdsFuncaoIDCRMFUNCAO: TFMTBCDField;
    cdsFuncaoDESCRICAO: TWideStringField;
    sqlUsuIDCRMUSUARIO: TFMTBCDField;
    sqlUsuNOME: TWideStringField;
    sqlUsuUSERNAME: TWideStringField;
    sqlUsuSENHA: TWideStringField;
    sqlUsuEMAIL: TWideStringField;
    sqlUsuATIVO: TWideStringField;
    sqlUsuMASTERUSER: TWideStringField;
    sqlUsuTELEFONE: TWideStringField;
    sqlUsuCELULAR: TWideStringField;
    sqlUsuCODCOLIGADA: TFMTBCDField;
    sqlUsuCODPERFILRM: TWideStringField;
    sqlUsuCODUSUARIORM: TWideStringField;
    sqlUsuSERVIDORSMTP: TWideStringField;
    sqlUsuEMAILUSUARIO: TWideStringField;
    sqlUsuEMAILSENHA: TWideStringField;
    sqlUsuPORTA: TFMTBCDField;
    sqlUsuUTILIZAAUTENTICACAO: TFMTBCDField;
    sqlUsuMOSTRAINFOESTOQUE: TWideStringField;
    sqlUsuMOSTRAINDICADORPLANOVENC: TWideStringField;
    cdsUsuIDCRMUSUARIO: TFMTBCDField;
    cdsUsuNOME: TWideStringField;
    cdsUsuUSERNAME: TWideStringField;
    cdsUsuSENHA: TWideStringField;
    cdsUsuEMAIL: TWideStringField;
    cdsUsuATIVO: TWideStringField;
    cdsUsuMASTERUSER: TWideStringField;
    cdsUsuTELEFONE: TWideStringField;
    cdsUsuCELULAR: TWideStringField;
    cdsUsuCODCOLIGADA: TFMTBCDField;
    cdsUsuCODPERFILRM: TWideStringField;
    cdsUsuCODUSUARIORM: TWideStringField;
    cdsUsuSERVIDORSMTP: TWideStringField;
    cdsUsuEMAILUSUARIO: TWideStringField;
    cdsUsuEMAILSENHA: TWideStringField;
    cdsUsuPORTA: TFMTBCDField;
    cdsUsuUTILIZAAUTENTICACAO: TFMTBCDField;
    cdsUsuMOSTRAINFOESTOQUE: TWideStringField;
    cdsUsuMOSTRAINDICADORPLANOVENC: TWideStringField;
    sqlMaodeObraCODVEN: TWideStringField;
    cdsMaodeObraCODVEN: TWideStringField;
    sqlMaodeObraSOLICITANTE: TWideStringField;
    cdsMaodeObraSOLICITANTE: TWideStringField;
    procedure cdsMaodeObraBeforePost(DataSet: TDataSet);
    procedure cdsMaodeObraAfterInsert(DataSet: TDataSet);
    procedure dtsMaodeObraStateChange(Sender: TObject);
    procedure cdsMaodeObraAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure DataModuleCreate(Sender: TObject);
    procedure dtsMaodeObraDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMaodeObra: TdmMaodeObra;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadMaodeObra;

{$R *.dfm}

procedure TdmMaodeObra.cdsMaodeObraAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadMaodeObra <> NIl then
    frmCadMaodeObra.pRefresh;
end;

procedure TdmMaodeObra.cdsMaodeObraAfterInsert(DataSet: TDataSet);
begin
  cdsMaodeObraCODCOLIGADA.Value := 0;
  cdsMaodeObraATIVO.Value := 'S';
  cdsMaodeObraSALARIO.Value := 0;
  cdsMaodeObraCUSTOHORA.Value := 0;
  cdsMaodeObraDATACRIACAO.AsDateTime := Now;
  cdsMaodeObraUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmMaodeObra.cdsMaodeObraBeforePost(DataSet: TDataSet);
begin
  if (cdsMaodeObra.FieldByName('IDCRMMAODEOBRA').IsNull) then
    cdsMaodeObra.FieldByName('IDCRMMAODEOBRA').AsInteger := GeraCodigo('IDCRMMAODEOBRA');

  cdsMaodeObraDATAALTERACAO.AsDateTime := Now;
  cdsMaodeObraUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmMaodeObra.DataModuleCreate(Sender: TObject);
begin
  cdsFuncao.Close;
  sqlFuncao.Params[0].AsInteger := fGetColigada;
  cdsFuncao.Open;

  cdsUsu.Close;
  sqlUsu.Params[0].AsInteger := 0;
  cdsUsu.Open;
end;

procedure TdmMaodeObra.dtsMaodeObraDataChange(Sender: TObject; Field: TField);
begin
  cdsUsu.Close;
  sqlUsu.Params[0].AsInteger := cdsMaodeObraIDCRMMAODEOBRA.AsInteger;
  cdsUsu.Open;
end;

procedure TdmMaodeObra.dtsMaodeObraStateChange(Sender: TObject);
begin
  if dtsMaodeObra.State = dsEdit then
    if (frmCadMaodeObra <> nil) then
      frmCadMaodeObra.PageControl1.ActivePageIndex := 1;
end;

end.
