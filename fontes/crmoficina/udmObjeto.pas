unit udmObjeto;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider, ComCtrls, Windows, Forms, Vcl.ImgList,
  Vcl.Controls;

type
  TdmObjeto = class(TDataModule)
    dspObjeto: TDataSetProvider;
    cdsObjeto: TClientDataSet;
    sqlObjeto: TSQLDataSet;
    dtsObjeto: TDataSource;
    dspTipoObjeto: TDataSetProvider;
    cdsTipoObjeto: TClientDataSet;
    sqlTipoObjeto: TSQLDataSet;
    dtsTipoObjeto: TDataSource;
    dspModeloObjeto: TDataSetProvider;
    cdsModeloObjeto: TClientDataSet;
    sqlModeloObjeto: TSQLDataSet;
    dtsModeloObjeto: TDataSource;
    dspObjetoCheck: TDataSetProvider;
    cdsObjetoCheck: TClientDataSet;
    sqlObjetoCheck: TSQLDataSet;
    dtsObjetoCheck: TDataSource;
    dspFabricante: TDataSetProvider;
    cdsFabricante: TClientDataSet;
    sqlFabricante: TSQLDataSet;
    dtsFabricante: TDataSource;
    dspFilial: TDataSetProvider;
    cdsFilial: TClientDataSet;
    sqlFilial: TSQLDataSet;
    dtsFilial: TDataSource;
    sqlNivel1: TSQLDataSet;
    sqlNivel2: TSQLDataSet;
    sqlNivel3: TSQLDataSet;
    sqlNivel4: TSQLDataSet;
    sqlNivel5: TSQLDataSet;
    sqlNivel6: TSQLDataSet;
    ImageList1: TImageList;
    sqlObjetoIndicadorUso: TSQLDataSet;
    dspObjetoIndicadorUso: TDataSetProvider;
    cdsObjetoIndicadorUso: TClientDataSet;
    dtsObjetoIndicadorUso: TDataSource;
    dspPesquisaObjeto: TDataSetProvider;
    cdsPesquisaObjeto: TClientDataSet;
    dtsPesquisaObjeto: TDataSource;
    sqlPesquisaObjeto: TSQLQuery;
    sqlObjetoCODCOLIGADA: TFMTBCDField;
    sqlObjetoIDCRMOBJETO: TFMTBCDField;
    sqlObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    sqlObjetoDESCRICAO: TWideStringField;
    sqlObjetoATIVO: TWideStringField;
    sqlObjetoDATACRIACAO: TSQLTimeStampField;
    sqlObjetoUSUARIOCRIACAO: TWideStringField;
    sqlObjetoDATAALTERACAO: TSQLTimeStampField;
    sqlObjetoUSUARIOALTERACAO: TWideStringField;
    sqlObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    sqlObjetoNUMEROFROTA: TWideStringField;
    sqlObjetoPREFIXO: TWideStringField;
    sqlObjetoPLACA: TWideStringField;
    sqlObjetoCODFAB: TWideStringField;
    sqlObjetoESTADOCONSERVACAO: TWideStringField;
    sqlObjetoTRANSMISSAO: TWideStringField;
    sqlObjetoDIFERENCIAL: TWideStringField;
    sqlObjetoANOFABRICACAO: TWideStringField;
    sqlObjetoANOMODELO: TWideStringField;
    sqlObjetoDATACOMPRA: TSQLTimeStampField;
    sqlObjetoDATAVENDA: TSQLTimeStampField;
    sqlObjetoVALORCOMPRA: TFMTBCDField;
    sqlObjetoVALORVENDA: TFMTBCDField;
    sqlObjetoKMINICIAL: TFMTBCDField;
    sqlObjetoMEDIDAPNEU: TWideStringField;
    sqlObjetoTIPOCARROCERIA: TWideStringField;
    sqlObjetoPOTENCIAMOTOR: TWideStringField;
    sqlObjetoMARCAMOTOR: TWideStringField;
    sqlObjetoMODELOMOTOR: TWideStringField;
    sqlObjetoRENAVAM: TWideStringField;
    sqlObjetoCHASSI: TWideStringField;
    sqlObjetoMEDIACONSUMO: TFMTBCDField;
    sqlObjetoMARGEMERROCONSUMO: TFMTBCDField;
    sqlObjetoCHAPA: TWideStringField;
    sqlObjetoOBSERVACAO: TMemoField;
    sqlObjetoCODFILIAL: TFMTBCDField;
    sqlObjetoINDICADOR: TFMTBCDField;
    sqlObjetoIDCRMOBJETOPAI: TFMTBCDField;
    sqlObjetoCODCCUSTO: TWideStringField;
    sqlObjetoCODUNDPNEU: TWideStringField;
    sqlObjetoDESCRICAOTIPOOBJETO: TWideStringField;
    sqlObjetoNOMECHAPA: TWideStringField;
    sqlObjetoDESCRICAOPAI: TWideStringField;
    sqlObjetoDESCRICAOCCUSTO: TWideStringField;
    sqlObjetoDESCRICAOUNIDADE: TWideStringField;
    cdsObjetoCODCOLIGADA: TFMTBCDField;
    cdsObjetoIDCRMOBJETO: TFMTBCDField;
    cdsObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    cdsObjetoDESCRICAO: TWideStringField;
    cdsObjetoATIVO: TWideStringField;
    cdsObjetoDATACRIACAO: TSQLTimeStampField;
    cdsObjetoUSUARIOCRIACAO: TWideStringField;
    cdsObjetoDATAALTERACAO: TSQLTimeStampField;
    cdsObjetoUSUARIOALTERACAO: TWideStringField;
    cdsObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    cdsObjetoNUMEROFROTA: TWideStringField;
    cdsObjetoPREFIXO: TWideStringField;
    cdsObjetoPLACA: TWideStringField;
    cdsObjetoCODFAB: TWideStringField;
    cdsObjetoESTADOCONSERVACAO: TWideStringField;
    cdsObjetoTRANSMISSAO: TWideStringField;
    cdsObjetoDIFERENCIAL: TWideStringField;
    cdsObjetoANOFABRICACAO: TWideStringField;
    cdsObjetoANOMODELO: TWideStringField;
    cdsObjetoDATACOMPRA: TSQLTimeStampField;
    cdsObjetoDATAVENDA: TSQLTimeStampField;
    cdsObjetoVALORCOMPRA: TFMTBCDField;
    cdsObjetoVALORVENDA: TFMTBCDField;
    cdsObjetoKMINICIAL: TFMTBCDField;
    cdsObjetoMEDIDAPNEU: TWideStringField;
    cdsObjetoTIPOCARROCERIA: TWideStringField;
    cdsObjetoPOTENCIAMOTOR: TWideStringField;
    cdsObjetoMARCAMOTOR: TWideStringField;
    cdsObjetoMODELOMOTOR: TWideStringField;
    cdsObjetoRENAVAM: TWideStringField;
    cdsObjetoCHASSI: TWideStringField;
    cdsObjetoMEDIACONSUMO: TFMTBCDField;
    cdsObjetoMARGEMERROCONSUMO: TFMTBCDField;
    cdsObjetoCHAPA: TWideStringField;
    cdsObjetoOBSERVACAO: TMemoField;
    cdsObjetoCODFILIAL: TFMTBCDField;
    cdsObjetoINDICADOR: TFMTBCDField;
    cdsObjetoIDCRMOBJETOPAI: TFMTBCDField;
    cdsObjetoCODCCUSTO: TWideStringField;
    cdsObjetoCODUNDPNEU: TWideStringField;
    cdsObjetoDESCRICAOTIPOOBJETO: TWideStringField;
    cdsObjetoNOMECHAPA: TWideStringField;
    cdsObjetoDESCRICAOPAI: TWideStringField;
    cdsObjetoDESCRICAOCCUSTO: TWideStringField;
    cdsObjetoDESCRICAOUNIDADE: TWideStringField;
    sqlTipoObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    sqlTipoObjetoDESCRICAO: TWideStringField;
    cdsTipoObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    cdsTipoObjetoDESCRICAO: TWideStringField;
    sqlModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    sqlModeloObjetoDESCRICAO: TWideStringField;
    cdsModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    cdsModeloObjetoDESCRICAO: TWideStringField;
    sqlObjetoCheckCODCOLIGADA: TFMTBCDField;
    sqlObjetoCheckIDCRMOBJETOCHECKLIST: TFMTBCDField;
    sqlObjetoCheckIDCRMOBJETO: TFMTBCDField;
    sqlObjetoCheckDESCRICAO: TWideStringField;
    sqlObjetoCheckDATACRIACAO: TSQLTimeStampField;
    sqlObjetoCheckUSUARIOCRIACAO: TWideStringField;
    sqlObjetoCheckDATAALTERACAO: TSQLTimeStampField;
    sqlObjetoCheckUSUARIOALTERACAO: TWideStringField;
    cdsObjetoCheckCODCOLIGADA: TFMTBCDField;
    cdsObjetoCheckIDCRMOBJETOCHECKLIST: TFMTBCDField;
    cdsObjetoCheckIDCRMOBJETO: TFMTBCDField;
    cdsObjetoCheckDESCRICAO: TWideStringField;
    cdsObjetoCheckDATACRIACAO: TSQLTimeStampField;
    cdsObjetoCheckUSUARIOCRIACAO: TWideStringField;
    cdsObjetoCheckDATAALTERACAO: TSQLTimeStampField;
    cdsObjetoCheckUSUARIOALTERACAO: TWideStringField;
    sqlFabricanteCODFAB: TWideStringField;
    sqlFabricanteNOME: TWideStringField;
    cdsFabricanteCODFAB: TWideStringField;
    cdsFabricanteNOME: TWideStringField;
    sqlFilialCODFILIAL: TFMTBCDField;
    sqlFilialNOMEFANTASIA: TWideStringField;
    cdsFilialCODFILIAL: TFMTBCDField;
    cdsFilialNOMEFANTASIA: TWideStringField;
    sqlObjetoIndicadorUsoIDCRMOBJETOINDICADORUSO: TFMTBCDField;
    sqlObjetoIndicadorUsoCODCOLIGADA: TFMTBCDField;
    sqlObjetoIndicadorUsoIDCRMOBJETO: TFMTBCDField;
    sqlObjetoIndicadorUsoIDCRMINDICADORUSO: TFMTBCDField;
    sqlObjetoIndicadorUsoDESCRICAO: TWideStringField;
    sqlObjetoIndicadorUsoATIVO: TWideStringField;
    sqlObjetoIndicadorUsoUSUARIOCRIACAO: TWideStringField;
    sqlObjetoIndicadorUsoDATACRIACAO: TSQLTimeStampField;
    sqlObjetoIndicadorUsoUSUARIOALTERACAO: TWideStringField;
    sqlObjetoIndicadorUsoDATAALTERACAO: TSQLTimeStampField;
    sqlObjetoIndicadorUsoPOSICAOATUALINDICADORUSO: TFMTBCDField;
    sqlObjetoIndicadorUsoDESCRICAOOBJETO: TWideStringField;
    sqlObjetoIndicadorUsoDESCRICAOINDICADOR: TWideStringField;
    sqlObjetoIndicadorUsoCODUND: TWideStringField;
    cdsObjetoIndicadorUsoIDCRMOBJETOINDICADORUSO: TFMTBCDField;
    cdsObjetoIndicadorUsoCODCOLIGADA: TFMTBCDField;
    cdsObjetoIndicadorUsoIDCRMOBJETO: TFMTBCDField;
    cdsObjetoIndicadorUsoIDCRMINDICADORUSO: TFMTBCDField;
    cdsObjetoIndicadorUsoDESCRICAO: TWideStringField;
    cdsObjetoIndicadorUsoATIVO: TWideStringField;
    cdsObjetoIndicadorUsoUSUARIOCRIACAO: TWideStringField;
    cdsObjetoIndicadorUsoDATACRIACAO: TSQLTimeStampField;
    cdsObjetoIndicadorUsoUSUARIOALTERACAO: TWideStringField;
    cdsObjetoIndicadorUsoDATAALTERACAO: TSQLTimeStampField;
    cdsObjetoIndicadorUsoPOSICAOATUALINDICADORUSO: TFMTBCDField;
    cdsObjetoIndicadorUsoDESCRICAOOBJETO: TWideStringField;
    cdsObjetoIndicadorUsoDESCRICAOINDICADOR: TWideStringField;
    cdsObjetoIndicadorUsoCODUND: TWideStringField;
    sqlPesquisaObjetoIDCRMOBJETO: TFMTBCDField;
    sqlPesquisaObjetoDESCRICAO: TWideStringField;
    sqlPesquisaObjetoCODCCUSTO: TWideStringField;
    sqlPesquisaObjetoNUMEROFROTA: TWideStringField;
    sqlPesquisaObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    sqlPesquisaObjetoDESCRICAOTIPO: TWideStringField;
    sqlPesquisaObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    sqlPesquisaObjetoDESCRICAOMODELO: TWideStringField;
    sqlPesquisaObjetoCODFAB: TWideStringField;
    sqlPesquisaObjetoNOME: TWideStringField;
    cdsPesquisaObjetoIDCRMOBJETO: TFMTBCDField;
    cdsPesquisaObjetoDESCRICAO: TWideStringField;
    cdsPesquisaObjetoCODCCUSTO: TWideStringField;
    cdsPesquisaObjetoNUMEROFROTA: TWideStringField;
    cdsPesquisaObjetoIDCRMTIPOOBJETO: TFMTBCDField;
    cdsPesquisaObjetoDESCRICAOTIPO: TWideStringField;
    cdsPesquisaObjetoIDCRMMODELOOBJETO: TFMTBCDField;
    cdsPesquisaObjetoDESCRICAOMODELO: TWideStringField;
    cdsPesquisaObjetoCODFAB: TWideStringField;
    cdsPesquisaObjetoNOME: TWideStringField;
    sqlAnexos: TSQLDataSet;
    sqlAnexosCODCOLIGADA: TFMTBCDField;
    sqlAnexosIDCRMOBJETO: TFMTBCDField;
    sqlAnexosIDCRMANEXO: TFMTBCDField;
    sqlAnexosCAMINHO: TWideStringField;
    sqlAnexosUSUARIOANEXO: TWideStringField;
    sqlAnexosDATAANEXO: TSQLTimeStampField;
    dspAnexos: TDataSetProvider;
    cdsAnexos: TClientDataSet;
    cdsAnexosCODCOLIGADA: TFMTBCDField;
    cdsAnexosIDCRMOBJETO: TFMTBCDField;
    cdsAnexosIDCRMANEXO: TFMTBCDField;
    cdsAnexosCAMINHO: TWideStringField;
    cdsAnexosUSUARIOANEXO: TWideStringField;
    cdsAnexosDATAANEXO: TSQLTimeStampField;
    dtsAnexos: TDataSource;
    cdsAnexosSEQ: TAggregateField;
    qryHistPrefixo: TSQLQuery;
    qryHistPrefixoCODCOLIGADA: TFMTBCDField;
    qryHistPrefixoIDCRMOBJETO: TFMTBCDField;
    qryHistPrefixoIDHISTORICO: TFMTBCDField;
    qryHistPrefixoPREFIXO: TWideStringField;
    qryHistPrefixoUSUARIO: TWideStringField;
    qryHistPrefixoDATACADASTRO: TSQLTimeStampField;
    dtsHistPrefixo: TDataSource;
    qryHistPrefixoCODFILIAL: TFMTBCDField;
    qryHistPrefixoCODCCUSTO: TWideStringField;
    qryHistPrefixoNOME: TWideStringField;
    qryHistPrefixoNOMEFANTASIA: TWideStringField;
    procedure cdsObjetoBeforePost(DataSet: TDataSet);
    procedure cdsObjetoAfterInsert(DataSet: TDataSet);
    procedure dtsObjetoStateChange(Sender: TObject);
    procedure cdsObjetoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure DataModuleCreate(Sender: TObject);
    procedure dtsObjetoDataChange(Sender: TObject; Field: TField);
    procedure cdsObjetoCheckAfterInsert(DataSet: TDataSet);
    procedure cdsObjetoCheckBeforePost(DataSet: TDataSet);
    procedure CarregaEstruturaHierarquia(IdObjeto: Integer);
    procedure cdsObjetoIndicadorUsoBeforePost(DataSet: TDataSet);
    procedure cdsObjetoIndicadorUsoAfterInsert(DataSet: TDataSet);
    procedure cdsAnexosAfterInsert(DataSet: TDataSet);
    procedure cdsObjetoReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure dspObjetoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
  private
    { Private declarations }
  public
    { Public declarations }
    NoSelecao : TTreeNode;
    procedure InativarObjetoIndicador(CodColigada,IdObjeto,IdObjetoIndicador:integer);
    function ExisteIndicadorObjeto(CodColigada,IdObjeto,IdIndicador,IdObjetoIndicador:integer):boolean;
    function LimiteIndicadoresObjeto(CodColigada,IdObjeto:integer):boolean;
  end;

