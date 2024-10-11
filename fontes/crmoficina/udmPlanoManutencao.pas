unit udmPlanoManutencao;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmPlanoManutencao = class(TDataModule)
    dspPlanoManutencao: TDataSetProvider;
    cdsPlanoManutencao: TClientDataSet;
    sqlPlanoManutencao: TSQLDataSet;
    dtsPlanoManutencao: TDataSource;
    dspTipoObjeto: TDataSetProvider;
    cdsTipoObjeto: TClientDataSet;
    sqlTipoObjeto: TSQLDataSet;
    dtsTipoObjeto: TDataSource;
    dspModeloObjeto: TDataSetProvider;
    cdsModeloObjeto: TClientDataSet;
    sqlModeloObjeto: TSQLDataSet;
    dtsModeloObjeto: TDataSource;
    dspPlanoProduto: TDataSetProvider;
    cdsPlanoProduto: TClientDataSet;
    sqlPlanoProduto: TSQLDataSet;
    dtsPlanoProduto: TDataSource;
    dspFilial: TDataSetProvider;
    cdsFilial: TClientDataSet;
    sqlFilial: TSQLDataSet;
    dtsFilial: TDataSource;
    sqlAux1: TSQLDataSet;
    sqlAux2: TSQLDataSet;
    sqlPlanoManutencaoCODCOLIGADA: TFMTBCDField;
    sqlPlanoManutencaoIDCRMPLANOMANUTENCAO: TFMTBCDField;
    sqlPlanoManutencaoDESCRICAO: TWideStringField;
    sqlPlanoManutencaoIDCRMTIPOOBJETO: TFMTBCDField;
    sqlPlanoManutencaoIDCRMMODELOOBJETO: TFMTBCDField;
    sqlPlanoManutencaoATIVO: TWideStringField;
    sqlPlanoManutencaoDATACRIACAO: TSQLTimeStampField;
    sqlPlanoManutencaoUSUARIOCRIACAO: TWideStringField;
    sqlPlanoManutencaoDATAALTERACAO: TSQLTimeStampField;
    sqlPlanoManutencaoUSUARIOALTERACAO: TWideStringField;
    sqlPlanoManutencaoLIMITEPLANO: TFMTBCDField;
    sqlPlanoManutencaoTOLERANCIA: TFMTBCDField;
    sqlPlanoManutencaoOBSERVACAO: TWideStringField;
    sqlPlanoManutencaoCODUND: TWideStringField;
    sqlPlanoManutencaoDESCRICAOUNIDADE: TWideStringField;
    sqlPlanoManutencaoMODELOBJETO: TWideStringField;
    sqlPlanoManutencaoTIPOOBJETO: TWideStringField;
    cdsPlanoManutencaoCODCOLIGADA: TFMTBCDField;
    cdsPlanoManutencaoIDCRMPLANOMANUTENCAO: TFMTBCDField;
    cdsPlanoManutencaoDESCRICAO: TWideStringField;
    cdsPlanoManutencaoIDCRMTIPOOBJETO: TFMTBCDField;
    cdsPlanoManutencaoIDCRMMODELOOBJETO: TFMTBCDField;
    cdsPlanoManutencaoATIVO: TWideStringField;
    cdsPlanoManutencaoDATACRIACAO: TSQLTimeStampField;
    cdsPlanoManutencaoUSUARIOCRIACAO: TWideStringField;
    cdsPlanoManutencaoDATAALTERACAO: TSQLTimeStampField;
    cdsPlanoManutencaoUSUARIOALTERACAO: TWideStringField;
    cdsPlanoManutencaoLIMITEPLANO: TFMTBCDField;
    cdsPlanoManutencaoTOLERANCIA: TFMTBCDField;
    cdsPlanoManutencaoOBSERVACAO: TWideStringField;
    cdsPlanoManutencaoCODUND: TWideStringField;
    cdsPlanoManutencaoDESCRICAOUNIDADE: TWideStringField;
    cdsPlanoManutencaoMODELOBJETO: TWideStringField;
    cdsPlanoManutencaoTIPOOBJETO: TWideStringField;
    sqlTipoObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    sqlTipoObjetoDESCRICAO: TWideStringField;
    cdsTipoObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    cdsTipoObjetoDESCRICAO: TWideStringField;
    sqlModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    sqlModeloObjetoDESCRICAO: TWideStringField;
    cdsModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    cdsModeloObjetoDESCRICAO: TWideStringField;
    sqlPlanoProdutoCODCOLIGADA: TFMTBCDField;
    sqlPlanoProdutoIDCRMPLANOMANUTENCAOPRODUTO: TFMTBCDField;
    sqlPlanoProdutoIDCRMPLANOMANUTENCAO: TFMTBCDField;
    sqlPlanoProdutoCODUND: TWideStringField;
    sqlPlanoProdutoIDPRD: TFMTBCDField;
    sqlPlanoProdutoQUANTIDADE: TFMTBCDField;
    sqlPlanoProdutoDATACRIACAO: TSQLTimeStampField;
    sqlPlanoProdutoUSUARIOCRIACAO: TWideStringField;
    sqlPlanoProdutoDATAALTERACAO: TSQLTimeStampField;
    sqlPlanoProdutoUSUARIOALTERACAO: TWideStringField;
    sqlPlanoProdutoCODLOC: TWideStringField;
    sqlPlanoProdutoCODIGOPRD: TWideStringField;
    sqlPlanoProdutoTIPOPRD: TWideStringField;
    sqlPlanoProdutoDESCRICAO: TWideStringField;
    sqlPlanoProdutoDESCRICAOUND: TWideStringField;
    sqlPlanoProdutoNOMELOCALESTOQUE: TWideStringField;
    cdsPlanoProdutoCODCOLIGADA: TFMTBCDField;
    cdsPlanoProdutoIDCRMPLANOMANUTENCAOPRODUTO: TFMTBCDField;
    cdsPlanoProdutoIDCRMPLANOMANUTENCAO: TFMTBCDField;
    cdsPlanoProdutoCODUND: TWideStringField;
    cdsPlanoProdutoIDPRD: TFMTBCDField;
    cdsPlanoProdutoQUANTIDADE: TFMTBCDField;
    cdsPlanoProdutoDATACRIACAO: TSQLTimeStampField;
    cdsPlanoProdutoUSUARIOCRIACAO: TWideStringField;
    cdsPlanoProdutoDATAALTERACAO: TSQLTimeStampField;
    cdsPlanoProdutoUSUARIOALTERACAO: TWideStringField;
    cdsPlanoProdutoCODLOC: TWideStringField;
    cdsPlanoProdutoCODIGOPRD: TWideStringField;
    cdsPlanoProdutoTIPOPRD: TWideStringField;
    cdsPlanoProdutoDESCRICAO: TWideStringField;
    cdsPlanoProdutoDESCRICAOUND: TWideStringField;
    cdsPlanoProdutoNOMELOCALESTOQUE: TWideStringField;
    sqlFilialCODFILIAL: TFMTBCDField;
    sqlFilialNOMEFANTASIA: TWideStringField;
    cdsFilialCODFILIAL: TFMTBCDField;
    cdsFilialNOMEFANTASIA: TWideStringField;
    sqlPlanoManutencaoCODFILIAL: TFMTBCDField;
    cdsPlanoManutencaoCODFILIAL: TFMTBCDField;
    procedure cdsPlanoManutencaoBeforePost(DataSet: TDataSet);
    procedure cdsPlanoManutencaoAfterInsert(DataSet: TDataSet);
    procedure dtsPlanoManutencaoStateChange(Sender: TObject);
    procedure cdsPlanoManutencaoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure DataModuleCreate(Sender: TObject);
    procedure dtsPlanoManutencaoDataChange(Sender: TObject; Field: TField);
    procedure cdsPlanoProdutoAfterInsert(DataSet: TDataSet);
    procedure cdsPlanoProdutoBeforePost(DataSet: TDataSet);
    procedure dtsPlanoProdutoStateChange(Sender: TObject);
    procedure ClonaPlanoManutencao(IdPlanoOrigem: Integer; Tipo: String; CampoDestino: String);
  private
    { Private declarations }
  public
    { Public declarations }
    function existeProduto(CodColigada,IdPlano,IdProduto,IdItemPlano:Integer):Boolean;
  end;

