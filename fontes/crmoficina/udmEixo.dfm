object dmEixo: TdmEixo
  OldCreateOrder = False
  Height = 173
  Width = 418
  object dspEixo: TDataSetProvider
    DataSet = sqlEixo
    UpdateMode = upWhereKeyOnly
    Left = 126
    Top = 22
  end
  object cdsEixo: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspEixo'
    AfterInsert = cdsEixoAfterInsert
    BeforePost = cdsEixoBeforePost
    AfterPost = cdsEixoAfterPost
    AfterApplyUpdates = cdsEixoAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsEixoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsEixoIDCRMEIXO: TFMTBCDField
      FieldName = 'IDCRMEIXO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsEixoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsEixoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsEixoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsEixoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsEixoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
  end
  object sqlEixo: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMEIXO'#13#10' WHERE ((CODCOLIGADA = :PCOLIG' +
      'ADA) OR (CODCOLIGADA = 0))'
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
    object sqlEixoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlEixoIDCRMEIXO: TFMTBCDField
      FieldName = 'IDCRMEIXO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlEixoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlEixoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlEixoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlEixoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlEixoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
  end
  object dtsEixo: TDataSource
    DataSet = cdsEixo
    OnStateChange = dtsEixoStateChange
    OnDataChange = dtsEixoDataChange
    Left = 295
    Top = 22
  end
  object sqlEixoPosicao: TSQLDataSet
    CommandText = 
      'SELECT * '#13#10'FROM CRMEIXOPOSICAO'#13#10'WHERE CODCOLIGADA =:CODCOLIGADA'#13 +
      #10'AND IDCRMEIXO =:IDCRMEIXO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMEIXO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 40
    Top = 88
    object sqlEixoPosicaoIDCRMEIXOPOSICAO: TFMTBCDField
      FieldName = 'IDCRMEIXOPOSICAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlEixoPosicaoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlEixoPosicaoIDCRMEIXO: TFMTBCDField
      FieldName = 'IDCRMEIXO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlEixoPosicaoPOSICAO: TFMTBCDField
      FieldName = 'POSICAO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlEixoPosicaoNOME: TWideStringField
      FieldName = 'NOME'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
  end
  object dspEixoPosicao: TDataSetProvider
    DataSet = sqlEixoPosicao
    UpdateMode = upWhereKeyOnly
    Left = 136
    Top = 88
  end
  object cdsEixoPosicao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspEixoPosicao'
    AfterInsert = cdsEixoPosicaoAfterInsert
    BeforePost = cdsEixoPosicaoBeforePost
    Left = 216
    Top = 88
    object cdsEixoPosicaoIDCRMEIXOPOSICAO: TFMTBCDField
      FieldName = 'IDCRMEIXOPOSICAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsEixoPosicaoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsEixoPosicaoIDCRMEIXO: TFMTBCDField
      FieldName = 'IDCRMEIXO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsEixoPosicaoPOSICAO: TFMTBCDField
      DisplayLabel = 'Posi'#231#227'o'
      FieldName = 'POSICAO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsEixoPosicaoNOME: TWideStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
  end
  object dtsEixoPosicao: TDataSource
    DataSet = cdsEixoPosicao
    Left = 304
    Top = 88
  end
end
