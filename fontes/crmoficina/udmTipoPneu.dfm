object dmTipoPneu: TdmTipoPneu
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspTipoPneu: TDataSetProvider
    DataSet = sqlTipoPneu
    Left = 126
    Top = 22
  end
  object cdsTipoPneu: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspTipoPneu'
    AfterInsert = cdsTipoPneuAfterInsert
    BeforePost = cdsTipoPneuBeforePost
    AfterApplyUpdates = cdsTipoPneuAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsTipoPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsTipoPneuIDCRMTIPOPNEU: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMTIPOPNEU'
      Required = True
      Precision = 32
    end
    object cdsTipoPneuDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsTipoPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsTipoPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsTipoPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsTipoPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object sqlTipoPneu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMTIPOPNEU'#13#10' WHERE ((CODCOLIGADA = :PC' +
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
    object sqlTipoPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlTipoPneuIDCRMTIPOPNEU: TFMTBCDField
      FieldName = 'IDCRMTIPOPNEU'
      Required = True
      Precision = 32
    end
    object sqlTipoPneuDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlTipoPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlTipoPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlTipoPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlTipoPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dtsTipoPneu: TDataSource
    DataSet = cdsTipoPneu
    OnStateChange = dtsTipoPneuStateChange
    Left = 295
    Top = 22
  end
end
