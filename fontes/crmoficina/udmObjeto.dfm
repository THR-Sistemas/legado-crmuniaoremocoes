object dmObjeto: TdmObjeto
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 538
  Width = 702
  object dspObjeto: TDataSetProvider
    DataSet = sqlObjeto
    OnGetTableName = dspObjetoGetTableName
    Left = 134
    Top = 22
  end
  object cdsObjeto: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspObjeto'
    AfterInsert = cdsObjetoAfterInsert
    BeforePost = cdsObjetoBeforePost
    OnReconcileError = cdsObjetoReconcileError
    AfterApplyUpdates = cdsObjetoAfterApplyUpdates
    Left = 227
    Top = 22
    object cdsObjetoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsObjetoIDCRMOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Objeto'
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object cdsObjetoIDCRMTIPOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Tipo Objeto'
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object cdsObjetoDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsObjetoATIVO: TWideStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Size = 1
    end
    object cdsObjetoDATACRIACAO: TSQLTimeStampField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
    end
    object cdsObjetoUSUARIOCRIACAO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsObjetoDATAALTERACAO: TSQLTimeStampField
      DisplayLabel = 'Data Atualiza'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsObjetoUSUARIOALTERACAO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Atualiza'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsObjetoIDCRMMODELOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Modelo Objeto'
      FieldName = 'IDCRMMODELOOBJETO'
      Precision = 32
    end
    object cdsObjetoNUMEROFROTA: TWideStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero Frota'
      FieldName = 'NUMEROFROTA'
    end
    object cdsObjetoPREFIXO: TWideStringField
      Tag = 1
      DisplayLabel = 'Prefixo'
      FieldName = 'PREFIXO'
      Size = 15
    end
    object cdsObjetoPLACA: TWideStringField
      Tag = 1
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      Size = 10
    end
    object cdsObjetoCODFAB: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Fabricante'
      FieldName = 'CODFAB'
      Size = 15
    end
    object cdsObjetoESTADOCONSERVACAO: TWideStringField
      FieldName = 'ESTADOCONSERVACAO'
      Size = 25
    end
    object cdsObjetoTRANSMISSAO: TWideStringField
      FieldName = 'TRANSMISSAO'
      Size = 15
    end
    object cdsObjetoDIFERENCIAL: TWideStringField
      FieldName = 'DIFERENCIAL'
      Size = 15
    end
    object cdsObjetoANOFABRICACAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Ano Fab.'
      FieldName = 'ANOFABRICACAO'
      Size = 5
    end
    object cdsObjetoANOMODELO: TWideStringField
      Tag = 1
      DisplayLabel = 'Ano Modelo'
      FieldName = 'ANOMODELO'
      Size = 5
    end
    object cdsObjetoDATACOMPRA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Compra'
      FieldName = 'DATACOMPRA'
    end
    object cdsObjetoDATAVENDA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Venda'
      FieldName = 'DATAVENDA'
    end
    object cdsObjetoVALORCOMPRA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Compra'
      FieldName = 'VALORCOMPRA'
      Precision = 15
      Size = 2
    end
    object cdsObjetoVALORVENDA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Venda'
      FieldName = 'VALORVENDA'
      Precision = 15
      Size = 2
    end
    object cdsObjetoKMINICIAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Km Inicial'
      FieldName = 'KMINICIAL'
      Precision = 32
    end
    object cdsObjetoMEDIDAPNEU: TWideStringField
      Tag = 1
      DisplayLabel = 'Medida Pneu'
      FieldName = 'MEDIDAPNEU'
      Size = 10
    end
    object cdsObjetoTIPOCARROCERIA: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo Carroceria'
      FieldName = 'TIPOCARROCERIA'
    end
    object cdsObjetoPOTENCIAMOTOR: TWideStringField
      DisplayLabel = 'Pot'#234'ncia Motor'
      FieldName = 'POTENCIAMOTOR'
      Size = 10
    end
    object cdsObjetoMARCAMOTOR: TWideStringField
      DisplayLabel = 'Marca Motor'
      FieldName = 'MARCAMOTOR'
      Size = 15
    end
    object cdsObjetoMODELOMOTOR: TWideStringField
      DisplayLabel = 'Modelo Motor'
      FieldName = 'MODELOMOTOR'
      Size = 15
    end
    object cdsObjetoRENAVAM: TWideStringField
      Tag = 1
      FieldName = 'RENAVAM'
      Size = 15
    end
    object cdsObjetoCHASSI: TWideStringField
      DisplayLabel = 'Chassi'
      FieldName = 'CHASSI'
      Size = 25
    end
    object cdsObjetoMEDIACONSUMO: TFMTBCDField
      DisplayLabel = 'M'#233'dia Consumo'
      FieldName = 'MEDIACONSUMO'
      Precision = 8
      Size = 2
    end
    object cdsObjetoMARGEMERROCONSUMO: TFMTBCDField
      FieldName = 'MARGEMERROCONSUMO'
      Precision = 4
      Size = 2
    end
    object cdsObjetoCHAPA: TWideStringField
      Tag = 1
      FieldName = 'CHAPA'
      Size = 16
    end
    object cdsObjetoOBSERVACAO: TMemoField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAO'
      BlobType = ftOraClob
      Size = 1
    end
    object cdsObjetoCODFILIAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'd.Filial'
      FieldName = 'CODFILIAL'
      Precision = 32
    end
    object cdsObjetoINDICADOR: TFMTBCDField
      DisplayLabel = 'Indicador'
      FieldName = 'INDICADOR'
      Precision = 32
    end
    object cdsObjetoIDCRMOBJETOPAI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Modelo Pai'
      FieldName = 'IDCRMOBJETOPAI'
      Precision = 32
    end
    object cdsObjetoCODCCUSTO: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.C.Custo'
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object cdsObjetoCODUNDPNEU: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Und.Pneu'
      FieldName = 'CODUNDPNEU'
      Size = 10
    end
    object cdsObjetoDESCRICAOTIPOOBJETO: TWideStringField
      DisplayLabel = 'Tipo Objeto'
      FieldName = 'DESCRICAOTIPOOBJETO'
      ProviderFlags = []
      Size = 50
    end
    object cdsObjetoNOMECHAPA: TWideStringField
      DisplayLabel = 'Funcion'#225'rio'
      FieldName = 'NOMECHAPA'
      ProviderFlags = []
      Size = 120
    end
    object cdsObjetoDESCRICAOPAI: TWideStringField
      DisplayLabel = 'Objeto Pai'
      FieldName = 'DESCRICAOPAI'
      ProviderFlags = []
      Size = 50
    end
    object cdsObjetoDESCRICAOCCUSTO: TWideStringField
      DisplayLabel = 'Centro Custo'
      FieldName = 'DESCRICAOCCUSTO'
      ProviderFlags = []
      Size = 60
    end
    object cdsObjetoDESCRICAOUNIDADE: TWideStringField
      DisplayLabel = 'Unidade'
      FieldName = 'DESCRICAOUNIDADE'
      ProviderFlags = []
      Size = 50
    end
  end
  object sqlObjeto: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       A.*,'#13#10'       B.DESCRICAO DESCRICAOTIPOOBJETO,'#13#10'  ' +
      '     P.NOME NOMECHAPA,'#13#10'      (SELECT DESCRICAO FROM CRMOBJETO W' +
      'HERE CODCOLIGADA = A.CODCOLIGADA AND IDCRMOBJETO = A.IDCRMOBJETO' +
      'PAI) DESCRICAOPAI,  '#13#10'      D.NOME DESCRICAOCCUSTO,'#13#10'      E.DES' +
      'CRICAO DESCRICAOUNIDADE'#13#10'  FROM CRMOBJETO A '#13#10'  LEFT OUTER JOIN ' +
      'PFUNC P ON A.CODCOLIGADA = P.CODCOLIGADA AND A.CHAPA = P.CHAPA'#13#10 +
      '  LEFT OUTER JOIN GCCUSTO D ON D.CODCOLIGADA = A.CODCOLIGADA AND' +
      ' D.CODCCUSTO = A.CODCCUSTO '#13#10'  LEFT OUTER JOIN TUND E ON A.CODUN' +
      'DPNEU = E.CODUND, CRMTIPOOBJETO B'#13#10'  WHERE ((A.CODCOLIGADA = :PC' +
      'OLIGADA) OR (A.CODCOLIGADA = 0))'#13#10'     AND ((A.CODCOLIGADA = B.C' +
      'ODCOLIGADA) OR (B.CODCOLIGADA = 0))'#13#10'     AND A.IDCRMTIPOOBJETO ' +
      '= B.IDCRMTIPOOBJETO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 22
    object sqlObjetoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlObjetoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object sqlObjetoIDCRMTIPOOBJETO: TFMTBCDField
      FieldName = 'IDCRMTIPOOBJETO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlObjetoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlObjetoATIVO: TWideStringField
      FieldName = 'ATIVO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlObjetoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlObjetoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlObjetoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlObjetoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlObjetoIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlObjetoNUMEROFROTA: TWideStringField
      FieldName = 'NUMEROFROTA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlObjetoPREFIXO: TWideStringField
      FieldName = 'PREFIXO'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlObjetoPLACA: TWideStringField
      FieldName = 'PLACA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlObjetoCODFAB: TWideStringField
      FieldName = 'CODFAB'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlObjetoESTADOCONSERVACAO: TWideStringField
      FieldName = 'ESTADOCONSERVACAO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlObjetoTRANSMISSAO: TWideStringField
      FieldName = 'TRANSMISSAO'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlObjetoDIFERENCIAL: TWideStringField
      FieldName = 'DIFERENCIAL'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlObjetoANOFABRICACAO: TWideStringField
      FieldName = 'ANOFABRICACAO'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlObjetoANOMODELO: TWideStringField
      FieldName = 'ANOMODELO'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlObjetoDATACOMPRA: TSQLTimeStampField
      FieldName = 'DATACOMPRA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlObjetoDATAVENDA: TSQLTimeStampField
      FieldName = 'DATAVENDA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlObjetoVALORCOMPRA: TFMTBCDField
      FieldName = 'VALORCOMPRA'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlObjetoVALORVENDA: TFMTBCDField
      FieldName = 'VALORVENDA'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlObjetoKMINICIAL: TFMTBCDField
      FieldName = 'KMINICIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlObjetoMEDIDAPNEU: TWideStringField
      FieldName = 'MEDIDAPNEU'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlObjetoTIPOCARROCERIA: TWideStringField
      FieldName = 'TIPOCARROCERIA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlObjetoPOTENCIAMOTOR: TWideStringField
      FieldName = 'POTENCIAMOTOR'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlObjetoMARCAMOTOR: TWideStringField
      FieldName = 'MARCAMOTOR'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlObjetoMODELOMOTOR: TWideStringField
      FieldName = 'MODELOMOTOR'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlObjetoRENAVAM: TWideStringField
      FieldName = 'RENAVAM'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlObjetoCHASSI: TWideStringField
      FieldName = 'CHASSI'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlObjetoMEDIACONSUMO: TFMTBCDField
      FieldName = 'MEDIACONSUMO'
      ProviderFlags = [pfInUpdate]
      Precision = 8
      Size = 2
    end
    object sqlObjetoMARGEMERROCONSUMO: TFMTBCDField
      FieldName = 'MARGEMERROCONSUMO'
      ProviderFlags = [pfInUpdate]
      Precision = 4
      Size = 2
    end
    object sqlObjetoCHAPA: TWideStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate]
      Size = 16
    end
    object sqlObjetoOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraClob
      Size = 1
    end
    object sqlObjetoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlObjetoINDICADOR: TFMTBCDField
      FieldName = 'INDICADOR'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlObjetoIDCRMOBJETOPAI: TFMTBCDField
      FieldName = 'IDCRMOBJETOPAI'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlObjetoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlObjetoCODUNDPNEU: TWideStringField
      FieldName = 'CODUNDPNEU'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlObjetoDESCRICAOTIPOOBJETO: TWideStringField
      FieldName = 'DESCRICAOTIPOOBJETO'
      ProviderFlags = []
      Size = 50
    end
    object sqlObjetoNOMECHAPA: TWideStringField
      FieldName = 'NOMECHAPA'
      ProviderFlags = []
      Size = 120
    end
    object sqlObjetoDESCRICAOPAI: TWideStringField
      FieldName = 'DESCRICAOPAI'
      ProviderFlags = []
      Size = 50
    end
    object sqlObjetoDESCRICAOCCUSTO: TWideStringField
      FieldName = 'DESCRICAOCCUSTO'
      ProviderFlags = []
      Size = 60
    end
    object sqlObjetoDESCRICAOUNIDADE: TWideStringField
      FieldName = 'DESCRICAOUNIDADE'
      ProviderFlags = []
      Size = 50
    end
  end
  object dtsObjeto: TDataSource
    DataSet = cdsObjeto
    OnStateChange = dtsObjetoStateChange
    OnDataChange = dtsObjetoDataChange
    Left = 319
    Top = 22
  end
  object dspTipoObjeto: TDataSetProvider
    DataSet = sqlTipoObjeto
    Left = 134
    Top = 86
  end
  object cdsTipoObjeto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTipoObjeto'
    Left = 227
    Top = 86
    object cdsTipoObjetoIDCRMTIPOOBJETO: TFMTBCDField
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object cdsTipoObjetoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object sqlTipoObjeto: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT IDCRMTIPOOBJETO, DESCRICAO'#13#10'  FROM CRMTIPOOBJETO '#13#10' WHERE' +
      ' ((CODCOLIGADA = :PCOLIGADA) OR (CODCOLIGADA = 0))'#13#10'     AND ATI' +
      'VO = '#39'S'#39#13#10'ORDER BY DESCRICAO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 86
    object sqlTipoObjetoIDCRMTIPOOBJETO: TFMTBCDField
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object sqlTipoObjetoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object dtsTipoObjeto: TDataSource
    DataSet = cdsTipoObjeto
    Left = 319
    Top = 86
  end
  object dspModeloObjeto: TDataSetProvider
    DataSet = sqlModeloObjeto
    Left = 134
    Top = 142
  end
  object cdsModeloObjeto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspModeloObjeto'
    Left = 227
    Top = 142
    object cdsModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      Required = True
      Precision = 32
    end
    object cdsModeloObjetoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object sqlModeloObjeto: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT IDCRMMODELOOBJETO, DESCRICAO'#13#10'  FROM CRMMODELOOBJETO '#13#10' W' +
      'HERE ((CODCOLIGADA = :PCOLIGADA) OR (CODCOLIGADA = 0))'#13#10'     AND' +
      ' ATIVO = '#39'S'#39#13#10'ORDER BY DESCRICAO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 142
    object sqlModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      Required = True
      Precision = 32
    end
    object sqlModeloObjetoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object dtsModeloObjeto: TDataSource
    DataSet = cdsModeloObjeto
    Left = 319
    Top = 142
  end
  object dspObjetoCheck: TDataSetProvider
    DataSet = sqlObjetoCheck
    Left = 134
    Top = 206
  end
  object cdsObjetoCheck: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspObjetoCheck'
    AfterInsert = cdsObjetoCheckAfterInsert
    BeforePost = cdsObjetoCheckBeforePost
    Left = 227
    Top = 206
    object cdsObjetoCheckCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsObjetoCheckIDCRMOBJETOCHECKLIST: TFMTBCDField
      FieldName = 'IDCRMOBJETOCHECKLIST'
      Required = True
      Precision = 32
    end
    object cdsObjetoCheckIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object cdsObjetoCheckDESCRICAO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 100
    end
    object cdsObjetoCheckDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsObjetoCheckUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsObjetoCheckDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsObjetoCheckUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object sqlObjetoCheck: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT *'#13#10' FROM CRMOBJETOCHECKLIST '#13#10' WHERE ((CODCOLIGADA = :PCO' +
      'LIGADA) OR (CODCOLIGADA = 0))'#13#10'      AND IDCRMOBJETO = :PIDCRMOB' +
      'JETO'#13#10'ORDER BY IDCRMOBJETOCHECKLIST'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftFMTBcd
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PIDCRMOBJETO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 206
    object sqlObjetoCheckCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlObjetoCheckIDCRMOBJETOCHECKLIST: TFMTBCDField
      FieldName = 'IDCRMOBJETOCHECKLIST'
      Required = True
      Precision = 32
    end
    object sqlObjetoCheckIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object sqlObjetoCheckDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 100
    end
    object sqlObjetoCheckDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlObjetoCheckUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlObjetoCheckDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlObjetoCheckUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dtsObjetoCheck: TDataSource
    DataSet = cdsObjetoCheck
    Left = 319
    Top = 206
  end
  object dspFabricante: TDataSetProvider
    DataSet = sqlFabricante
    Left = 134
    Top = 278
  end
  object cdsFabricante: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFabricante'
    Left = 227
    Top = 278
    object cdsFabricanteCODFAB: TWideStringField
      FieldName = 'CODFAB'
      Required = True
      Size = 15
    end
    object cdsFabricanteNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
  end
  object sqlFabricante: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT CODFAB, NOME'#13#10'  FROM TFAB'#13#10' WHERE ((CODCOLIGADA = :PCOLIG' +
      'ADA) OR (CODCOLIGADA = 0))'#13#10'ORDER BY NOME'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 278
    object sqlFabricanteCODFAB: TWideStringField
      FieldName = 'CODFAB'
      Required = True
      Size = 15
    end
    object sqlFabricanteNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
  end
  object dtsFabricante: TDataSource
    DataSet = cdsFabricante
    Left = 319
    Top = 278
  end
  object dspFilial: TDataSetProvider
    DataSet = sqlFilial
    Left = 134
    Top = 347
  end
  object cdsFilial: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFilial'
    Left = 229
    Top = 347
    object cdsFilialCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 32
    end
    object cdsFilialNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
  end
  object sqlFilial: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       CODFILIAL, NOMEFANTASIA'#13#10'  FROM GFILIAL'#13#10' WHERE (' +
      '(CODCOLIGADA = :PCOLIGADA) OR (CODCOLIGADA = 0))'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 45
    Top = 346
    object sqlFilialCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 32
    end
    object sqlFilialNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
  end
  object dtsFilial: TDataSource
    DataSet = cdsFilial
    Left = 321
    Top = 347
  end
  object sqlNivel1: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 424
    Top = 28
  end
  object sqlNivel2: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 424
    Top = 90
  end
  object sqlNivel3: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 424
    Top = 152
  end
  object sqlNivel4: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 424
    Top = 214
  end
  object sqlNivel5: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 424
    Top = 276
  end
  object sqlNivel6: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 424
    Top = 340
  end
  object ImageList1: TImageList
    Left = 496
    Top = 192
    Bitmap = {
      494C010101000800780010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      00000000000000000000000000000000000000000000AB977F00714F2300623B
      0A00623B0A00623B0A00623B0A00623B0A00623B0A00623B0A00623B0A00623B
      0A00633C0A0076532600AB998100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C5B29900774A1100774A1100774A
      1100774A1100774A1100774A1100774A1100774A1100774A1100774A1100774A
      1100774A1100774A1100774A1100C5B299000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000936C3B007F5117007F5117007F51
      17007F5117007F5117007F5117007F5117007F5117007F5117007F5117007F51
      17007F5117007F5117007F511700936C3B000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000086581D0086581D0086581D008658
      1D0086581D0086581D0086591E00885B2100895C220087591F0086581D008658
      1D0086581D0086581D0086581D0086581D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008E5E23008E5E23008E5E23008E5E
      23008E5E23008E5E230090612700A37E5100AB8B6300966B35008F6026008E5E
      23008E5E23008E5E23008E5E23008E5E23000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000956529009565290096662B009869
      30009A6D35009B6E35009D723C00BCA38300E7E6E500C9B7A000A17844009769
      2E00946529009565290095652900956529000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009C6B2F009C6B2F00A0713700B99A
      7400CAB69D00CCB8A100CDBBA400DBD0C300EBEBEB00EBEBEB00DBD1C500AD87
      58009F7037009C6C30009C6B2F009C6B2F000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A4723500A4733600AB7E4600DDD1
      C300EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00E9E4
      DF00B9956800A6753900A4723500A47235000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000AB793B00AB7A3C00B2844C00E2D6
      C800F3F2F200F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300ECE8
      E200BF9A6D00AD7C3F00AB793B00AB793B000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B37F4100B37F4100B6844800CBAA
      8300DAC4AA00DBC6AE00DDC9B200E8DCCF00F7F7F700F7F6F600EADFD200C29A
      6900B6854900B3804200B37F4100B37F41000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BA864700BA864700BB874800BC8A
      4D00BE8D5200BE8E5300C0915900D7BB9900F8F7F600E1CDB400C3966000BC89
      4B00BA864800BA864700BA864700BA8647000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C18D4D00C18D4D00C18D4D00C18D
      4D00C18D4D00C18D4D00C2905100CFA77600D5B28600C6965C00C28E4F00C18D
      4D00C18D4D00C18D4D00C18D4D00C18D4D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C9935300C9935300C9935300C993
      5300C9935300C9935300C9935400CA955600CA965700C9945400C9935300C993
      5300C9935300C9935300C9935300C99353000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D7AA7300D09A5900D09A5900D09A
      5900D09A5900D09A5900D09A5900D09A5900D09A5900D09A5900D09A5900D09A
      5900D09A5900D09A5900D09A5900D7AA73000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EED7BB00D7A15F00D7A15F00D7A1
      5F00D7A15F00D7A15F00D7A15F00D7A15F00D7A15F00D7A15F00D7A15F00D7A1
      5F00D7A15F00D7A15F00D7A15F00EED7BB000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F2D8BA00E7BD8900E4B2
      7700E4B27700E4B27700E4B27700E4B27700E4B27700E4B27700E4B27700E4B2
      7700E4B27700E7BC8900F2D9BC00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF0080010000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000800100000000000000000000000000000000000000000000
      000000000000}
  end
  object sqlObjetoIndicadorUso: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*,'#13#10'             B.DESCRICAO DESCRICAOOBJETO,'#13#10'        ' +
      '     C.DESCRICAO DESCRICAOINDICADOR,'#13#10'             C.CODUND'#13#10'FRO' +
      'M CRMOBJETOINDICADORUSO A'#13#10'INNER JOIN CRMOBJETO B ON B.IDCRMOBJE' +
      'TO = A.IDCRMOBJETO AND B.CODCOLIGADA = A.CODCOLIGADA'#13#10'INNER JOIN' +
      ' CRMINDICADORUSO C ON C.IDCRMINDICADORUSO = A.IDCRMINDICADORUSO ' +
      'AND C.CODCOLIGADA = A.CODCOLIGADA'#13#10'WHERE (A.CODCOLIGADA = :PCOLI' +
      'GADA OR A.CODCOLIGADA = 0)'#13#10'  AND A.IDCRMOBJETO = :PIDCRMCODOBJE' +
      'TO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PIDCRMCODOBJETO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 408
    object sqlObjetoIndicadorUsoIDCRMOBJETOINDICADORUSO: TFMTBCDField
      FieldName = 'IDCRMOBJETOINDICADORUSO'
      Required = True
      Precision = 32
    end
    object sqlObjetoIndicadorUsoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlObjetoIndicadorUsoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlObjetoIndicadorUsoIDCRMINDICADORUSO: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlObjetoIndicadorUsoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlObjetoIndicadorUsoATIVO: TWideStringField
      FieldName = 'ATIVO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlObjetoIndicadorUsoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlObjetoIndicadorUsoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlObjetoIndicadorUsoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlObjetoIndicadorUsoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlObjetoIndicadorUsoPOSICAOATUALINDICADORUSO: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlObjetoIndicadorUsoDESCRICAOOBJETO: TWideStringField
      FieldName = 'DESCRICAOOBJETO'
      ProviderFlags = []
      Size = 50
    end
    object sqlObjetoIndicadorUsoDESCRICAOINDICADOR: TWideStringField
      FieldName = 'DESCRICAOINDICADOR'
      ProviderFlags = []
      Size = 50
    end
    object sqlObjetoIndicadorUsoCODUND: TWideStringField
      FieldName = 'CODUND'
      ProviderFlags = []
      Size = 5
    end
  end
  object dspObjetoIndicadorUso: TDataSetProvider
    DataSet = sqlObjetoIndicadorUso
    Left = 128
    Top = 424
  end
  object cdsObjetoIndicadorUso: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspObjetoIndicadorUso'
    AfterInsert = cdsObjetoIndicadorUsoAfterInsert
    BeforePost = cdsObjetoIndicadorUsoBeforePost
    Left = 232
    Top = 408
    object cdsObjetoIndicadorUsoIDCRMOBJETOINDICADORUSO: TFMTBCDField
      FieldName = 'IDCRMOBJETOINDICADORUSO'
      Required = True
      Precision = 32
    end
    object cdsObjetoIndicadorUsoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsObjetoIndicadorUsoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object cdsObjetoIndicadorUsoIDCRMINDICADORUSO: TFMTBCDField
      DisplayLabel = 'Indicador'
      FieldName = 'IDCRMINDICADORUSO'
      Required = True
      Precision = 32
    end
    object cdsObjetoIndicadorUsoDESCRICAO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsObjetoIndicadorUsoATIVO: TWideStringField
      FieldName = 'ATIVO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsObjetoIndicadorUsoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsObjetoIndicadorUsoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsObjetoIndicadorUsoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsObjetoIndicadorUsoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsObjetoIndicadorUsoPOSICAOATUALINDICADORUSO: TFMTBCDField
      DisplayLabel = 'Posi'#231#227'o Atual'
      FieldName = 'POSICAOATUALINDICADORUSO'
      Precision = 15
      Size = 4
    end
    object cdsObjetoIndicadorUsoDESCRICAOOBJETO: TWideStringField
      FieldName = 'DESCRICAOOBJETO'
      Size = 50
    end
    object cdsObjetoIndicadorUsoDESCRICAOINDICADOR: TWideStringField
      FieldName = 'DESCRICAOINDICADOR'
      Size = 50
    end
    object cdsObjetoIndicadorUsoCODUND: TWideStringField
      FieldName = 'CODUND'
      Size = 5
    end
  end
  object dtsObjetoIndicadorUso: TDataSource
    DataSet = cdsObjetoIndicadorUso
    Left = 328
    Top = 424
  end
  object dspPesquisaObjeto: TDataSetProvider
    DataSet = sqlPesquisaObjeto
    Left = 136
    Top = 480
  end
  object cdsPesquisaObjeto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPesquisaObjeto'
    Left = 240
    Top = 480
    object cdsPesquisaObjetoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object cdsPesquisaObjetoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsPesquisaObjetoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object cdsPesquisaObjetoNUMEROFROTA: TWideStringField
      FieldName = 'NUMEROFROTA'
    end
    object cdsPesquisaObjetoIDCRMTIPOOBJETO: TFMTBCDField
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object cdsPesquisaObjetoDESCRICAOTIPO: TWideStringField
      FieldName = 'DESCRICAOTIPO'
      Size = 50
    end
    object cdsPesquisaObjetoIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      Precision = 32
    end
    object cdsPesquisaObjetoDESCRICAOMODELO: TWideStringField
      FieldName = 'DESCRICAOMODELO'
      Size = 50
    end
    object cdsPesquisaObjetoCODFAB: TWideStringField
      FieldName = 'CODFAB'
      Size = 15
    end
    object cdsPesquisaObjetoNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
  end
  object dtsPesquisaObjeto: TDataSource
    DataSet = cdsPesquisaObjeto
    Left = 328
    Top = 480
  end
  object sqlPesquisaObjeto: TSQLQuery
    SchemaName = 'rm'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT A.IDCRMOBJETO,'
      '       A.DESCRICAO,'
      '       A.CODCCUSTO,'
      '       A.NUMEROFROTA,'
      '       A.IDCRMTIPOOBJETO,'
      '       B.DESCRICAO DESCRICAOTIPO,'
      '       A.IDCRMMODELOOBJETO,'
      '       C.DESCRICAO DESCRICAOMODELO,'
      '       A.CODFAB,'
      '       D.NOME'
      'FROM CRMOBJETO A, CRMTIPOOBJETO B, CRMMODELOOBJETO C, TFAB D'
      'WHERE ((A.CODCOLIGADA = :PCOLIGADA) OR (A.CODCOLIGADA = 0))'
      
        'AND A.IDCRMOBJETO IN (SELECT DISTINCT IDCRMOBJETO FROM CRMOBJETO' +
        'INDICADORUSO)'
      'AND ((B.CODCOLIGADA = 0) OR (B.CODCOLIGADA = A.CODCOLIGADA))'
      'AND B.IDCRMTIPOOBJETO = A.IDCRMTIPOOBJETO'
      'AND ((C.CODCOLIGADA = 0) OR (C.CODCOLIGADA = A.CODCOLIGADA))'
      'AND C.IDCRMMODELOOBJETO = A.IDCRMMODELOOBJETO'
      'AND ((D.CODCOLIGADA = 0) OR (D.CODCOLIGADA = A.CODCOLIGADA))'
      'AND D.CODFAB = A.CODFAB')
    SQLConnection = dmPrincipal.Conn
    Left = 40
    Top = 480
    object sqlPesquisaObjetoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object sqlPesquisaObjetoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlPesquisaObjetoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object sqlPesquisaObjetoNUMEROFROTA: TWideStringField
      FieldName = 'NUMEROFROTA'
    end
    object sqlPesquisaObjetoIDCRMTIPOOBJETO: TFMTBCDField
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object sqlPesquisaObjetoDESCRICAOTIPO: TWideStringField
      FieldName = 'DESCRICAOTIPO'
      Size = 50
    end
    object sqlPesquisaObjetoIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      Precision = 32
    end
    object sqlPesquisaObjetoDESCRICAOMODELO: TWideStringField
      FieldName = 'DESCRICAOMODELO'
      Size = 50
    end
    object sqlPesquisaObjetoCODFAB: TWideStringField
      FieldName = 'CODFAB'
      Size = 15
    end
    object sqlPesquisaObjetoNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
  end
  object sqlAnexos: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * '#13#10'FROM CRMOBJETOANEXOS'#13#10'WHERE CODCOLIGADA =:CODCOLIGADA' +
      #13#10'AND IDCRMOBJETO =:IDCRMOBJETO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMOBJETO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 608
    Top = 72
    object sqlAnexosCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAnexosIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAnexosIDCRMANEXO: TFMTBCDField
      FieldName = 'IDCRMANEXO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAnexosCAMINHO: TWideStringField
      FieldName = 'CAMINHO'
      ProviderFlags = [pfInUpdate]
      Size = 300
    end
    object sqlAnexosUSUARIOANEXO: TWideStringField
      FieldName = 'USUARIOANEXO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlAnexosDATAANEXO: TSQLTimeStampField
      FieldName = 'DATAANEXO'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dspAnexos: TDataSetProvider
    DataSet = sqlAnexos
    UpdateMode = upWhereKeyOnly
    Left = 608
    Top = 128
  end
  object cdsAnexos: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspAnexos'
    AfterInsert = cdsAnexosAfterInsert
    Left = 608
    Top = 184
    object cdsAnexosCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAnexosIDCRMOBJETO: TFMTBCDField
      DisplayLabel = 'Id. Objeto'
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAnexosIDCRMANEXO: TFMTBCDField
      DisplayLabel = 'Id. Anexo'
      FieldName = 'IDCRMANEXO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAnexosCAMINHO: TWideStringField
      DisplayLabel = 'Caminho'
      FieldName = 'CAMINHO'
      ProviderFlags = [pfInUpdate]
      Size = 300
    end
    object cdsAnexosUSUARIOANEXO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Anexo'
      FieldName = 'USUARIOANEXO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsAnexosDATAANEXO: TSQLTimeStampField
      DisplayLabel = 'Data Anexo'
      FieldName = 'DATAANEXO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsAnexosSEQ: TAggregateField
      FieldName = 'SEQ'
      ProviderFlags = []
      Active = True
      DisplayName = ''
      Expression = 'MAX(IDCRMANEXO) + 1'
    end
  end
  object dtsAnexos: TDataSource
    DataSet = cdsAnexos
    Left = 608
    Top = 240
  end
  object qryHistPrefixo: TSQLQuery
    MaxBlobSize = -1
    ParamCheck = False
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMOBJETO'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT A.*, B.NOME, C.NOMEFANTASIA'
      'FROM CRMHISTPREFIXO A'
      'LEFT OUTER JOIN GCCUSTO B ON A.CODCOLIGADA = B.CODCOLIGADA AND'
      'A.CODCCUSTO = B.CODCCUSTO'
      'LEFT OUTER JOIN GFILIAL C ON C.CODCOLIGADA = A.CODCOLIGADA AND'
      'C.CODFILIAL = A.CODFILIAL'
      'WHERE A.CODCOLIGADA = :CODCOLIGADA'
      'AND A.IDCRMOBJETO = :IDCRMOBJETO'
      'ORDER BY A.IDHISTORICO')
    SQLConnection = dmPrincipal.Conn
    Left = 592
    Top = 320
    object qryHistPrefixoCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object qryHistPrefixoIDCRMOBJETO: TFMTBCDField
      DisplayLabel = 'Id. Objeto'
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object qryHistPrefixoIDHISTORICO: TFMTBCDField
      DisplayLabel = 'Id. Hist'#243'rico'
      FieldName = 'IDHISTORICO'
      Required = True
      Precision = 32
    end
    object qryHistPrefixoPREFIXO: TWideStringField
      DisplayLabel = 'Prefixo'
      FieldName = 'PREFIXO'
      Size = 60
    end
    object qryHistPrefixoUSUARIO: TWideStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USUARIO'
      Size = 60
    end
    object qryHistPrefixoDATACADASTRO: TSQLTimeStampField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATACADASTRO'
    end
    object qryHistPrefixoCODFILIAL: TFMTBCDField
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
      Precision = 32
    end
    object qryHistPrefixoCODCCUSTO: TWideStringField
      DisplayLabel = 'C'#243'd. Centro de Custo'
      FieldName = 'CODCCUSTO'
      Size = 250
    end
    object qryHistPrefixoNOME: TWideStringField
      DisplayLabel = 'Centro de Custo'
      FieldName = 'NOME'
      Size = 60
    end
    object qryHistPrefixoNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
  end
  object dtsHistPrefixo: TDataSource
    DataSet = qryHistPrefixo
    Left = 592
    Top = 376
  end
end
