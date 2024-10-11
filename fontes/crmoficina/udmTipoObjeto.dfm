object dmTipoObjeto: TdmTipoObjeto
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspTipoObjeto: TDataSetProvider
    DataSet = sqlTipoObjeto
    Left = 126
    Top = 22
  end
  object cdsTipoObjeto: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspTipoObjeto'
    AfterInsert = cdsTipoObjetoAfterInsert
    BeforePost = cdsTipoObjetoBeforePost
    AfterApplyUpdates = cdsTipoObjetoAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsTipoObjetoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsTipoObjetoIDCRMTIPOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object cdsTipoObjetoDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsTipoObjetoATIVO: TWideStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Size = 1
    end
    object cdsTipoObjetoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsTipoObjetoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsTipoObjetoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsTipoObjetoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object sqlTipoObjeto: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMTIPOOBJETO'#13#10' WHERE ((CODCOLIGADA = :' +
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
    object sqlTipoObjetoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlTipoObjetoIDCRMTIPOOBJETO: TFMTBCDField
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object sqlTipoObjetoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlTipoObjetoATIVO: TWideStringField
      FieldName = 'ATIVO'
      Size = 1
    end
    object sqlTipoObjetoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlTipoObjetoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlTipoObjetoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlTipoObjetoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dtsTipoObjeto: TDataSource
    DataSet = cdsTipoObjeto
    OnStateChange = dtsTipoObjetoStateChange
    Left = 295
    Top = 22
  end
end
