object dmDesenhoPneu: TdmDesenhoPneu
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspDesenhoPneu: TDataSetProvider
    DataSet = sqlDesenhoPneu
    Left = 126
    Top = 22
  end
  object cdsDesenhoPneu: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspDesenhoPneu'
    AfterInsert = cdsDesenhoPneuAfterInsert
    BeforePost = cdsDesenhoPneuBeforePost
    AfterApplyUpdates = cdsDesenhoPneuAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsDesenhoPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsDesenhoPneuIDCRMDESENHOPNEU: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMDESENHOPNEU'
      Required = True
      Precision = 32
    end
    object cdsDesenhoPneuDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsDesenhoPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsDesenhoPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsDesenhoPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsDesenhoPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object sqlDesenhoPneu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMDESENHOPNEU'#13#10' WHERE ((CODCOLIGADA = ' +
      ':PCOLIGADA) OR (CODCOLIGADA = 0))'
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
    object sqlDesenhoPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlDesenhoPneuIDCRMDESENHOPNEU: TFMTBCDField
      FieldName = 'IDCRMDESENHOPNEU'
      Required = True
      Precision = 32
    end
    object sqlDesenhoPneuDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlDesenhoPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlDesenhoPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlDesenhoPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlDesenhoPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dtsDesenhoPneu: TDataSource
    DataSet = cdsDesenhoPneu
    OnStateChange = dtsDesenhoPneuStateChange
    Left = 295
    Top = 22
  end
end