var
  dmObjeto: TdmObjeto;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadObjeto, udmPrincipal;

{$R *.dfm}

procedure TdmObjeto.CarregaEstruturaHierarquia(IdObjeto: Integer);
  function ProcuraPai(IdObjeto: Integer): Integer;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDCRMOBJETO, IDCRMOBJETOPAI FROM CRMOBJETO WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) +
                             ') OR (CODCOLIGADA = 0)) AND IDCRMOBJETO = ' + IntToStr(IdObjeto);
      sqlAux1.Open;

      if sqlAux1.FieldByName('IDCRMOBJETOPAI').AsInteger = 0 then
        Result := sqlAux1.FieldByName('IDCRMOBJETO').AsInteger
      else
        Result := ProcuraPai(sqlAux1.FieldByName('IDCRMOBJETOPAI').AsInteger);
    end;
  end;

  function RetornaDescricaoObjeto(IdObjeto: Integer): String;
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT * FROM CRMOBJETO WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) +
                             ') OR (CODCOLIGADA = 0)) AND IDCRMOBJETO = ' + IntToStr(IdObjeto);
      sqlAux1.Open;

      Result := 'Descrição - ' + sqlAux1.FieldByName('DESCRICAO').AsString + '       ' +
                'Placa - ' + sqlAux1.FieldByName('PLACA').AsString  + '       ' +
                'Nº Frota - ' + sqlAux1.FieldByName('NUMEROFROTA').AsString;
    end;
  end;