var
  dmPlanoManutencao: TdmPlanoManutencao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadPlanoManutencao, untCadPlanoManutencaoProduto,
  udmPrincipal;

{$R *.dfm}

procedure TdmPlanoManutencao.cdsPlanoManutencaoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadPlanoManutencao <> NIl then
    frmCadPlanoManutencao.pRefresh;
end;

procedure TdmPlanoManutencao.cdsPlanoManutencaoAfterInsert(DataSet: TDataSet);
begin
  cdsPlanoManutencaoCODCOLIGADA.Value := fGetColigada;
  cdsPlanoManutencaoATIVO.AsString := 'S';
  cdsPlanoManutencaoDATACRIACAO.AsDateTime := Now;
  cdsPlanoManutencaoUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmPlanoManutencao.cdsPlanoManutencaoBeforePost(DataSet: TDataSet);
begin
  if (cdsPlanoManutencao.FieldByName('IDCRMPLANOMANUTENCAO').IsNull) then
    cdsPlanoManutencao.FieldByName('IDCRMPLANOMANUTENCAO').AsInteger := GeraCodigo('IDCRMPLANOMANUTENCAO');

  cdsPlanoManutencaoDATAALTERACAO.AsDateTime := Now;
  cdsPlanoManutencaoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmPlanoManutencao.cdsPlanoProdutoAfterInsert(DataSet: TDataSet);
