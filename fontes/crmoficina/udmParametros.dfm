object dmParametros: TdmParametros
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 249
  Width = 313
  object dsParametros: TDataSource
    DataSet = cdsParametros
    Left = 231
    Top = 15
  end
  object dspParametros: TDataSetProvider
    DataSet = sqlParametros
    Left = 96
    Top = 16
  end
  object cdsParametros: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    ProviderName = 'dspParametros'
    AfterOpen = cdsParametrosAfterOpen
    AfterPost = cdsParametrosAfterPost
    OnNewRecord = cdsParametrosNewRecord
    OnReconcileError = cdsParametrosReconcileError
    Left = 168
    Top = 16
  end
  object sqlParametros: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 'SELECT A.*'#13#10'FROM CRMPARAMETROS A '#13#10'WHERE A.CODCOLIGADA = :PCOLIG'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 16
  end
  object dsTTMV: TDataSource
    DataSet = cdsTTMV
    Left = 231
    Top = 71
  end
  object dspTTMV: TDataSetProvider
    DataSet = sqlTTMV
    Left = 96
    Top = 72
  end
  object cdsTTMV: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTTMV'
    AfterPost = cdsParametrosAfterPost
    OnNewRecord = cdsParametrosNewRecord
    OnReconcileError = cdsParametrosReconcileError
    Left = 168
    Top = 72
    object cdsTTMVCODTMV: TWideStringField
      FieldName = 'CODTMV'
      Required = True
      Size = 10
    end
    object cdsTTMVNOME: TWideStringField
      FieldName = 'NOME'
      Size = 100
    end
  end
  object sqlTTMV: TSQLDataSet
    SchemaName = 'rm'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 72
    object sqlTTMVCODTMV: TWideStringField
      FieldName = 'CODTMV'
      Required = True
      Size = 10
    end
    object sqlTTMVNOME: TWideStringField
      FieldName = 'NOME'
      Size = 100
    end
  end
  object dtsTUND: TDataSource
    DataSet = cdsTUND
    Left = 231
    Top = 127
  end
  object dspTUND: TDataSetProvider
    DataSet = sqlTUND
    Left = 96
    Top = 128
  end
  object cdsTUND: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTUND'
    AfterPost = cdsParametrosAfterPost
    OnNewRecord = cdsParametrosNewRecord
    OnReconcileError = cdsParametrosReconcileError
    Left = 168
    Top = 128
    object cdsTUNDCODUND: TWideStringField
      FieldName = 'CODUND'
      Required = True
      Size = 5
    end
    object cdsTUNDDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object sqlTUND: TSQLDataSet
    SchemaName = 'rm'
    AfterClose = cdsParametrosAfterPost
    CommandText = 'SELECT CODUND, DESCRICAO'#13#10'  FROM TUND'#13#10'ORDER BY CODUND'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 128
    object sqlTUNDCODUND: TWideStringField
      FieldName = 'CODUND'
      Required = True
      Size = 5
    end
    object sqlTUNDDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object sqlClasseOS: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT IDCRMCLASSEOS, DESCRICAO'#13#10'FROM CRMCLASSEOS'#13#10'WHERE ((CODCO' +
      'LIGADA = :PCOLIGADA) OR (CODCOLIGADA = 0))'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 192
  end
  object dspClasseOS: TDataSetProvider
    DataSet = sqlClasseOS
    Left = 96
    Top = 192
  end
  object cdsClasseOS: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspClasseOS'
    AfterPost = cdsParametrosAfterPost
    OnNewRecord = cdsParametrosNewRecord
    OnReconcileError = cdsParametrosReconcileError
    Left = 168
    Top = 192
    object cdsClasseOSIDCRMCLASSEOS: TFMTBCDField
      FieldName = 'IDCRMCLASSEOS'
      Required = True
      Precision = 32
    end
    object cdsClasseOSDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 60
    end
  end
  object dtsClasseOS: TDataSource
    DataSet = cdsClasseOS
    Left = 231
    Top = 191
  end
end