var NoPai, NoNivel1, NoNivel2, NoNivel3, NoNivel4, NoNivel5, NoNivel6 : TTreeNode;
    IdPai : Integer;
begin
  if frmCadObjeto <> Nil then
    with frmCadObjeto do
    begin
      tvHierarquia.Items.Clear;

      if cdsObjetoIDCRMOBJETOPAI.AsInteger = 0 then
        IdPai := cdsObjetoIDCRMOBJETO.AsInteger
      else
        IdPai := ProcuraPai(cdsObjetoIDCRMOBJETO.AsInteger);

      NoPai := tvHierarquia.Items.Add(Nil, RetornaDescricaoObjeto(IdPai));
      NoSelecao := NoPai;

      { NIVEL 1 }
      sqlNivel1.Close;
      sqlNivel1.CommandText := ' SELECT * FROM CRMOBJETO WHERE IDCRMOBJETOPAI = ' + IntToStr(IdPai);
      sqlNivel1.Open;

      while not sqlNivel1.Eof do
      begin
        NoNivel1 := tvHierarquia.Items.AddChild(NoPai, RetornaDescricaoObjeto(sqlNivel1.FieldByName('IDCRMOBJETO').AsInteger));

        if cdsObjetoIDCRMOBJETO.AsInteger = sqlNivel1.FieldByName('IDCRMOBJETO').AsInteger then
          NoSelecao := NoNivel1;

        { NIVEL 2 }
        sqlNivel2.Close;
        sqlNivel2.CommandText := ' SELECT * FROM CRMOBJETO WHERE IDCRMOBJETOPAI = ' + IntToStr(sqlNivel1.FieldByName('IDCRMOBJETO').AsInteger);
        sqlNivel2.Open;

        while not sqlNivel2.Eof do
        begin
          NoNivel2 := tvHierarquia.Items.AddChild(NoNivel1, RetornaDescricaoObjeto(sqlNivel2.FieldByName('IDCRMOBJETO').AsInteger));

          if cdsObjetoIDCRMOBJETO.AsInteger = sqlNivel2.FieldByName('IDCRMOBJETO').AsInteger then
            NoSelecao := NoNivel2;

          { NIVEL 3 }
          sqlNivel3.Close;
          sqlNivel3.CommandText := ' SELECT * FROM CRMOBJETO WHERE IDCRMOBJETOPAI = ' + IntToStr(sqlNivel2.FieldByName('IDCRMOBJETO').AsInteger);
          sqlNivel3.Open;

          while not sqlNivel3.Eof do
          begin
            NoNivel3 := tvHierarquia.Items.AddChild(NoNivel2, RetornaDescricaoObjeto(sqlNivel3.FieldByName('IDCRMOBJETO').AsInteger));

            if cdsObjetoIDCRMOBJETO.AsInteger = sqlNivel3.FieldByName('IDCRMOBJETO').AsInteger then
              NoSelecao := NoNivel3;

            { NIVEL 4 }
            sqlNivel4.Close;
            sqlNivel4.CommandText := ' SELECT * FROM CRMOBJETO WHERE IDCRMOBJETOPAI = ' + IntToStr(sqlNivel3.FieldByName('IDCRMOBJETO').AsInteger);
            sqlNivel4.Open;

            while not sqlNivel4.Eof do
            begin
              NoNivel4 := tvHierarquia.Items.AddChild(NoNivel3, RetornaDescricaoObjeto(sqlNivel4.FieldByName('IDCRMOBJETO').AsInteger));

              if cdsObjetoIDCRMOBJETO.AsInteger = sqlNivel4.FieldByName('IDCRMOBJETO').AsInteger then
                NoSelecao := NoNivel4;

              { NIVEL 5 }
              sqlNivel5.Close;
              sqlNivel5.CommandText := ' SELECT * FROM CRMOBJETO WHERE IDCRMOBJETOPAI = ' + IntToStr(sqlNivel4.FieldByName('IDCRMOBJETO').AsInteger);
              sqlNivel5.Open;

              while not sqlNivel5.Eof do
              begin
                NoNivel5 := tvHierarquia.Items.AddChild(NoNivel4, RetornaDescricaoObjeto(sqlNivel5.FieldByName('IDCRMOBJETO').AsInteger));

                if cdsObjetoIDCRMOBJETO.AsInteger = sqlNivel5.FieldByName('IDCRMOBJETO').AsInteger then
                  NoSelecao := NoNivel5;

                { NIVEL 6 }
                sqlNivel6.Close;
                sqlNivel6.CommandText := ' SELECT * FROM CRMOBJETO WHERE IDCRMOBJETOPAI = ' + IntToStr(sqlNivel5.FieldByName('IDCRMOBJETO').AsInteger);
                sqlNivel6.Open;

                while not sqlNivel6.Eof do
                begin
                  NoNivel6 := tvHierarquia.Items.AddChild(NoNivel5, RetornaDescricaoObjeto(sqlNivel6.FieldByName('IDCRMOBJETO').AsInteger));

                  if cdsObjetoIDCRMOBJETO.AsInteger = sqlNivel6.FieldByName('IDCRMOBJETO').AsInteger then
                    NoSelecao := NoNivel6;

                  sqlNivel6.Next;
                end;

                sqlNivel5.Next;
              end;

              sqlNivel4.Next;
            end;

            sqlNivel3.Next;
          end;

          sqlNivel2.Next;
        end;

        sqlNivel1.Next;
      end;

      tvHierarquia.FullExpand;
      tvHierarquia.Selected := NoSelecao;
    end;
