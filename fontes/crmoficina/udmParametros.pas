unit udmParametros;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.SqlExpr, Data.DB,
  Datasnap.DBClient, Datasnap.Provider, SimpleDS,Dialogs;

type
  TdmParametros = class(TDataModule)
    dsParametros: TDataSource;
    dspParametros: TDataSetProvider;
    cdsParametros: TClientDataSet;
    sqlParametros: TSQLDataSet;
    dsTTMV: TDataSource;
    dspTTMV: TDataSetProvider;
    cdsTTMV: TClientDataSet;
    sqlTTMV: TSQLDataSet;
    dtsTUND: TDataSource;
    dspTUND: TDataSetProvider;
    cdsTUND: TClientDataSet;
    sqlTUND: TSQLDataSet;
    sqlTUNDCODUND: TWideStringField;
    sqlTUNDDESCRICAO: TWideStringField;
    cdsTUNDCODUND: TWideStringField;
    cdsTUNDDESCRICAO: TWideStringField;
    sqlTTMVCODTMV: TWideStringField;
    sqlTTMVNOME: TWideStringField;
    cdsTTMVCODTMV: TWideStringField;
    cdsTTMVNOME: TWideStringField;
    sqlClasseOS: TSQLDataSet;
    dspClasseOS: TDataSetProvider;
    cdsClasseOS: TClientDataSet;
    dtsClasseOS: TDataSource;
    cdsClasseOSIDCRMCLASSEOS: TFMTBCDField;
    cdsClasseOSDESCRICAO: TWideStringField;
    procedure cdsParametrosNewRecord(DataSet: TDataSet);
    procedure cdsParametrosAfterPost(DataSet: TDataSet);
    procedure cdsParametrosSENHALIBERACAOGetText(Sender: TField;
      var Text: string; DisplayText: Boolean);
    procedure cdsParametrosSENHAUSUARIOBANCOGetText(Sender: TField;
      var Text: string; DisplayText: Boolean);
    procedure cdsParametrosSENHAUSUARIOBANCOSetText(Sender: TField;
      const Text: string);
    procedure cdsParametrosSENHALIBERACAOSetText(Sender: TField;
      const Text: string);
    procedure cdsParametrosReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsParametrosFTPPASSWORDGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
    procedure cdsParametrosFTPPASSWORDSetText(Sender: TField;
      const Text: string);
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsParametrosAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmParametros: TdmParametros;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}
uses untFuncoes, udmPrincipal;

procedure TdmParametros.cdsParametrosAfterOpen(DataSet: TDataSet);
begin
  cdsParametros.FieldByName('WFHORARIOENVIO').EditMask := '!99:99;1;_';
end;

procedure TdmParametros.cdsParametrosAfterPost(DataSet: TDataSet);
begin
  cdsParametros.ApplyUpdates(0);
end;

procedure TdmParametros.cdsParametrosFTPPASSWORDGetText(Sender: TField;
  var Text: string; DisplayText: Boolean);
begin
  Text := DeCripto(Sender.AsString);
end;

procedure TdmParametros.cdsParametrosFTPPASSWORDSetText(Sender: TField;
  const Text: string);
begin
   Sender.AsString := Cripto(Text);
end;

procedure TdmParametros.cdsParametrosNewRecord(DataSet: TDataSet);
begin
  cdsParametros.fieldbyname('CODCOLIGADA').Value := fgetColigada;
  cdsParametros.fieldbyname('ENTERCOMOTAB').Value := 0;
  cdsParametros.fieldbyname('USARFILTROANTES').Value := 0;
end;

procedure TdmParametros.cdsParametrosReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  showmessage(E.Message);
end;

procedure TdmParametros.cdsParametrosSENHALIBERACAOGetText(Sender: TField;
  var Text: string; DisplayText: Boolean);
begin
   Text := DeCripto(Sender.AsString);
end;

procedure TdmParametros.cdsParametrosSENHALIBERACAOSetText(Sender: TField;
  const Text: string);
begin
  Sender.AsString := Cripto(Text);
end;

procedure TdmParametros.cdsParametrosSENHAUSUARIOBANCOGetText(Sender: TField;
  var Text: string; DisplayText: Boolean);
begin
   Text := DeCripto(Sender.AsString);
end;

procedure TdmParametros.cdsParametrosSENHAUSUARIOBANCOSetText(Sender: TField;
  const Text: string);
begin
  Sender.AsString := Cripto(Text);
end;

procedure TdmParametros.DataModuleCreate(Sender: TObject);
begin
  cdsTTMV.Close;
  sqlTTMV.CommandText := ' SELECT CODTMV, NOME FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' ORDER BY CODTMV ';
  cdsTTMV.Open;

  cdsClasseOS.Close;
  cdsClasseOS.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
  cdsClasseOS.Open;
end;

end.
