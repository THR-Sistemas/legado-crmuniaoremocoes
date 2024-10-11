object dmFabricante: TdmFabricante
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspFabricante: TDataSetProvider
    DataSet = sqlFabricante
    Left = 126
    Top = 22
  end
  object cdsFabricante: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspFabricante'
    AfterInsert = cdsFabricanteAfterInsert
    BeforePost = cdsFabricanteBeforePost
    AfterApplyUpdates = cdsFabricanteAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsFabricanteCODCOLIGADA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsFabricanteCODFAB: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODFAB'
      Required = True
      Size = 15
    end
    object cdsFabricanteNOME: TWideStringField
      Tag = 1
      DisplayLabel = 'Fabricante'
      FieldName = 'NOME'
      Size = 60
    end
  end
  object sqlFabricante: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT CODCOLIGADA, CODFAB, NOME FROM TFAB'#13#10' WHERE ((CODCOLIGADA' +
      ' = :PCOLIGADA) OR (CODCOLIGADA = 0))'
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
    object sqlFabricanteCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlFabricanteCODFAB: TWideStringField
      FieldName = 'CODFAB'
      Required = True
      Size = 15
    end
    object sqlFabricanteNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
  end
  object dtsFabricante: TDataSource
    DataSet = cdsFabricante
    OnStateChange = dtsFabricanteStateChange
    Left = 295
    Top = 22
  end
end