end;

procedure TdmObjeto.cdsAnexosAfterInsert(DataSet: TDataSet);
begin
  cdsAnexosCODCOLIGADA.AsInteger := fGetColigada;
  cdsAnexosIDCRMOBJETO.AsInteger := cdsObjetoIDCRMOBJETO.AsInteger;
end;

procedure TdmObjeto.cdsObjetoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadObjeto <> NIl then
    frmCadObjeto.pRefresh;
end;

procedure TdmObjeto.cdsObjetoAfterInsert(DataSet: TDataSet);
begin
  cdsObjetoCODCOLIGADA.Value := fGetColigada;
  cdsObjetoATIVO.Value := 'S';
  cdsObjetoDATACRIACAO.AsDateTime := Now;
  cdsObjetoUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmObjeto.cdsObjetoBeforePost(DataSet: TDataSet);
begin
  if (cdsObjeto.FieldByName('IDCRMOBJETO').IsNull) then
    cdsObjeto.FieldByName('IDCRMOBJETO').AsInteger := GeraCodigo('IDCRMOBJETO');

  cdsObjetoDATAALTERACAO.AsDateTime := Now;
  cdsObjetoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmObjeto.cdsObjetoCheckAfterInsert(DataSet: TDataSet);
begin
  cdsObjetoCheckCODCOLIGADA.Value := fGetColigada;
  cdsObjetoCheckIDCRMOBJETO.Value := cdsObjetoIDCRMOBJETO.AsInteger;
  cdsObjetoCheckDATACRIACAO.AsDateTime := Now;
  cdsObjetoCheckUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmObjeto.cdsObjetoCheckBeforePost(DataSet: TDataSet);