begin
  cdsPlanoProdutoCODCOLIGADA.Value := fGetColigada;
  cdsPlanoProdutoIDCRMPLANOMANUTENCAO.Value := cdsPlanoManutencaoIDCRMPLANOMANUTENCAO.AsInteger;
  cdsPlanoProdutoDATACRIACAO.AsDateTime := Now;
  cdsPlanoProdutoUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmPlanoManutencao.cdsPlanoProdutoBeforePost(DataSet: TDataSet);
begin
  if (cdsPlanoProduto.FieldByName('IDCRMPLANOMANUTENCAOPRODUTO').IsNull) then
    cdsPlanoProduto.FieldByName('IDCRMPLANOMANUTENCAOPRODUTO').AsInteger := GeraCodigo('IDCRMPLANOMANUTENCAOPRODUTO');

  cdsPlanoProdutoDATAALTERACAO.AsDateTime := Now;
  cdsPlanoProdutoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmPlanoManutencao.ClonaPlanoManutencao(IdPlanoOrigem: Integer; Tipo,
  CampoDestino: String);
var IdNovoPlano : Integer;
begin
  sqlAux1.Close;
  IdNovoPlano := GeraCodigo('IDCRMPLANOMANUTENCAO');

  if Tipo = 'FILIAL' then
    sqlAux1.CommandText := ' INSERT INTO CRMPLANOMANUTENCAO(CODCOLIGADA, ' +
                           '                                IDCRMPLANOMANUTENCAO, ' +
                           '                                DESCRICAO, ' +
                           '                                IDCRMTIPOOBJETO, ' +
                           '                                IDCRMMODELOOBJETO, ' +
                           '                                ATIVO, ' +
                           '                                DATACRIACAO, ' +
                           '                                USUARIOCRIACAO, ' +
                           '                                DATAALTERACAO, ' +
                           '                                USUARIOALTERACAO, ' +
                           '                                LIMITEPLANO, ' +
                           '                                TOLERANCIA, ' +
                           '                                OBSERVACAO, ' +
                           '                                CODFILIAL, ' +
                           '                                CODUND) ' +
                           '                                SELECT CODCOLIGADA, ' +
                                                                   IntToStr(IdNovoPlano) + ', ' +
                           '                                       DESCRICAO, ' +
                           '                                       IDCRMTIPOOBJETO, ' +
                           '                                       IDCRMMODELOOBJETO, ' +
                           '                                       ''S'', ' +
                                                                   'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                                   QuotedStr(fGetNomeUsuario) + ', ' +
                                                                   'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                                   QuotedStr(fGetNomeUsuario) + ', ' +
                           '                                       LIMITEPLANO, ' +
                           '                                       TOLERANCIA, ' +
                           '                                       OBSERVACAO, ' +
                                                                   CampoDestino + ', ' +
                           '                                       CODUND ' +
                           '                                  FROM CRMPLANOMANUTENCAO ' +
                           '                                 WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
                           '                                   AND IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlanoOrigem)
  else if Tipo = 'TIPO' then
    sqlAux1.CommandText := ' INSERT INTO CRMPLANOMANUTENCAO(CODCOLIGADA, ' +
                           '                                IDCRMPLANOMANUTENCAO, ' +
                           '                                DESCRICAO, ' +
                           '                                IDCRMTIPOOBJETO, ' +
                           '                                IDCRMMODELOOBJETO, ' +
                           '                                ATIVO, ' +
                           '                                DATACRIACAO, ' +
                           '                                USUARIOCRIACAO, ' +
                           '                                DATAALTERACAO, ' +
                           '                                USUARIOALTERACAO, ' +
                           '                                LIMITEPLANO, ' +
                           '                                TOLERANCIA, ' +
                           '                                OBSERVACAO, ' +
                           '                                CODFILIAL, ' +
                           '                                CODUND) ' +
                           '                                SELECT CODCOLIGADA, ' +
                                                                   IntToStr(IdNovoPlano) + ', ' +
                           '                                       DESCRICAO, ' +
                                                                   CampoDestino + ', ' +
                           '                                       IDCRMMODELOOBJETO, ' +
                           '                                       ''S'', ' +
                                                                   'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                                   QuotedStr(fGetNomeUsuario) + ', ' +
                                                                   'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                                   QuotedStr(fGetNomeUsuario) + ', ' +
                           '                                       LIMITEPLANO, ' +
                           '                                       TOLERANCIA, ' +
                           '                                       OBSERVACAO, ' +
                           '                                       CODFILIAL, ' +
                           '                                       CODUND ' +
                           '                                  FROM CRMPLANOMANUTENCAO ' +
                           '                                 WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
                           '                                   AND IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlanoOrigem)
  else if Tipo = 'MODELO' then
    sqlAux1.CommandText := ' INSERT INTO CRMPLANOMANUTENCAO(CODCOLIGADA, ' +
                           '                                IDCRMPLANOMANUTENCAO, ' +
                           '                                DESCRICAO, ' +
                           '                                IDCRMTIPOOBJETO, ' +
                           '                                IDCRMMODELOOBJETO, ' +
                           '                                ATIVO, ' +
                           '                                DATACRIACAO, ' +
                           '                                USUARIOCRIACAO, ' +
                           '                                DATAALTERACAO, ' +
                           '                                USUARIOALTERACAO, ' +
                           '                                LIMITEPLANO, ' +
                           '                                TOLERANCIA, ' +
                           '                                OBSERVACAO, ' +
                           '                                CODFILIAL, ' +
                           '                                CODUND) ' +
                           '                                SELECT CODCOLIGADA, ' +
                                                                   IntToStr(IdNovoPlano) + ', ' +
                           '                                       DESCRICAO, ' +
                           '                                       IDCRMTIPOOBJETO, ' +
                                                                   CampoDestino + ', ' +
                           '                                       ''S'', ' +
                                                                   'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                                   QuotedStr(fGetNomeUsuario) + ', ' +
                                                                   'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                                   QuotedStr(fGetNomeUsuario) + ', ' +
                           '                                       LIMITEPLANO, ' +
                           '                                       TOLERANCIA, ' +
                           '                                       OBSERVACAO, ' +
                           '                                       CODFILIAL, ' +
                           '                                       CODUND ' +
                           '                                  FROM CRMPLANOMANUTENCAO ' +
                           '                                 WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
                           '                                   AND IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlanoOrigem);

  //sqlAux1.ExecSQL;
  pExec(sqlAux1.CommandText);

  sqlAux1.Close;
  sqlAux1.CommandText := 'SELECT A.*, B.CODFILIAL FROM CRMPLANOMANUTENCAOPRODUTO A, CRMPLANOMANUTENCAO B WHERE ((A.CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (A.CODCOLIGADA = 0)) AND ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) AND A.IDCRMPLANOMANUTENCAO = B.IDCRMPLANOMANUTENCAO AND A.IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlanoOrigem);
  sqlAux1.Open;

  while not sqlAux1.Eof do
  begin
    sqlAux2.Close;
    sqlAux2.CommandText := 'INSERT INTO CRMPLANOMANUTENCAOPRODUTO(CODCOLIGADA, ' +
                           '                                      IDCRMPLANOMANUTENCAOPRODUTO, ' +
                           '                                      IDCRMPLANOMANUTENCAO, ' +
                           '                                      CODUND, ' +
                           '                                      IDPRD, ' +
                           '                                      QUANTIDADE, ' +
                           '                                      DATACRIACAO, ' +
                           '                                      USUARIOCRIACAO, ' +
                           '                                      DATAALTERACAO, ' +
                           '                                      USUARIOALTERACAO, ' +
                           '                                      CODLOC) ' +
                           '                                      SELECT CODCOLIGADA, ' +
                                                                         IntToStr(GeraCodigo('IDCRMPLANOMANUTENCAOPRODUTO')) + ', ' +
                                                                         IntToStr(IdNovoPlano) + ', ' +
                           '                                             CODUND, ' +
                           '                                             IDPRD, ' +
                           '                                             QUANTIDADE, ' +
                                                                         'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                                         QuotedStr(fGetNomeUsuario) + ', ' +
                                                                         'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                                                         QuotedStr(fGetNomeUsuario) + ', ' +
                           '                                             (SELECT CODLOC FROM TLOC WHERE CODCOLIGADA = ' + sqlAux1.FieldByName('CODCOLIGADA').AsString + ' AND CODFILIAL = ' + sqlAux1.FieldByName('CODFILIAL').AsString + ') ' +
                           '                                        FROM CRMPLANOMANUTENCAOPRODUTO ' +
                           '                                       WHERE ((CODCOLIGADA = ' + sqlAux1.FieldByName('CODCOLIGADA').AsString + ') OR (CODCOLIGADA = 0)) '+
                           '                                         AND IDCRMPLANOMANUTENCAOPRODUTO = ' + sqlAux1.FieldByName('IDCRMPLANOMANUTENCAOPRODUTO').AsString;
    //sqlAux2.ExecSQL;
    pExec(sqlAux2.CommandText);
    sqlAux1.Next;
  end;
