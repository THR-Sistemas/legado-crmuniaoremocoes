object dmTipoAvariaPneu: TdmTipoAvariaPneu
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspTipoAvariaPneu: TDataSetProvider
    DataSet = sqlTipoAvariaPneu
    Left = 126
    Top = 22
  end
  object cdsTipoAvariaPneu: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspTipoAvariaPneu'
    AfterInsert = cdsTipoAvariaPneuAfterInsert
    BeforePost = cdsTipoAvariaPneuBeforePost
    AfterApplyUpdates = cdsTipoAvariaPneuAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsTipoAvariaPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsTipoAvariaPneuIDCRMAVARIAPNEU: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMAVARIAPNEU'
      Required = True
      Precision = 32
    end
    object cdsTipoAvariaPneuDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsTipoAvariaPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsTipoAvariaPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsTipoAvariaPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsTipoAvariaPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object sqlTipoAvariaPneu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMAVARIAPNEU'#13#10' WHERE ((CODCOLIGADA = :' +
      'PCOLIGADA) OR (CODCOLIGADA = 0))'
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
  end
  object dtsTipoAvariaPneu: TDataSource
    DataSet = cdsTipoAvariaPneu
    OnStateChange = dtsTipoAvariaPneuStateChange
    Left = 295
    Top = 22
  end
end