begin
  if (cdsObjetoCheck.FieldByName('IDCRMOBJETOCHECKLIST').IsNull) then
    cdsObjetoCheck.FieldByName('IDCRMOBJETOCHECKLIST').AsInteger := GeraCodigo('IDCRMOBJETOCHECKLIST');

  cdsObjetoCheckDATAALTERACAO.AsDateTime := Now;
  cdsObjetoCheckUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmObjeto.cdsObjetoIndicadorUsoAfterInsert(DataSet: TDataSet);
begin
  cdsObjetoIndicadorUsoCODCOLIGADA.AsInteger := cdsObjetoCODCOLIGADA.AsInteger;
  cdsObjetoIndicadorUsoIDCRMOBJETO.AsInteger := cdsObjetoIDCRMOBJETO.AsInteger;
  cdsObjetoIndicadorUsoDESCRICAOOBJETO.AsString := cdsObjetoDESCRICAO.AsString;
  cdsObjetoIndicadorUsoAtivo.AsString := 'S';
  cdsObjetoIndicadorUsoDATACRIACAO.AsDateTime := Now;
  cdsObjetoIndicadorUsoUSUARIOCRIACAO.AsString := fGetNomeUsuario;
  cdsObjetoIndicadorUsoPOSICAOATUALINDICADORUSO.AsFloat := 0;