end;

procedure TdmPlanoManutencao.DataModuleCreate(Sender: TObject);
begin
  cdsFilial.Close;
  sqlFilial.Params[0].AsInteger := fGetColigada;
  cdsFilial.Open;

  cdsTipoObjeto.Close;
  sqlTipoObjeto.Params[0].AsInteger := fGetColigada;
  cdsTipoObjeto.Open;

  cdsModeloObjeto.Close;
  sqlModeloObjeto.Params[0].AsInteger := fGetColigada;
  cdsModeloObjeto.Open;
end;

procedure TdmPlanoManutencao.dtsPlanoManutencaoDataChange(Sender: TObject;
  Field: TField);
begin
  cdsPlanoProduto.Close;
  sqlPlanoProduto.Params[0].AsInteger := fGetColigada;
  sqlPlanoProduto.Params[1].AsInteger := cdsPlanoManutencaoIDCRMPLANOMANUTENCAO.AsInteger;
  cdsPlanoProduto.Open;
end;

procedure TdmPlanoManutencao.dtsPlanoManutencaoStateChange(Sender: TObject);
begin
  if dtsPlanoManutencao.State = dsEdit then
    if (frmCadPlanoManutencao <> nil) then
      frmCadPlanoManutencao.PageControl1.ActivePageIndex := 1;
