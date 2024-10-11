object dmUsuarios: TdmUsuarios
  OldCreateOrder = False
  Height = 270
  Width = 377
  object dspUsu: TDataSetProvider
    DataSet = sqlUsu
    Options = [poCascadeDeletes, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    Left = 80
    Top = 16
  end
  object cdsUsu: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUsu'
    BeforePost = cdsUsuBeforePost
    AfterScroll = cdsUsuAfterScroll
    OnNewRecord = cdsUsuNewRecord
    Left = 122
    Top = 16
    object cdsUsuIDCRMUSUARIO: TFMTBCDField
      FieldName = 'IDCRMUSUARIO'
      Required = True
      Precision = 32
    end
    object cdsUsuNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
    object cdsUsuUSERNAME: TWideStringField
      FieldName = 'USERNAME'
      Size = 15
    end
    object cdsUsuSENHA: TWideStringField
      FieldName = 'SENHA'
    end
    object cdsUsuEMAIL: TWideStringField
      FieldName = 'EMAIL'
      FixedChar = True
      Size = 100
    end
    object cdsUsuATIVO: TWideStringField
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
    object cdsUsuMASTERUSER: TWideStringField
      FieldName = 'MASTERUSER'
      FixedChar = True
      Size = 1
    end
    object cdsUsuTELEFONE: TWideStringField
      FieldName = 'TELEFONE'
      Size = 30
    end
    object cdsUsuCELULAR: TWideStringField
      FieldName = 'CELULAR'
      Size = 30
    end
    object cdsUsuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Precision = 32
    end
    object cdsUsuCODPERFILRM: TWideStringField
      FieldName = 'CODPERFILRM'
      Size = 60
    end
    object cdsUsuCODUSUARIORM: TWideStringField
      FieldName = 'CODUSUARIORM'
      Size = 60
    end
    object cdsUsuSERVIDORSMTP: TWideStringField
      FieldName = 'SERVIDORSMTP'
      Size = 60
    end
    object cdsUsuEMAILUSUARIO: TWideStringField
      FieldName = 'EMAILUSUARIO'
      Size = 60
    end
    object cdsUsuEMAILSENHA: TWideStringField
      FieldName = 'EMAILSENHA'
      Size = 60
    end
    object cdsUsuPORTA: TFMTBCDField
      FieldName = 'PORTA'
      Precision = 32
    end
    object cdsUsuUTILIZAAUTENTICACAO: TFMTBCDField
      FieldName = 'UTILIZAAUTENTICACAO'
      Precision = 32
    end
    object cdsUsuMOSTRAINFOESTOQUE: TWideStringField
      FieldName = 'MOSTRAINFOESTOQUE'
      Size = 1
    end
    object cdsUsuMOSTRAINDICADORPLANOVENC: TWideStringField
      FieldName = 'MOSTRAINDICADORPLANOVENC'
      Size = 1
    end
    object cdsUsuCODFILIAL: TWideStringField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsUsuCODCOLFILIAL: TFMTBCDField
      FieldName = 'CODCOLFILIAL'
      Precision = 32
    end
    object cdsUsuEDITAACERTO: TFMTBCDField
      FieldName = 'EDITAACERTO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsUsuVISUALIZAACERTOS: TFMTBCDField
      FieldName = 'VISUALIZAACERTOS'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsUsuEDITASOLICITANTE: TFMTBCDField
      FieldName = 'EDITASOLICITANTE'
      Precision = 32
    end
  end
  object sqlUsu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT * FROM '#13#10'CRMUSUARIO'#13#10'ORDER BY IDCRMUSUARIO'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 37
    Top = 16
  end
  object dtsUsu: TDataSource
    DataSet = cdsUsu
    OnStateChange = dtsUsuStateChange
    Left = 166
    Top = 16
  end
  object dtsFilial: TDataSource
    DataSet = cdsFilial
    Left = 232
    Top = 136
  end
  object sqlFilial: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT CODFILIAL, NOMEFANTASIA'#13#10'FROM GFILIAL'#13#10'WHERE CODCOLIGADA ' +
      '=:CODCOLIGADA'#13#10'ORDER BY NOMEFANTASIA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftFMTBcd
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 136
    object sqlFilialCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFilialNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
  end
  object dspFilial: TDataSetProvider
    DataSet = sqlFilial
    UpdateMode = upWhereKeyOnly
    Left = 112
    Top = 136
  end
  object cdsFilial: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFilial'
    Left = 168
    Top = 136
    object cdsFilialCODFILIAL: TFMTBCDField
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFilialNOMEFANTASIA: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
  end
end