end;

procedure TdmObjeto.cdsObjetoIndicadorUsoBeforePost(DataSet: TDataSet);
begin
  if (cdsObjetoIndicadorUso.FieldByName('IDCRMOBJETOINDICADORUSO').IsNull) then
    cdsObjetoIndicadorUso.FieldByName('IDCRMOBJETOINDICADORUSO').AsInteger := GeraCodigo('IDCRMOBJETOINDICADORUSO', cdsObjetoIndicadorUsoCODCOLIGADA.AsInteger);

  cdsObjetoIndicadorUsoDATAALTERACAO.AsDateTime := Now;
  cdsObjetoIndicadorUsoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmObjeto.cdsObjetoReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  Application.MessageBox(PChar(e.Message), 'CRMi', MB_ICONWARNING);
end;

procedure TdmObjeto.DataModuleCreate(Sender: TObject);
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

  cdsFabricante.Close;
  sqlFabricante.Params[0].AsInteger := fGetColigada;
  cdsFabricante.Open;
end;

procedure TdmObjeto.dspObjetoGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'CRMOBJETO';
end;

procedure TdmObjeto.dtsObjetoDataChange(Sender: TObject; Field: TField);
begin
  cdsObjetoCheck.Close;
  sqlObjetoCheck.Params[0].AsInteger := fGetColigada;
  sqlObjetoCheck.Params[1].AsInteger := cdsObjetoIDCRMOBJETO.AsInteger;
  cdsObjetoCheck.Open;
  cdsObjetoIndicadorUso.Close;
  sqlObjetoIndicadorUso.Params[0].AsInteger := fGetColigada;
  sqlObjetoIndicadorUso.Params[1].AsInteger := cdsObjetoIDCRMOBJETO.AsInteger;
  cdsObjetoIndicadorUso.Open;
