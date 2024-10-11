unit udmMan;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider, Forms, Messages, Windows;

type
  TdmMan = class(TDataModule)
    dspMan: TDataSetProvider;
    cdsMan: TClientDataSet;
    sqlMan: TSQLDataSet;
    dtsMan: TDataSource;
    sqlManCODCOLIGADA: TFMTBCDField;
    sqlManIDCRMMAN: TFMTBCDField;
    sqlManNUMCONTRATO: TFMTBCDField;
    sqlManDATAINICIALPRIMEIRO: TSQLTimeStampField;
    sqlManDATAFINALPRIMEIRO: TSQLTimeStampField;
    sqlManDATAINICIALSEGUNDO: TSQLTimeStampField;
    sqlManDATAFINALSEGUNDO: TSQLTimeStampField;
    cdsManCODCOLIGADA: TFMTBCDField;
    cdsManIDCRMMAN: TFMTBCDField;
    cdsManNUMCONTRATO: TFMTBCDField;
    cdsManDATAINICIALPRIMEIRO: TSQLTimeStampField;
    cdsManDATAFINALPRIMEIRO: TSQLTimeStampField;
    cdsManDATAINICIALSEGUNDO: TSQLTimeStampField;
    cdsManDATAFINALSEGUNDO: TSQLTimeStampField;
    sqlManObjeto: TSQLDataSet;
    sqlManObjetoCODCOLIGADA: TFMTBCDField;
    sqlManObjetoIDCRMMANOBJETO: TFMTBCDField;
    sqlManObjetoIDCRMMAN: TFMTBCDField;
    sqlManObjetoIDCRMOBJETO: TFMTBCDField;
    sqlManObjetoKMPRIMEIRO: TFMTBCDField;
    sqlManObjetoKMSEGUNDO: TFMTBCDField;
    sqlManObjetoKMDIFERENCA: TFMTBCDField;
    sqlManObjetoVALORCOEFICIENTE: TFMTBCDField;
    dspManObjeto: TDataSetProvider;
    cdsManObjeto: TClientDataSet;
    cdsManObjetoCODCOLIGADA: TFMTBCDField;
    cdsManObjetoIDCRMMANOBJETO: TFMTBCDField;
    cdsManObjetoIDCRMMAN: TFMTBCDField;
    cdsManObjetoIDCRMOBJETO: TFMTBCDField;
    cdsManObjetoKMPRIMEIRO: TFMTBCDField;
    cdsManObjetoKMSEGUNDO: TFMTBCDField;
    cdsManObjetoKMDIFERENCA: TFMTBCDField;
    cdsManObjetoVALORCOEFICIENTE: TFMTBCDField;
    dtsManObjeto: TDataSource;
    sqlManObjetoDESCRICAOOBJETO: TWideStringField;
    cdsManObjetoDESCRICAOOBJETO: TWideStringField;
    sqlManObjetoPREFIXO: TWideStringField;
    cdsManObjetoPREFIXO: TWideStringField;
    sqlManObjetoPLACA: TWideStringField;
    cdsManObjetoPLACA: TWideStringField;
    sqlManObjetoCOEFICIENTE: TFMTBCDField;
    cdsManObjetoCOEFICIENTE: TFMTBCDField;
    sqlManObjetoCODCCUSTO: TWideStringField;
    sqlManObjetoCODFILIAL: TFMTBCDField;
    cdsManObjetoCODCCUSTO: TWideStringField;
    cdsManObjetoCODFILIAL: TFMTBCDField;
    procedure cdsManBeforePost(DataSet: TDataSet);
    procedure cdsManAfterInsert(DataSet: TDataSet);
    procedure dtsManStateChange(Sender: TObject);
    procedure cdsManAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure dtsManDataChange(Sender: TObject; Field: TField);
    procedure cdsManObjetoAfterInsert(DataSet: TDataSet);
    procedure cdsManObjetoBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMan: TdmMan;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadMan;

{$R *.dfm}

procedure TdmMan.cdsManAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadMan <> NIl then
    frmCadMan.pRefresh;
end;

procedure TdmMan.cdsManAfterInsert(DataSet: TDataSet);
begin
  cdsManCODCOLIGADA.Value := fGetColigada;
end;

procedure TdmMan.cdsManBeforePost(DataSet: TDataSet);
begin
  if (cdsMan.FieldByName('IDCRMMAN').IsNull) then
    cdsMan.FieldByName('IDCRMMAN').AsInteger := GeraCodigo('IDCRMMAN');
end;

procedure TdmMan.cdsManObjetoAfterInsert(DataSet: TDataSet);
begin
  cdsManObjetoCODCOLIGADA.AsInteger := cdsManCODCOLIGADA.AsInteger;
  cdsManObjetoIDCRMMAN.AsInteger := cdsManIDCRMMAN.AsInteger;
end;

procedure TdmMan.cdsManObjetoBeforePost(DataSet: TDataSet);
begin
  if (cdsManObjeto.FieldByName('IDCRMMANOBJETO').IsNull) then
    cdsmanObjeto.FieldByName('IDCRMMANOBJETO').AsInteger := GeraCodigo('IDCRMMANOBJETO');
end;

procedure TdmMan.dtsManDataChange(Sender: TObject; Field: TField);
begin
  cdsManObjeto.Close;
  sqlManObjeto.Params[0].AsInteger := cdsManCODCOLIGADA.AsInteger;
  sqlManObjeto.Params[1].AsInteger := cdsManIDCRMMAN.AsInteger;
  cdsManObjeto.Open;
end;

procedure TdmMan.dtsManStateChange(Sender: TObject);
begin
  if dtsMan.State = dsEdit then
    if (frmCadMan <> nil) then
      frmCadMan.PageControl1.ActivePageIndex := 1;
end;

end.
