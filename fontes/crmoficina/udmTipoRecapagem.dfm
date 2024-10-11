object dmTipoRecapagem: TdmTipoRecapagem
  OldCreateOrder = False
  Height = 172
  Width = 497
  object dspTipoRecapagem: TDataSetProvider
    DataSet = sqlTipoRecapagem
    UpdateMode = upWhereKeyOnly
    Left = 54
    Top = 78
  end
  object cdsTipoRecapagem: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspTipoRecapagem'
    AfterInsert = cdsTipoRecapagemAfterInsert
    BeforePost = cdsTipoRecapagemBeforePost
    AfterApplyUpdates = cdsTipoRecapagemAfterApplyUpdates
    Left = 203
    Top = 94
    object cdsTipoRecapagemCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsTipoRecapagemIDTIPORECAPAGEM: TFMTBCDField
      DisplayLabel = 'Id. Tipo Recapagem'
      FieldName = 'IDTIPORECAPAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsTipoRecapagemDESCRICAO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object cdsTipoRecapagemDATACRIACAO: TSQLTimeStampField
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsTipoRecapagemUSUARIOCRIACAO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsTipoRecapagemDATAALTERACAO: TSQLTimeStampField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsTipoRecapagemUSUARIOALTERACAO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
  end
  object sqlTipoRecapagem: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMTIPORECAPAGEM'#13#10' WHERE ((CODCOLIGADA ' +
      '= :PCOLIGADA) OR (CODCOLIGADA = 0))'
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
    object sqlTipoRecapagemCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlTipoRecapagemIDTIPORECAPAGEM: TFMTBCDField
      FieldName = 'IDTIPORECAPAGEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlTipoRecapagemDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object sqlTipoRecapagemDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlTipoRecapagemUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlTipoRecapagemDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlTipoRecapagemUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
  end
  object dtsTipoRecapagem: TDataSource
    DataSet = cdsTipoRecapagem
    OnStateChange = dtsTipoRecapagemStateChange
    Left = 207
    Top = 14
  end
end