end;

procedure TdmObjeto.dtsObjetoStateChange(Sender: TObject);
begin
  if dtsObjeto.State = dsEdit then
      if (frmCadObjeto <> nil) then
      frmCadObjeto.PageControl1.ActivePageIndex := 1;
end;

function TdmObjeto.ExisteIndicadorObjeto(CodColigada, IdObjeto,
  IdIndicador, IdObjetoIndicador: integer): boolean;
var
  qry:TSQLQuery;
begin
  CriaQuery(qry);
  try
    try
      qry.SQL.Add(' SELECT COUNT(*) QTDE FROM CRMOBJETOINDICADORUSO           ');
      qry.SQL.Add(' WHERE CODCOLIGADA = :CODCOLIGADA                          ');
      qry.SQL.Add('   AND IDCRMOBJETO = :IDCRMOBJETO                          ');
      qry.SQL.Add('   AND IDCRMINDICADORUSO = :IDCRMINDICADORUSO              ');
      qry.SQL.Add('   AND IDCRMOBJETOINDICADORUSO <> :IDCRMOBJETOINDICADORUSO ');
      qry.ParamByName('CODCOLIGADA').AsInteger := CodColigada;
      qry.ParamByName('IDCRMOBJETO').AsInteger := IdObjeto;
      qry.ParamByName('IDCRMINDICADORUSO').AsInteger := IdIndicador;
      qry.ParamByName('IDCRMOBJETOINDICADORUSO').AsInteger := IdObjetoIndicador;
      qry.Open;
      result := qry.FieldByName('QTDE').AsInteger > 0;
    except
      result := false;
    end;
  finally
    qry.Close;
    qry.Free;
  end;
