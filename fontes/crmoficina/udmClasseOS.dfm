object dmClasseOS: TdmClasseOS
  OldCreateOrder = False
  Height = 91
  Width = 411
  object sqlClasseOS: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT * '#13#10'FROM CRMCLASSEOS'#13#10' WHERE ((CODCOLIGADA = :PCOLIGADA) ' +
      'OR (CODCOLIGADA = 0))'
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
    object sqlClasseOSCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlClasseOSIDCRMCLASSEOS: TFMTBCDField
      FieldName = 'IDCRMCLASSEOS'
      Required = True
      Precision = 32
    end
    object sqlClasseOSDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object sqlClasseOSTIPOCLASSE: TWideStringField
      FieldName = 'TIPOCLASSE'
      Size = 1
    end
    object sqlClasseOSWORKFLOWRH: TWideStringField
      FieldName = 'WORKFLOWRH'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlClasseOSWORKFLOWFINAN: TWideStringField
      FieldName = 'WORKFLOWFINAN'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlClasseOSDESCONTORH: TFMTBCDField
      FieldName = 'DESCONTORH'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
  end
  object dspClasseOS: TDataSetProvider
    DataSet = sqlClasseOS
    Left = 126
    Top = 22
  end
  object cdsClasseOS: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspClasseOS'
    AfterInsert = cdsClasseOSAfterInsert
    BeforePost = cdsClasseOSBeforePost
    OnNewRecord = cdsClasseOSNewRecord
    AfterApplyUpdates = cdsClasseOSAfterApplyUpdates
    Left = 215
    Top = 22
    object cdsClasseOSCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsClasseOSIDCRMCLASSEOS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCLASSEOS'
      Required = True
      Precision = 32
    end
    object cdsClasseOSDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object cdsClasseOSTIPOCLASSE: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPOCLASSE'
      Size = 1
    end
    object cdsClasseOSWORKFLOWRH: TWideStringField
      FieldName = 'WORKFLOWRH'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsClasseOSWORKFLOWFINAN: TWideStringField
      FieldName = 'WORKFLOWFINAN'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsClasseOSDESCONTORH: TFMTBCDField
      FieldName = 'DESCONTORH'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
  end
  object dtsClasseOS: TDataSource
    DataSet = cdsClasseOS
    OnStateChange = dtsClasseOSStateChange
    Left = 303
    Top = 22
  end
end
