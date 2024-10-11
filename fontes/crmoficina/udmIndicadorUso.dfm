object dmIndicadorUso: TdmIndicadorUso
  OldCreateOrder = False
  Height = 105
  Width = 372
  object sqlIndicadorUso: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*,'#13#10'       B.DESCRICAO DESCRICAOUNIDADE '#13#10'FROM CRMINDIC' +
      'ADORUSO A'#13#10'INNER JOIN TUND B ON B.CODUND = A.CODUND'#13#10'WHERE (A.CO' +
      'DCOLIGADA = :PCOLIGADA OR A.CODCOLIGADA = 0)'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 16
    object sqlIndicadorUsoIDCRMINDICADORUSO: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO'
      Required = True
      Precision = 32
    end
    object sqlIndicadorUsoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlIndicadorUsoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlIndicadorUsoCODUND: TWideStringField
      FieldName = 'CODUND'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlIndicadorUsoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlIndicadorUsoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlIndicadorUsoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlIndicadorUsoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlIndicadorUsoDESCRICAOUNIDADE: TWideStringField
      FieldName = 'DESCRICAOUNIDADE'
      ProviderFlags = []
      Size = 50
    end
  end
  object dspIndicadorUso: TDataSetProvider
    DataSet = sqlIndicadorUso
    Left = 120
    Top = 16
  end
  object cdsIndicadorUso: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspIndicadorUso'
    AfterInsert = cdsIndicadorUsoAfterInsert
    BeforePost = cdsIndicadorUsoBeforePost
    AfterApplyUpdates = cdsIndicadorUsoAfterApplyUpdates
    Left = 208
    Top = 16
    object cdsIndicadorUsoIDCRMINDICADORUSO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMINDICADORUSO'
      Required = True
      Precision = 32
    end
    object cdsIndicadorUsoCODCOLIGADA: TFMTBCDField
      Tag = 1
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsIndicadorUsoDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsIndicadorUsoCODUND: TWideStringField
      Tag = 1
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsIndicadorUsoUSUARIOCRIACAO: TWideStringField
      Tag = 1
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsIndicadorUsoDATACRIACAO: TSQLTimeStampField
      Tag = 1
      FieldName = 'DATACRIACAO'
    end
    object cdsIndicadorUsoUSUARIOALTERACAO: TWideStringField
      Tag = 1
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsIndicadorUsoDATAALTERACAO: TSQLTimeStampField
      Tag = 1
      FieldName = 'DATAALTERACAO'
    end
    object cdsIndicadorUsoDESCRICAOUNIDADE: TWideStringField
      FieldName = 'DESCRICAOUNIDADE'
      Size = 50
    end
  end
  object dtsIndicadorUso: TDataSource
    DataSet = cdsIndicadorUso
    OnStateChange = dtsIndicadorUsoStateChange
    Left = 296
    Top = 16
  end
end