end;

procedure TdmPlanoManutencao.dtsPlanoProdutoStateChange(Sender: TObject);
begin
//  if dtsPlanoProduto.State = dsEdit then
//    if (frmCadPlanoManutencaoProduto <> nil) then
//      frmCadPlanoManutencaoProduto.PageControl1.ActivePageIndex := 1;
end;

function TdmPlanoManutencao.existeProduto(CodColigada, IdPlano, IdProduto,
  IdItemPlano: Integer): Boolean;
var
  qry:TSQLQuery;
begin
  result := false;
  CriaQuery(qry);
  try
    qry.SQL.Add(' SELECT COUNT(*) EXISTE ');
    qry.SQL.Add(' FROM CRMPLANOMANUTENCAOPRODUTO ');
    qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
    qry.SQL.Add('   AND IDCRMPLANOMANUTENCAO = ' + IntToStr(IdPlano));
    qry.SQL.Add('   AND IDPRD = ' + IntToStr(IdProduto));
    qry.SQL.Add('   AND IDCRMPLANOMANUTENCAOPRODUTO <> ' + IntToStr(IdItemPlano));
    qry.Open;
    result := (qry.FieldByName('EXISTE').AsInteger > 0);
  finally
    qry.Close;
    qry.Free;
  end;
end;

end.
