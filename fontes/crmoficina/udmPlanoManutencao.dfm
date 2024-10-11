object dmPlanoManutencao: TdmPlanoManutencao
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 337
  Width = 517
  object dspPlanoManutencao: TDataSetProvider
    DataSet = sqlPlanoManutencao
    Left = 150
    Top = 22
  end
  object cdsPlanoManutencao: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspPlanoManutencao'
    AfterInsert = cdsPlanoManutencaoAfterInsert
    BeforePost = cdsPlanoManutencaoBeforePost
    AfterApplyUpdates = cdsPlanoManutencaoAfterApplyUpdates
    Left = 259
    Top = 22
    object cdsPlanoManutencaoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsPlanoManutencaoIDCRMPLANOMANUTENCAO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Required = True
      Precision = 32
    end
    object cdsPlanoManutencaoDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsPlanoManutencaoIDCRMTIPOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Tipo Objeto'
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object cdsPlanoManutencaoIDCRMMODELOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Modelo Objeto'
      FieldName = 'IDCRMMODELOOBJETO'
      Required = True
      Precision = 32
    end
    object cdsPlanoManutencaoATIVO: TWideStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Size = 1
    end
    object cdsPlanoManutencaoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsPlanoManutencaoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsPlanoManutencaoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsPlanoManutencaoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsPlanoManutencaoLIMITEPLANO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Limite'
      FieldName = 'LIMITEPLANO'
      Precision = 32
    end
    object cdsPlanoManutencaoTOLERANCIA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Toler'#226'ncia'
      FieldName = 'TOLERANCIA'
      Precision = 32
    end
    object cdsPlanoManutencaoOBSERVACAO: TWideStringField
      FieldName = 'OBSERVACAO'
      Size = 50
    end
    object cdsPlanoManutencaoCODUND: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Und.'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsPlanoManutencaoDESCRICAOUNIDADE: TWideStringField
      Tag = 1
      DisplayLabel = 'Unidade'
      FieldName = 'DESCRICAOUNIDADE'
      Size = 50
    end
    object cdsPlanoManutencaoMODELOBJETO: TWideStringField
      Tag = 1
      DisplayLabel = 'Modelo Objeto'
      FieldName = 'MODELOBJETO'
      Size = 50
    end
    object cdsPlanoManutencaoTIPOOBJETO: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo Objeto'
      FieldName = 'TIPOOBJETO'
      Size = 50
    end
    object cdsPlanoManutencaoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Precision = 32
    end
  end
  object sqlPlanoManutencao: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       A.*,'#13#10'       B.DESCRICAO DESCRICAOUNIDADE,'#13#10'     ' +
      '  C.DESCRICAO MODELOBJETO,'#13#10'       D.DESCRICAO TIPOOBJETO'#13#10'  FRO' +
      'M CRMPLANOMANUTENCAO A LEFT OUTER JOIN TUND B ON A.CODUND = B.CO' +
      'DUND '#13#10'       LEFT OUTER JOIN CRMMODELOOBJETO C ON ((A.CODCOLIGA' +
      'DA = C.CODCOLIGADA) OR (C.CODCOLIGADA = 0)) AND A.IDCRMMODELOOBJ' +
      'ETO = C.IDCRMMODELOOBJETO'#13#10'       LEFT OUTER JOIN CRMTIPOOBJETO ' +
      'D ON ((A.CODCOLIGADA = D.CODCOLIGADA) OR (D.CODCOLIGADA = 0)) AN' +
      'D A.IDCRMTIPOOBJETO = D.IDCRMTIPOOBJETO'#13#10' WHERE ((A.CODCOLIGADA ' +
      '= :PCODCOLIGADA) OR (A.CODCOLIGADA = 0))'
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
    object sqlPlanoManutencaoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlPlanoManutencaoIDCRMPLANOMANUTENCAO: TFMTBCDField
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Required = True
      Precision = 32
    end
    object sqlPlanoManutencaoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPlanoManutencaoIDCRMTIPOOBJETO: TFMTBCDField
      FieldName = 'IDCRMTIPOOBJETO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlPlanoManutencaoIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlPlanoManutencaoATIVO: TWideStringField
      FieldName = 'ATIVO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlPlanoManutencaoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPlanoManutencaoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlPlanoManutencaoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPlanoManutencaoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlPlanoManutencaoLIMITEPLANO: TFMTBCDField
      FieldName = 'LIMITEPLANO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPlanoManutencaoTOLERANCIA: TFMTBCDField
      FieldName = 'TOLERANCIA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPlanoManutencaoOBSERVACAO: TWideStringField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPlanoManutencaoCODUND: TWideStringField
      FieldName = 'CODUND'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlPlanoManutencaoDESCRICAOUNIDADE: TWideStringField
      FieldName = 'DESCRICAOUNIDADE'
      ProviderFlags = []
      Size = 50
    end
    object sqlPlanoManutencaoMODELOBJETO: TWideStringField
      FieldName = 'MODELOBJETO'
      ProviderFlags = []
      Size = 50
    end
    object sqlPlanoManutencaoTIPOOBJETO: TWideStringField
      FieldName = 'TIPOOBJETO'
      ProviderFlags = []
      Size = 50
    end
    object sqlPlanoManutencaoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Precision = 32
    end
  end
  object dtsPlanoManutencao: TDataSource
    DataSet = cdsPlanoManutencao
    OnStateChange = dtsPlanoManutencaoStateChange
    OnDataChange = dtsPlanoManutencaoDataChange
    Left = 367
    Top = 22
  end
  object dspTipoObjeto: TDataSetProvider
    DataSet = sqlTipoObjeto
    Left = 150
    Top = 86
  end
  object cdsTipoObjeto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTipoObjeto'
    Left = 259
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
    Left = 367
    Top = 86
  end
  object dspModeloObjeto: TDataSetProvider
    DataSet = sqlModeloObjeto
    Left = 150
    Top = 142
  end
  object cdsModeloObjeto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspModeloObjeto'
    Left = 259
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
    Left = 367
    Top = 142
  end
  object dspPlanoProduto: TDataSetProvider
    DataSet = sqlPlanoProduto
    Left = 150
    Top = 206
  end
  object cdsPlanoProduto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPlanoProduto'
    AfterInsert = cdsPlanoProdutoAfterInsert
    BeforePost = cdsPlanoProdutoBeforePost
    AfterApplyUpdates = cdsPlanoManutencaoAfterApplyUpdates
    Left = 259
    Top = 206
    object cdsPlanoProdutoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsPlanoProdutoIDCRMPLANOMANUTENCAOPRODUTO: TFMTBCDField
      Tag = 1
      FieldName = 'IDCRMPLANOMANUTENCAOPRODUTO'
      Required = True
      Precision = 32
    end
    object cdsPlanoProdutoIDCRMPLANOMANUTENCAO: TFMTBCDField
      Tag = 1
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Required = True
      Precision = 32
    end
    object cdsPlanoProdutoCODUND: TWideStringField
      Tag = 1
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsPlanoProdutoIDPRD: TFMTBCDField
      Tag = 1
      FieldName = 'IDPRD'
      Precision = 32
    end
    object cdsPlanoProdutoQUANTIDADE: TFMTBCDField
      DisplayLabel = 'QTD'
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 2
    end
    object cdsPlanoProdutoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsPlanoProdutoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsPlanoProdutoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsPlanoProdutoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsPlanoProdutoCODLOC: TWideStringField
      FieldName = 'CODLOC'
      Size = 5
    end
    object cdsPlanoProdutoCODIGOPRD: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsPlanoProdutoTIPOPRD: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo Produto'
      FieldName = 'TIPOPRD'
      Size = 1
    end
    object cdsPlanoProdutoDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsPlanoProdutoDESCRICAOUND: TWideStringField
      FieldName = 'DESCRICAOUND'
      Size = 50
    end
    object cdsPlanoProdutoNOMELOCALESTOQUE: TWideStringField
      FieldName = 'NOMELOCALESTOQUE'
      Size = 40
    end
  end
  object sqlPlanoProduto: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       B.CODIGOPRD,'#13#10'       B.TIPO TIPOPRD,'#13#10'      ' +
      ' B.DESCRICAO,'#13#10'       C.DESCRICAO DESCRICAOUND,'#13#10'       E.NOME N' +
      'OMELOCALESTOQUE'#13#10'  FROM CRMPLANOMANUTENCAOPRODUTO A, TPRD B, TUN' +
      'D C, CRMPLANOMANUTENCAO D, TLOC E'#13#10' WHERE ((A.CODCOLIGADA = :PCO' +
      'LIGADA) OR (A.CODCOLIGADA = 0))'#13#10'   AND A.CODCOLIGADA = B.CODCOL' +
      'IGADA'#13#10'   AND A.IDPRD = B.IDPRD'#13#10'   AND A.CODUND = C.CODUND'#13#10'   ' +
      'AND A.IDCRMPLANOMANUTENCAO = :IDCRMPLANO'#13#10'   AND A.CODCOLIGADA =' +
      ' D.CODCOLIGADA'#13#10'   AND A.IDCRMPLANOMANUTENCAO = D.IDCRMPLANOMANU' +
      'TENCAO'#13#10'   AND A.CODCOLIGADA = E.CODCOLIGADA'#13#10'   AND A.CODLOC = ' +
      'E.CODLOC'#13#10'   AND D.CODFILIAL = E.CODFILIAL'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMPLANO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 206
    object sqlPlanoProdutoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlPlanoProdutoIDCRMPLANOMANUTENCAOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMPLANOMANUTENCAOPRODUTO'
      Required = True
      Precision = 32
    end
    object sqlPlanoProdutoIDCRMPLANOMANUTENCAO: TFMTBCDField
      FieldName = 'IDCRMPLANOMANUTENCAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlPlanoProdutoCODUND: TWideStringField
      FieldName = 'CODUND'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlPlanoProdutoIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPlanoProdutoQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlPlanoProdutoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPlanoProdutoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlPlanoProdutoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPlanoProdutoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlPlanoProdutoCODLOC: TWideStringField
      FieldName = 'CODLOC'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlPlanoProdutoCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = []
      Size = 30
    end
    object sqlPlanoProdutoTIPOPRD: TWideStringField
      FieldName = 'TIPOPRD'
      ProviderFlags = []
      Size = 1
    end
    object sqlPlanoProdutoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = []
      Size = 240
    end
    object sqlPlanoProdutoDESCRICAOUND: TWideStringField
      FieldName = 'DESCRICAOUND'
      ProviderFlags = []
      Size = 50
    end
    object sqlPlanoProdutoNOMELOCALESTOQUE: TWideStringField
      FieldName = 'NOMELOCALESTOQUE'
      ProviderFlags = []
      Size = 40
    end
  end
  object dtsPlanoProduto: TDataSource
    DataSet = cdsPlanoProduto
    OnStateChange = dtsPlanoProdutoStateChange
    Left = 367
    Top = 206
  end
  object dspFilial: TDataSetProvider
    DataSet = sqlFilial
    Left = 150
    Top = 270
  end
  object cdsFilial: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFilial'
    Left = 260
    Top = 270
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
    Top = 269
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
    Left = 368
    Top = 270
  end
  object sqlAux1: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 456
    Top = 116
  end
  object sqlAux2: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 456
    Top = 181
  end
end
