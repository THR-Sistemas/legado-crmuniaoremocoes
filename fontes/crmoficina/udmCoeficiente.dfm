object dmCoeficiente: TdmCoeficiente
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 438
  Width = 548
  object dspCoeficiente: TDataSetProvider
    DataSet = sqlCoeficiente
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspCoeficienteGetTableName
    Left = 126
    Top = 22
  end
  object cdsCoeficiente: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspCoeficiente'
    AfterInsert = cdsCoeficienteAfterInsert
    BeforePost = cdsCoeficienteBeforePost
    AfterApplyUpdates = cdsCoeficienteAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsCoeficienteCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCoeficienteIDCRMCOEFICIENTE: TFMTBCDField
      DisplayLabel = 'Seq.'
      FieldName = 'IDCRMCOEFICIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCoeficienteIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsCoeficienteDESCRICAO: TWideStringField
      DisplayLabel = 'Modelo'
      FieldName = 'DESCRICAO'
      ProviderFlags = []
      Size = 50
    end
  end
  object sqlCoeficiente: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*, B.DESCRICAO'#13#10'FROM CRMCOEFICIENTE A'#13#10'INNER JOIN CRMMO' +
      'DELOOBJETO B ON (A.CODCOLIGADA = B.CODCOLIGADA OR B.CODCOLIGADA ' +
      '= 0) '#13#10'AND A.IDCRMMODELOOBJETO = B.IDCRMMODELOOBJETO'#13#10'WHERE A.CO' +
      'DCOLIGADA = :PCOLIGADA'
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
    object sqlCoeficienteCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCoeficienteIDCRMCOEFICIENTE: TFMTBCDField
      FieldName = 'IDCRMCOEFICIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCoeficienteIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlCoeficienteDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = []
      Size = 50
    end
  end
  object dtsCoeficiente: TDataSource
    DataSet = cdsCoeficiente
    OnStateChange = dtsCoeficienteStateChange
    OnDataChange = dtsCoeficienteDataChange
    Left = 295
    Top = 22
  end
  object sqlModeloObjeto: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT IDCRMMODELOOBJETO, DESCRICAO'#13#10'  FROM CRMMODELOOBJETO '#13#10' W' +
      'HERE ((CODCOLIGADA = :PCOLIGADA) OR (CODCOLIGADA = 0))'#13#10'     AND' +
      ' ATIVO = '#39'S'#39#13#10'ORDER BY DESCRICAO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 40
    Top = 80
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
  object dspModeloObjeto: TDataSetProvider
    DataSet = sqlModeloObjeto
    UpdateMode = upWhereKeyOnly
    Left = 128
    Top = 80
  end
  object cdsModeloObjeto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspModeloObjeto'
    Left = 216
    Top = 80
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
  object dtsModeloObjeto: TDataSource
    DataSet = cdsModeloObjeto
    Left = 296
    Top = 80
  end
  object sqlCoeficienteItens: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMCOEFICIENTEITENS'#13#10'WHERE CODCOLIGADA =:CODCOLIGA' +
      'DA'#13#10'AND IDCRMCOEFICIENTE = :IDCRMCOEFICIENTE'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCOEFICIENTE'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 144
    object sqlCoeficienteItensCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCoeficienteItensIDCRMCOEFICIENTEITEM: TFMTBCDField
      FieldName = 'IDCRMCOEFICIENTEITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCoeficienteItensIDCRMCOEFICIENTE: TFMTBCDField
      FieldName = 'IDCRMCOEFICIENTE'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlCoeficienteItensANO: TFMTBCDField
      FieldName = 'ANO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlCoeficienteItensKMINICIAL: TFMTBCDField
      FieldName = 'KMINICIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlCoeficienteItensKMFINAL: TFMTBCDField
      FieldName = 'KMFINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlCoeficienteItensCOEFICIENTE: TFMTBCDField
      FieldName = 'COEFICIENTE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
  end
  object dspCoeficienteItens: TDataSetProvider
    DataSet = sqlCoeficienteItens
    UpdateMode = upWhereKeyOnly
    Left = 152
    Top = 144
  end
  object cdsCoeficienteItens: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCoeficienteItens'
    AfterInsert = cdsCoeficienteItensAfterInsert
    BeforePost = cdsCoeficienteItensBeforePost
    Left = 272
    Top = 144
    object cdsCoeficienteItensCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCoeficienteItensIDCRMCOEFICIENTEITEM: TFMTBCDField
      FieldName = 'IDCRMCOEFICIENTEITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCoeficienteItensIDCRMCOEFICIENTE: TFMTBCDField
      FieldName = 'IDCRMCOEFICIENTE'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsCoeficienteItensANO: TFMTBCDField
      DisplayLabel = 'Ano'
      FieldName = 'ANO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsCoeficienteItensKMINICIAL: TFMTBCDField
      DisplayLabel = 'Km Inicial'
      FieldName = 'KMINICIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsCoeficienteItensKMFINAL: TFMTBCDField
      DisplayLabel = 'Km Final'
      FieldName = 'KMFINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsCoeficienteItensCOEFICIENTE: TFMTBCDField
      DisplayLabel = 'Coeficiente'
      FieldName = 'COEFICIENTE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
  end
  object dtsCoeficienteItens: TDataSource
    DataSet = cdsCoeficienteItens
    Left = 392
    Top = 144
  end
end
