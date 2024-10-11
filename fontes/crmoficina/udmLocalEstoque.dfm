object dmLocalEstoque: TdmLocalEstoque
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 173
  Width = 366
  object dspLocalEstoque: TDataSetProvider
    DataSet = sqlLocalEstoque
    Left = 126
    Top = 22
  end
  object cdsLocalEstoque: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspLocalEstoque'
    AfterInsert = cdsLocalEstoqueAfterInsert
    BeforePost = cdsLocalEstoqueBeforePost
    AfterApplyUpdates = cdsLocalEstoqueAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsLocalEstoqueCODFILIAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object cdsLocalEstoqueCODLOC: TWideStringField
      Tag = 1
      DisplayLabel = 'Local'
      FieldName = 'CODLOC'
      Required = True
      Size = 15
    end
    object cdsLocalEstoqueNOME: TWideStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsLocalEstoqueNIVELESTOQUE: TFMTBCDField
      Tag = 1
      DisplayLabel = 'N'#237'vel Estoque'
      FieldName = 'NIVELESTOQUE'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsLocalEstoqueCODCOLIGADA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsLocalEstoqueINATIVO: TFMTBCDField
      FieldName = 'INATIVO'
      Precision = 32
    end
  end
  object sqlLocalEstoque: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM TLOC'#13#10' WHERE ((CODCOLIGADA = :PCOLIGADA' +
      ') OR (CODCOLIGADA = 0))'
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
    object sqlLocalEstoqueCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlLocalEstoqueCODLOC: TWideStringField
      FieldName = 'CODLOC'
      Required = True
      Size = 15
    end
    object sqlLocalEstoqueNOME: TWideStringField
      FieldName = 'NOME'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlLocalEstoqueNIVELESTOQUE: TFMTBCDField
      FieldName = 'NIVELESTOQUE'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlLocalEstoqueCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlLocalEstoqueINATIVO: TFMTBCDField
      FieldName = 'INATIVO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
  end
  object dtsLocalEstoque: TDataSource
    DataSet = cdsLocalEstoque
    OnStateChange = dtsLocalEstoqueStateChange
    Left = 295
    Top = 22
  end
  object dspFilial: TDataSetProvider
    DataSet = sqlFilial
    Left = 126
    Top = 86
  end
  object cdsFilial: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFilial'
    AfterInsert = cdsLocalEstoqueAfterInsert
    BeforePost = cdsLocalEstoqueBeforePost
    AfterApplyUpdates = cdsLocalEstoqueAfterApplyUpdates
    Left = 211
    Top = 86
    object cdsFilialCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 32
    end
    object cdsFilialNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
  end
  object sqlFilial: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       CODFILIAL, NOMEFANTASIA'#13#10'  FROM GFILIAL'#13#10' WHERE (' +
      '(CODCOLIGADA = :PCOLIGADA) OR (CODCOLIGADA = 0))'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 86
    object sqlFilialCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 32
    end
    object sqlFilialNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
  end
  object dtsFilial: TDataSource
    DataSet = cdsFilial
    OnStateChange = dtsLocalEstoqueStateChange
    Left = 295
    Top = 86
  end
end
