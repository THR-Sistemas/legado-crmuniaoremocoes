object dmFiltros: TdmFiltros
  OldCreateOrder = False
  Height = 77
  Width = 282
  object sqlFiltro: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMFILTROS WHERE CODCOLIGADA = :CODCOLIGADA'#13#10'AND F' +
      'ORMULARIO = :FORM'#13#10'AND IDUSUARIO = :USUARIO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'FORM'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'USUARIO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 96
    Top = 8
    object sqlFiltroCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlFiltroIDFILTRO: TFMTBCDField
      FieldName = 'IDFILTRO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlFiltroID: TFMTBCDField
      FieldName = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlFiltroDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFiltroIDUSUARIO: TFMTBCDField
      FieldName = 'IDUSUARIO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlFiltroFORMULARIO: TWideStringField
      FieldName = 'FORMULARIO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlFiltroFILTROTXT: TMemoField
      FieldName = 'FILTROTXT'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraClob
      Size = 1
    end
    object sqlFiltroLAYOUT: TBlobField
      FieldName = 'LAYOUT'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlFiltroULTIMOID: TFMTBCDField
      FieldName = 'ULTIMOID'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
  end
  object dsFiltro: TDataSource
    DataSet = cdsFiltro
    Left = 224
    Top = 8
  end
  object cdsFiltro: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'FORM'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'USUARIO'
        ParamType = ptInput
      end>
    ProviderName = 'dspFiltro'
    BeforePost = cdsFiltroBeforePost
    AfterPost = cdsFiltroAfterPost
    AfterDelete = cdsFiltroAfterPost
    AfterScroll = cdsFiltroAfterScroll
    OnNewRecord = cdsFiltroNewRecord
    OnReconcileError = cdsFiltroReconcileError
    Left = 24
    Top = 8
    object cdsFiltroCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsFiltroID: TFMTBCDField
      FieldName = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsFiltroIDFILTRO: TFMTBCDField
      FieldName = 'IDFILTRO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsFiltroDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFiltroIDUSUARIO: TFMTBCDField
      FieldName = 'IDUSUARIO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsFiltroFORMULARIO: TWideStringField
      FieldName = 'FORMULARIO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsFiltroFILTROTXT: TMemoField
      FieldName = 'FILTROTXT'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraClob
      Size = 1
    end
    object cdsFiltroLAYOUT: TBlobField
      FieldName = 'LAYOUT'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsFiltroULTIMOID: TFMTBCDField
      FieldName = 'ULTIMOID'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
  end
  object dspFiltro: TDataSetProvider
    DataSet = sqlFiltro
    UpdateMode = upWhereKeyOnly
    BeforeApplyUpdates = dspFiltroBeforeApplyUpdates
    Left = 160
    Top = 8
  end
end
