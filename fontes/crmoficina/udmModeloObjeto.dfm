object dmModeloObjeto: TdmModeloObjeto
  OldCreateOrder = False
  Height = 98
  Width = 428
  object dspModeloObjeto: TDataSetProvider
    DataSet = sqlModeloObjeto
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspModeloObjetoGetTableName
    Left = 142
    Top = 22
  end
  object cdsModeloObjeto: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspModeloObjeto'
    AfterInsert = cdsModeloObjetoAfterInsert
    BeforePost = cdsModeloObjetoBeforePost
    AfterApplyUpdates = cdsModeloObjetoAfterApplyUpdates
    Left = 243
    Top = 22
    object cdsModeloObjetoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMMODELOOBJETO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsModeloObjetoDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsModeloObjetoATIVO: TWideStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsModeloObjetoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsModeloObjetoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsModeloObjetoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsModeloObjetoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsModeloObjetoIDCRMEIXO: TFMTBCDField
      FieldName = 'IDCRMEIXO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsModeloObjetoDESCRICAOEIXO: TWideStringField
      FieldName = 'DESCRICAOEIXO'
      ProviderFlags = []
      Size = 50
    end
  end
  object sqlModeloObjeto: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       A.*, B.DESCRICAO DESCRICAOEIXO'#13#10'  FROM CRMMODELOO' +
      'BJETO A LEFT OUTER JOIN CRMEIXO B ON ((A.CODCOLIGADA = B.CODCOLI' +
      'GADA) OR (B.CODCOLIGADA = 0))'#13#10'       AND A.IDCRMEIXO = B.IDCRME' +
      'IXO'#13#10' WHERE ((A.CODCOLIGADA = :PCOLIGADA) OR (A.CODCOLIGADA = 0)' +
      ')'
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
    object sqlModeloObjetoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlModeloObjetoIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlModeloObjetoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlModeloObjetoATIVO: TWideStringField
      FieldName = 'ATIVO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlModeloObjetoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlModeloObjetoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlModeloObjetoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlModeloObjetoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlModeloObjetoIDCRMEIXO: TFMTBCDField
      FieldName = 'IDCRMEIXO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlModeloObjetoDESCRICAOEIXO: TWideStringField
      FieldName = 'DESCRICAOEIXO'
      ProviderFlags = []
      Size = 50
    end
  end
  object dtsModeloObjeto: TDataSource
    DataSet = cdsModeloObjeto
    OnStateChange = dtsModeloObjetoStateChange
    Left = 343
    Top = 22
  end
end
