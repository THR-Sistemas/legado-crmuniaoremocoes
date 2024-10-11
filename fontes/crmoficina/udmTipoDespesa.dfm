object dmTipoDespesa: TdmTipoDespesa
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspTipoDespesa: TDataSetProvider
    DataSet = sqlTipoDespesa
    UpdateMode = upWhereKeyOnly
    Left = 126
    Top = 22
  end
  object cdsTipoDespesa: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspTipoDespesa'
    AfterInsert = cdsTipoDespesaAfterInsert
    AfterApplyUpdates = cdsTipoDespesaAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsTipoDespesaCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsTipoDespesaIDCRMTIPODESPESA: TFMTBCDField
      DisplayLabel = 'Id. Tipo Despesa'
      FieldName = 'IDCRMTIPODESPESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsTipoDespesaDESCRICAO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object cdsTipoDespesaCODTB1FLX: TWideStringField
      DisplayLabel = 'C'#243'd. Plano Financeiro'
      FieldName = 'CODTB1FLX'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsTipoDespesaPLANOFINANCEIRO: TWideStringField
      DisplayLabel = 'Plano Financeiro'
      FieldName = 'PLANOFINANCEIRO'
      ProviderFlags = []
      Size = 40
    end
    object cdsTipoDespesaCODTBORCAMENTO: TWideStringField
      FieldName = 'CODTBORCAMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsTipoDespesaCODCOLTBORCAMENTO: TFMTBCDField
      FieldName = 'CODCOLTBORCAMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 0
    end
    object cdsTipoDespesaNATFINANCEIRA: TWideStringField
      FieldName = 'NATFINANCEIRA'
      ProviderFlags = []
      Size = 100
    end
  end
  object sqlTipoDespesa: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       B.DESCRICAO PLANOFINANCEIRO,'#13#10'       C.DESCR' +
      'ICAO NATFINANCEIRA'#13#10'FROM CRMTIPODESPESA A'#13#10'LEFT JOIN FTB1 B ON A' +
      '.CODCOLIGADA = B.CODCOLIGADA '#13#10'                    AND A.CODTB1F' +
      'LX = B.CODTB1FLX'#13#10'LEFT JOIN TTBORCAMENTO C ON A.CODCOLTBORCAMENT' +
      'O = C.CODCOLIGADA '#13#10'                    AND A.CODTBORCAMENTO = C' +
      '.CODTBORCAMENTO'#13#10'WHERE A.CODCOLIGADA = :PCODCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'PCODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 22
    object sqlTipoDespesaCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlTipoDespesaIDCRMTIPODESPESA: TFMTBCDField
      DisplayLabel = 'Id. Tipo Despesa'
      FieldName = 'IDCRMTIPODESPESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlTipoDespesaDESCRICAO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object sqlTipoDespesaCODTB1FLX: TWideStringField
      DisplayLabel = 'Plano Financeiro'
      FieldName = 'CODTB1FLX'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlTipoDespesaPLANOFINANCEIRO: TWideStringField
      FieldName = 'PLANOFINANCEIRO'
      ProviderFlags = []
      Size = 40
    end
    object sqlTipoDespesaCODTBORCAMENTO: TWideStringField
      FieldName = 'CODTBORCAMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlTipoDespesaCODCOLTBORCAMENTO: TFMTBCDField
      FieldName = 'CODCOLTBORCAMENTO'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlTipoDespesaNATFINANCEIRA: TWideStringField
      FieldName = 'NATFINANCEIRA'
      ProviderFlags = []
      Size = 100
    end
  end
  object dtsTipoDespesa: TDataSource
    DataSet = cdsTipoDespesa
    OnStateChange = dtsTipoDespesaStateChange
    Left = 295
    Top = 22
  end
end
