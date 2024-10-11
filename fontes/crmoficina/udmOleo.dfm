object dmOleo: TdmOleo
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 165
  Width = 366
  object dspOleo: TDataSetProvider
    DataSet = sqlOleo
    Left = 126
    Top = 22
  end
  object cdsOleo: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspOleo'
    AfterInsert = cdsOleoAfterInsert
    BeforePost = cdsOleoBeforePost
    AfterApplyUpdates = cdsOleoAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsOleoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsOleoIDCRMOLEO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMOLEO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsOleoCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsOleoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsOleoPRATELEIRA: TStringField
      Tag = 1
      DisplayLabel = 'Prateleira'
      FieldName = 'PRATELEIRA'
      Size = 15
    end
    object cdsOleoSECAO: TStringField
      Tag = 1
      DisplayLabel = 'Se'#231#227'o'
      FieldName = 'SECAO'
      Size = 10
    end
    object cdsOleoESTOQUEMINIMO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Estoque M'#237'nimo'
      FieldName = 'ESTOQUEMINIMO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 2
    end
    object cdsOleoESTOQUEMAXIMO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Estoque M'#225'ximo'
      FieldName = 'ESTOQUEMAXIMO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 2
    end
    object cdsOleoATIVO: TStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Size = 1
    end
    object cdsOleoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsOleoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsOleoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsOleoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object sqlOleo: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMOLEO'#13#10' WHERE ((CODCOLIGADA = :PCOLIG' +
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
    object sqlOleoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlOleoIDCRMOLEO: TIntegerField
      FieldName = 'IDCRMOLEO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlOleoCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object sqlOleoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlOleoPRATELEIRA: TStringField
      FieldName = 'PRATELEIRA'
      Size = 15
    end
    object sqlOleoSECAO: TStringField
      FieldName = 'SECAO'
      Size = 10
    end
    object sqlOleoESTOQUEMINIMO: TFMTBCDField
      FieldName = 'ESTOQUEMINIMO'
      Precision = 15
      Size = 2
    end
    object sqlOleoESTOQUEMAXIMO: TFMTBCDField
      FieldName = 'ESTOQUEMAXIMO'
      Precision = 15
      Size = 2
    end
    object sqlOleoATIVO: TStringField
      FieldName = 'ATIVO'
      Size = 1
    end
    object sqlOleoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlOleoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlOleoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlOleoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dtsOleo: TDataSource
    DataSet = cdsOleo
    OnStateChange = dtsOleoStateChange
    Left = 295
    Top = 22
  end
  object dspUND: TDataSetProvider
    DataSet = sqlUND
    Options = [poPropogateChanges, poUseQuoteChar]
    Left = 126
    Top = 86
  end
  object cdsUND: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUND'
    Left = 211
    Top = 86
    object cdsUNDCODUND: TStringField
      FieldName = 'CODUND'
      Required = True
      Size = 5
    end
    object cdsUNDDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object sqlUND: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT CODUND, DESCRICAO '#13#10'  FROM TUND'#13#10'ORDER BY DESCRICAO'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 86
    object sqlUNDCODUND: TStringField
      FieldName = 'CODUND'
      Required = True
      Size = 5
    end
    object sqlUNDDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object dtsUND: TDataSource
    DataSet = cdsUND
    Left = 295
    Top = 86
  end
end
