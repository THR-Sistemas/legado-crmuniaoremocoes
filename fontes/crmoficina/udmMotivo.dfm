object dmMotivo: TdmMotivo
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspMotivo: TDataSetProvider
    DataSet = sqlMotivo
    UpdateMode = upWhereKeyOnly
    Left = 126
    Top = 22
  end
  object cdsMotivo: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMotivo'
    AfterInsert = cdsMotivoAfterInsert
    AfterApplyUpdates = cdsMotivoAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsMotivoCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsMotivoIDCRMMOTIVO: TFMTBCDField
      DisplayLabel = 'Id. Motivo'
      FieldName = 'IDCRMMOTIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsMotivoDESCRICAO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
  end
  object sqlMotivo: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMMOTIVO'#13#10' WHERE ((CODCOLIGADA = :PCOL' +
      'IGADA) OR (CODCOLIGADA = 0))'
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
    object sqlMotivoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlMotivoIDCRMMOTIVO: TFMTBCDField
      FieldName = 'IDCRMMOTIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlMotivoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
  end
  object dtsMotivo: TDataSource
    DataSet = cdsMotivo
    OnStateChange = dtsMotivoStateChange
    Left = 295
    Top = 22
  end
end
