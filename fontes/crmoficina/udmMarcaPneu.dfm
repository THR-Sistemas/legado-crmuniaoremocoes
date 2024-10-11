object dmMarcaPneu: TdmMarcaPneu
  OldCreateOrder = False
  Height = 237
  Width = 421
  object dspMarcaPneu: TDataSetProvider
    DataSet = sqlMarcaPneu
    Left = 126
    Top = 22
  end
  object cdsMarcaPneu: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMarcaPneu'
    AfterInsert = cdsMarcaPneuAfterInsert
    BeforePost = cdsMarcaPneuBeforePost
    AfterApplyUpdates = cdsMarcaPneuAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsMarcaPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsMarcaPneuDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsMarcaPneuIDCRMMARCAPNEU: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMMARCAPNEU'
      Required = True
      Precision = 32
    end
    object cdsMarcaPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsMarcaPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsMarcaPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsMarcaPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object sqlMarcaPneu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMMARCAPNEU'#13#10' WHERE ((CODCOLIGADA = :P' +
      'COLIGADA) OR (CODCOLIGADA = 0))'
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
    object sqlMarcaPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlMarcaPneuIDCRMMARCAPNEU: TFMTBCDField
      FieldName = 'IDCRMMARCAPNEU'
      Required = True
      Precision = 32
    end
    object sqlMarcaPneuDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlMarcaPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlMarcaPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlMarcaPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlMarcaPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dtsMarcaPneu: TDataSource
    DataSet = cdsMarcaPneu
    OnStateChange = dtsMarcaPneuStateChange
    OnDataChange = dtsMarcaPneuDataChange
    Left = 295
    Top = 22
  end
  object sqlModeloPneu: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT *'#13#10'FROM CRMMODELOPNEU'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA'#13#10 +
      'AND IDCRMMARCAPNEU =:IDCRMMARCAPNEU'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMMARCAPNEU'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 40
    Top = 96
    object sqlModeloPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlModeloPneuIDCRMMARCAPNEU: TFMTBCDField
      FieldName = 'IDCRMMARCAPNEU'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlModeloPneuIDCRMMODELOPNEU: TFMTBCDField
      FieldName = 'IDCRMMODELOPNEU'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlModeloPneuDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object sqlModeloPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlModeloPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlModeloPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlModeloPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
  end
  object dspModeloPneu: TDataSetProvider
    DataSet = sqlModeloPneu
    UpdateMode = upWhereKeyOnly
    Left = 128
    Top = 96
  end
  object cdsModeloPneu: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspModeloPneu'
    AfterInsert = cdsModeloPneuAfterInsert
    BeforePost = cdsModeloPneuBeforePost
    AfterApplyUpdates = cdsModeloPneuAfterApplyUpdates
    Left = 216
    Top = 96
    object cdsModeloPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsModeloPneuIDCRMMARCAPNEU: TFMTBCDField
      FieldName = 'IDCRMMARCAPNEU'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsModeloPneuIDCRMMODELOPNEU: TFMTBCDField
      FieldName = 'IDCRMMODELOPNEU'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsModeloPneuDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object cdsModeloPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsModeloPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsModeloPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsModeloPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
  end
  object dtsModeloPneu: TDataSource
    DataSet = cdsModeloPneu
    Left = 296
    Top = 96
  end
end
