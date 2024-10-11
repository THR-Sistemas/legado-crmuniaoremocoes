object dmTipoCompartimento: TdmTipoCompartimento
  OldCreateOrder = False
  Height = 98
  Width = 500
  object dspTipoCompartimento: TDataSetProvider
    DataSet = sqlTipoCompartimento
    Left = 174
    Top = 22
  end
  object cdsTipoCompartimento: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspTipoCompartimento'
    AfterInsert = cdsTipoCompartimentoAfterInsert
    BeforePost = cdsTipoCompartimentoBeforePost
    AfterApplyUpdates = cdsTipoCompartimentoAfterApplyUpdates
    Left = 299
    Top = 22
    object cdsTipoCompartimentoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsTipoCompartimentoIDCRMTIPOCOMPARTIMENTO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMTIPOCOMPARTIMENTO'
      Required = True
      Precision = 32
    end
    object cdsTipoCompartimentoDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsTipoCompartimentoATIVO: TWideStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Size = 1
    end
    object cdsTipoCompartimentoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsTipoCompartimentoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsTipoCompartimentoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsTipoCompartimentoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object sqlTipoCompartimento: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMTIPOCOMPARTIMENTO'#13#10' WHERE ((CODCOLIG' +
      'ADA = :PCOLIGADA) OR (CODCOLIGADA = 0))'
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
    object sqlTipoCompartimentoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlTipoCompartimentoIDCRMTIPOCOMPARTIMENTO: TFMTBCDField
      FieldName = 'IDCRMTIPOCOMPARTIMENTO'
      Required = True
      Precision = 32
    end
    object sqlTipoCompartimentoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlTipoCompartimentoATIVO: TWideStringField
      FieldName = 'ATIVO'
      Size = 1
    end
    object sqlTipoCompartimentoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlTipoCompartimentoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlTipoCompartimentoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlTipoCompartimentoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dtsTipoCompartimento: TDataSource
    DataSet = cdsTipoCompartimento
    OnStateChange = dtsTipoCompartimentoStateChange
    Left = 423
    Top = 22
  end
end
