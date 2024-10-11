object dmProblema: TdmProblema
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspProblema: TDataSetProvider
    DataSet = sqlProblema
    Left = 126
    Top = 22
  end
  object cdsProblema: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspProblema'
    AfterInsert = cdsProblemaAfterInsert
    BeforePost = cdsProblemaBeforePost
    AfterApplyUpdates = cdsProblemaAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsProblemaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsProblemaIDCRMPROBLEMA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMPROBLEMA'
      Required = True
      Precision = 32
    end
    object cdsProblemaDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsProblemaDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsProblemaUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsProblemaDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsProblemaUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object sqlProblema: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMPROBLEMA'#13#10' WHERE ((CODCOLIGADA = :PC' +
      'OLIGADA) OR (CODCOLIGADA = 0))'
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
    object sqlProblemaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlProblemaIDCRMPROBLEMA: TFMTBCDField
      FieldName = 'IDCRMPROBLEMA'
      Required = True
      Precision = 32
    end
    object sqlProblemaDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlProblemaDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlProblemaUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlProblemaDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlProblemaUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dtsProblema: TDataSource
    DataSet = cdsProblema
    OnStateChange = dtsProblemaStateChange
    Left = 295
    Top = 22
  end
end
