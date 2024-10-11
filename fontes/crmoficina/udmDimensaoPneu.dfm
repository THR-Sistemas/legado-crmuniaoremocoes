object dmDimensaoPneu: TdmDimensaoPneu
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspDimensaoPneu: TDataSetProvider
    DataSet = sqlDimensaoPneu
    Left = 126
    Top = 22
  end
  object cdsDimensaoPneu: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspDimensaoPneu'
    AfterInsert = cdsDimensaoPneuAfterInsert
    BeforePost = cdsDimensaoPneuBeforePost
    AfterApplyUpdates = cdsDimensaoPneuAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsDimensaoPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsDimensaoPneuIDCRMDIMENSAOPNEU: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMDIMENSAOPNEU'
      Required = True
      Precision = 32
    end
    object cdsDimensaoPneuDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsDimensaoPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsDimensaoPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsDimensaoPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsDimensaoPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object sqlDimensaoPneu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMDIMENSAOPNEU'#13#10' WHERE ((CODCOLIGADA =' +
      ' :PCOLIGADA) OR (CODCOLIGADA = 0))'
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
    object sqlDimensaoPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlDimensaoPneuIDCRMDIMENSAOPNEU: TFMTBCDField
      FieldName = 'IDCRMDIMENSAOPNEU'
      Required = True
      Precision = 32
    end
    object sqlDimensaoPneuDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlDimensaoPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlDimensaoPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlDimensaoPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlDimensaoPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dtsDimensaoPneu: TDataSource
    DataSet = cdsDimensaoPneu
    OnStateChange = dtsDimensaoPneuStateChange
    Left = 295
    Top = 22
  end
end