end;

procedure TdmObjeto.InativarObjetoIndicador(CodColigada, IdObjeto, IdObjetoIndicador: integer);
var
  qry:TSQLQuery;
  txt: string;
begin
  CriaQuery(qry);
  try
    
    txt := ' DECLARE VARCODUND VARCHAR(5); ' +
           ' BEGIN ' +
           '     SELECT B.CODUND INTO VARCODUND ' +
           '     FROM CRMOBJETOINDICADORUSO A ' +
           '     INNER JOIN CRMINDICADORUSO B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMINDICADORUSO = A.IDCRMINDICADORUSO ' +
           '     WHERE A.CODCOLIGADA = ' + IntToStr(CodColigada) +
           '       AND A.IDCRMOBJETO = ' + IntToStr(IdObjeto)  +
           '       AND A.IDCRMOBJETOINDICADORUSO = ' + IntToStr(IdObjetoIndicador) + ';' +
           '                                                   ' +
           '     UPDATE CRMOBJETOINDICADORUSO SET ATIVO = ''N'' ' +
           '     WHERE CODCOLIGADA = ' + IntToStr(CodColigada) +
           '       AND IDCRMOBJETO = ' + IntToStr(IdObjeto) +
           '       AND VARCODUND = (SELECT CODUND FROM CRMINDICADORUSO WHERE (CRMINDICADORUSO.CODCOLIGADA = CRMOBJETOINDICADORUSO.CODCOLIGADA AND CRMINDICADORUSO.IDCRMINDICADORUSO = CRMOBJETOINDICADORUSO.IDCRMINDICADORUSO) AND (rownum = 1)) ' +
           '       AND IDCRMOBJETOINDICADORUSO <> ' + IntToStr(IdObjetoIndicador) + ';' +
           ' END; ';
           pExec(txt);


  finally
    qry.Close;
    qry.Free;
  end;
end;

function TdmObjeto.LimiteIndicadoresObjeto(CodColigada,
  IdObjeto: integer): boolean;
var
  qry:TSQLQuery;
begin
  CriaQuery(qry);
  try
    try
      qry.SQL.Add(' SELECT COUNT(*) QTDE               ');
      qry.SQL.Add(' FROM CRMOBJETOINDICADORUSO A       ');
      qry.SQL.Add(' WHERE A.CODCOLIGADA = :CODCOLIGADA ');
      qry.SQL.Add('   AND A.IDCRMOBJETO = :IDCRMOBJETO ');
      qry.SQL.Add('   AND NVL(A.ATIVO,''N'') = ''S''   ');
      qry.ParamByName('CODCOLIGADA').AsInteger := CodColigada;
      qry.ParamByName('IDCRMOBJETO').AsInteger := idObjeto;
      qry.Open;
      result := (qry.FieldByName('Qtde').AsInteger > 4);
    except
      result := false;
    end;
  finally
    qry.Close;
    qry.Free;
  end;
end;

end.
