object dmAcertoDespesa: TdmAcertoDespesa
  OldCreateOrder = False
  Height = 493
  Width = 724
  object dspAcertoDespesa: TDataSetProvider
    DataSet = sqlAcertoDespesa
    UpdateMode = upWhereKeyOnly
    Left = 38
    Top = 78
  end
  object cdsAcertoDespesa: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspAcertoDespesa'
    AfterInsert = cdsAcertoDespesaAfterInsert
    AfterApplyUpdates = cdsAcertoDespesaAfterApplyUpdates
    Left = 43
    Top = 134
    object cdsAcertoDespesaCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAcertoDespesaIDCRMACERTODESPESA: TFMTBCDField
      DisplayLabel = 'Id. Acerto Despesa'
      FieldName = 'IDCRMACERTODESPESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAcertoDespesaCODFILIAL: TWideStringField
      DisplayLabel = 'Cod. Filial'
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsAcertoDespesaDATASOLICITACAO: TSQLTimeStampField
      DisplayLabel = 'Data Solicita'#231#227'o'
      FieldName = 'DATASOLICITACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsAcertoDespesaIDCRMMOTIVO: TFMTBCDField
      DisplayLabel = 'Id. Motivo'
      FieldName = 'IDCRMMOTIVO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsAcertoDespesaSALDOCONTACAIXA: TFMTBCDField
      DisplayLabel = 'Saldo Conta Caixa'
      FieldName = 'SALDOCONTACAIXA'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsAcertoDespesaIDCRMUSUARIOSOLICITANTE: TFMTBCDField
      FieldName = 'IDCRMUSUARIOSOLICITANTE'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsAcertoDespesaNOMEUSUARIO: TWideStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NOMEUSUARIO'
      ProviderFlags = []
      Size = 60
    end
    object cdsAcertoDespesaFILIAL: TWideStringField
      DisplayLabel = 'Filial'
      FieldName = 'FILIAL'
      ProviderFlags = []
      Size = 100
    end
    object cdsAcertoDespesaMOTIVO: TWideStringField
      DisplayLabel = 'Motivo'
      FieldName = 'MOTIVO'
      ProviderFlags = []
      Size = 250
    end
    object cdsAcertoDespesaCODCOLFILIAL: TFMTBCDField
      FieldName = 'CODCOLFILIAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object cdsAcertoDespesaSTATUS: TWideStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
  end
  object sqlAcertoDespesa: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*, B.NOME NOMEUSUARIO, C.NOMEFANTASIA FILIAL, D.DESCRIC' +
      'AO MOTIVO'#13#10'FROM CRMACERTODESPESA A'#13#10'INNER JOIN CRMUSUARIO B ON A' +
      '.IDCRMUSUARIOSOLICITANTE = B.IDCRMUSUARIO'#13#10'INNER JOIN GFILIAL C ' +
      'ON C.CODCOLIGADA = A.CODCOLFILIAL'#13#10'                     AND C.CO' +
      'DFILIAL = A.CODFILIAL'#13#10'INNER JOIN CRMMOTIVO D ON D.CODCOLIGADA =' +
      ' A.CODCOLIGADA '#13#10'                       AND D.IDCRMMOTIVO = A.ID' +
      'CRMMOTIVO'#13#10'WHERE A.CODCOLIGADA = :PCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 22
    object sqlAcertoDespesaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAcertoDespesaIDCRMACERTODESPESA: TFMTBCDField
      FieldName = 'IDCRMACERTODESPESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAcertoDespesaCODFILIAL: TWideStringField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlAcertoDespesaDATASOLICITACAO: TSQLTimeStampField
      FieldName = 'DATASOLICITACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlAcertoDespesaIDCRMMOTIVO: TFMTBCDField
      FieldName = 'IDCRMMOTIVO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAcertoDespesaSALDOCONTACAIXA: TFMTBCDField
      FieldName = 'SALDOCONTACAIXA'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAcertoDespesaIDCRMUSUARIOSOLICITANTE: TFMTBCDField
      FieldName = 'IDCRMUSUARIOSOLICITANTE'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAcertoDespesaNOMEUSUARIO: TWideStringField
      FieldName = 'NOMEUSUARIO'
      ProviderFlags = []
      Size = 60
    end
    object sqlAcertoDespesaFILIAL: TWideStringField
      FieldName = 'FILIAL'
      ProviderFlags = []
      Size = 100
    end
    object sqlAcertoDespesaMOTIVO: TWideStringField
      FieldName = 'MOTIVO'
      ProviderFlags = []
      Size = 250
    end
    object sqlAcertoDespesaCODCOLFILIAL: TFMTBCDField
      FieldName = 'CODCOLFILIAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlAcertoDespesaSTATUS: TWideStringField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
  end
  object dtsAcertoDespesa: TDataSource
    DataSet = cdsAcertoDespesa
    OnStateChange = dtsAcertoDespesaStateChange
    Left = 175
    Top = 78
  end
  object sqlSaldo: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT'#13#10'SUM(FXCX.VALOR) + NVL(FCXA.SALDODATABASE,0) AS VALOR'#13#10'FR' +
      'OM FXCX , FCXA '#13#10'WHERE '#13#10'FXCX.CODCXA = :CODCXA'#13#10'AND  FXCX.DATACO' +
      'MPENSACAO <  TO_DATE(:DATA, '#39'dd/mm/yyyy'#39') '#13#10'AND  FXCX.CODCOLIGAD' +
      'A = :CODCOLIGADA'#13#10'AND  FXCX.COMPENSADO = 1'#13#10'AND  FCXA.CODCOLIGAD' +
      'A = FXCX.CODCOLCXA '#13#10'AND  FCXA.CODCXA = FXCX.CODCXA'#13#10'AND  FXCX.D' +
      'ATACOMPENSACAO >= FCXA.DATABASECXA'#13#10'GROUP BY FCXA.SALDODATABASE,' +
      ' FCXA.DESCRICAO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftString
        Name = 'CODCXA'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DATA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 176
    Top = 24
    object sqlSaldoVALOR: TFMTBCDField
      FieldName = 'VALOR'
      Precision = 32
    end
  end
  object sqlAcertoDespesaItem: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*, B.DESCRICAO TIPODESPESA, B.CODTBORCAMENTO, B.CODCOLT' +
      'BORCAMENTO, B.CODTB1FLX,'#13#10'(SELECT SUM(X.VALOR) FROM CRMACERTOITE' +
      'MCC X WHERE X.CODCOLIGADA = A.CODCOLIGADA AND'#13#10'X.IDCRMACERTODESP' +
      'ESA = A.IDCRMACERTODESPESA AND X.SEQ = A.SEQ) VALORTOTAL'#13#10'FROM C' +
      'RMACERTODESPESAITEM A'#13#10'INNER JOIN CRMTIPODESPESA B ON A.CODCOLIG' +
      'ADA = B.CODCOLIGADA AND'#13#10'                               A.IDCRMT' +
      'IPODESPESA = B.IDCRMTIPODESPESA'#13#10'WHERE A.CODCOLIGADA =:CODCOLIGA' +
      'DA '#13#10'AND A.IDCRMACERTODESPESA =:IDCRMACERTODESPESA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDCRMACERTODESPESA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 392
    Top = 24
    object sqlAcertoDespesaItemCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAcertoDespesaItemIDCRMACERTODESPESA: TFMTBCDField
      FieldName = 'IDCRMACERTODESPESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAcertoDespesaItemSEQ: TFMTBCDField
      FieldName = 'SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAcertoDespesaItemTIPODOCUMENTO: TWideStringField
      FieldName = 'TIPODOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlAcertoDespesaItemIDCRMTIPODESPESA: TFMTBCDField
      FieldName = 'IDCRMTIPODESPESA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAcertoDespesaItemDATADESPESA: TSQLTimeStampField
      FieldName = 'DATADESPESA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlAcertoDespesaItemTIPODESPESA: TWideStringField
      FieldName = 'TIPODESPESA'
      ProviderFlags = []
      Size = 250
    end
    object sqlAcertoDespesaItemCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      ProviderFlags = []
      Size = 60
    end
    object sqlAcertoDespesaItemVALORTOTAL: TFMTBCDField
      FieldName = 'VALORTOTAL'
      ProviderFlags = []
      Precision = 32
    end
    object sqlAcertoDespesaItemIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAcertoDespesaItemCODTBORCAMENTO: TWideStringField
      FieldName = 'CODTBORCAMENTO'
      Size = 40
    end
    object sqlAcertoDespesaItemCODCOLTBORCAMENTO: TFMTBCDField
      FieldName = 'CODCOLTBORCAMENTO'
      Size = 0
    end
  end
  object dspAcertoDespesaItem: TDataSetProvider
    DataSet = sqlAcertoDespesaItem
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspAcertoDespesaItemGetTableName
    Left = 392
    Top = 88
  end
  object cdsAcertoDespesaItem: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspAcertoDespesaItem'
    AfterInsert = cdsAcertoDespesaItemAfterInsert
    Left = 392
    Top = 152
    object cdsAcertoDespesaItemCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAcertoDespesaItemIDCRMACERTODESPESA: TFMTBCDField
      DisplayLabel = 'Id. Despesa'
      FieldName = 'IDCRMACERTODESPESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAcertoDespesaItemSEQ: TFMTBCDField
      DisplayLabel = 'Seq.'
      FieldName = 'SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAcertoDespesaItemTIPODOCUMENTO: TWideStringField
      DisplayLabel = 'Tipo de Documento'
      FieldName = 'TIPODOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object cdsAcertoDespesaItemIDCRMTIPODESPESA: TFMTBCDField
      DisplayLabel = 'Id. Tipo Despesa'
      FieldName = 'IDCRMTIPODESPESA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsAcertoDespesaItemDATADESPESA: TSQLTimeStampField
      DisplayLabel = 'Data Despesa'
      FieldName = 'DATADESPESA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsAcertoDespesaItemTIPODESPESA: TWideStringField
      DisplayLabel = 'Tipo da Despesa'
      FieldName = 'TIPODESPESA'
      ProviderFlags = []
      Size = 250
    end
    object cdsAcertoDespesaItemCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      ProviderFlags = []
      Size = 60
    end
    object cdsAcertoDespesaItemVALORTOTAL: TFMTBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'VALORTOTAL'
      ProviderFlags = []
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
    object cdsAcertoDespesaItemIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsAcertoDespesaItemCODTBORCAMENTO: TWideStringField
      FieldName = 'CODTBORCAMENTO'
      Size = 40
    end
    object cdsAcertoDespesaItemCODCOLTBORCAMENTO: TFMTBCDField
      FieldName = 'CODCOLTBORCAMENTO'
      Size = 0
    end
    object cdsAcertoDespesaItemID: TAggregateField
      FieldName = 'ID'
      ProviderFlags = []
      Active = True
      DisplayName = ''
      Expression = 'COUNT(SEQ)'
    end
  end
  object dtsAcertoDespesaItem: TDataSource
    DataSet = cdsAcertoDespesaItem
    Left = 392
    Top = 216
  end
  object sqlAcertoItemCC: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*, B.NOME CENTROCUSTO'#13#10'FROM CRMACERTOITEMCC A'#13#10'INNER JO' +
      'IN GCCUSTO B ON A.CODCOLIGADA = B.CODCOLIGADA AND '#13#10'            ' +
      '            A.CODCCUSTO = B.CODCCUSTO'#13#10'WHERE A.CODCOLIGADA =:COD' +
      'COLIGADA AND'#13#10'A.IDCRMACERTODESPESA =:IDCRMACERTODESPESA AND'#13#10'A.S' +
      'EQ=:SEQ'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMACERTODESPESA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'SEQ'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 584
    Top = 32
    object sqlAcertoItemCCCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAcertoItemCCIDCRMACERTODESPESA: TFMTBCDField
      FieldName = 'IDCRMACERTODESPESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAcertoItemCCSEQ: TFMTBCDField
      FieldName = 'SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAcertoItemCCCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 30
    end
    object sqlAcertoItemCCCENTROCUSTO: TWideStringField
      FieldName = 'CENTROCUSTO'
      ProviderFlags = []
      Size = 60
    end
    object sqlAcertoItemCCVALOR: TFMTBCDField
      FieldName = 'VALOR'
      ProviderFlags = [pfInUpdate]
      Precision = 14
      Size = 4
    end
  end
  object dspAcertoItemCC: TDataSetProvider
    DataSet = sqlAcertoItemCC
    UpdateMode = upWhereKeyOnly
    Left = 584
    Top = 88
  end
  object cdsAcertoItemCC: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspAcertoItemCC'
    AfterInsert = cdsAcertoItemCCAfterInsert
    Left = 584
    Top = 152
    object cdsAcertoItemCCCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAcertoItemCCIDCRMACERTODESPESA: TFMTBCDField
      FieldName = 'IDCRMACERTODESPESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAcertoItemCCSEQ: TFMTBCDField
      FieldName = 'SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAcertoItemCCCODCCUSTO: TWideStringField
      DisplayLabel = 'C'#243'd. Centro de Custo'
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 30
    end
    object cdsAcertoItemCCCENTROCUSTO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CENTROCUSTO'
      ProviderFlags = []
      Size = 60
    end
    object cdsAcertoItemCCVALOR: TFMTBCDField
      FieldName = 'VALOR'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 14
      Size = 4
    end
  end
  object dtsAcertoItemCC: TDataSource
    DataSet = cdsAcertoItemCC
    Left = 584
    Top = 208
  end
  object cdsTemp: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 160
    Top = 200
    object cdsTempCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Size = 30
    end
    object cdsTempDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 250
    end
    object cdsTempVALOR: TFloatField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      DisplayFormat = '##,###,###0.00'
    end
  end
  object dtsTemp: TDataSource
    DataSet = cdsTemp
    Left = 232
    Top = 200
  end
  object sqlFLAN: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT '#13#10'      CODCOLIGADA,'#13#10'      IDLAN,'#13#10'      NUMERODOCUMENTO' +
      ','#13#10'      NFOUDUP,'#13#10'      CLASSIFICACAO,'#13#10'      PAGREC,'#13#10'      ST' +
      'ATUSLAN,'#13#10'      CODCOLXCX,      '#13#10'      CODCCUSTO,'#13#10'      HISTOR' +
      'ICO,'#13#10'      DATACRIACAO,'#13#10'      DATAVENCIMENTO,'#13#10'      DATAEMISS' +
      'AO,'#13#10'      DATAPREVBAIXA,'#13#10'      VALORORIGINAL,'#13#10'      VALORBAIX' +
      'ADO,'#13#10'      VALORJUROS,'#13#10'      VALORDESCONTO,'#13#10'      VALORAUXILI' +
      'AR,'#13#10'      VALORBASEIRRF,'#13#10'      CODCOLCFO,'#13#10'      CODCFO,'#13#10'    ' +
      '  CODCOLCXA,'#13#10'      CODCXA,'#13#10'      CODTDO,'#13#10'      CODFILIAL,'#13#10'  ' +
      '    SERIEDOCUMENTO,'#13#10'      CODTB1FLX,'#13#10'      TIPOCONTABILLAN,'#13#10' ' +
      '     CODMOEVALORORIGINAL,'#13#10'      SEGUNDONUMERO,'#13#10'      LIBAUTORI' +
      'ZADA,'#13#10'      STATUSEXPORTACAO,'#13#10'      NUMLOTECONTABIL,'#13#10'      ST' +
      'ATUSEXTRATO,'#13#10'      CODBAIXA,'#13#10'      USUARIO,'#13#10'      BAIXAAUTORI' +
      'ZADA,'#13#10'      USUARIOCRIACAO,'#13#10'      APLICFORMULA,'#13#10'INSSEMOUTRAEM' +
      'PRESA,'#13#10'REUTILIZACAO,'#13#10'VALORSERVICO,'#13#10'CODAPLICACAO,'#13#10'NUMBLOQUEIO' +
      'S'#13#10'FROM FLAN WHERE CODCOLIGADA = 0 AND IDLAN = 0'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 272
    object sqlFLANCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlFLANNUMERODOCUMENTO: TWideStringField
      FieldName = 'NUMERODOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 40
    end
    object sqlFLANNFOUDUP: TFMTBCDField
      FieldName = 'NFOUDUP'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCLASSIFICACAO: TFMTBCDField
      FieldName = 'CLASSIFICACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANPAGREC: TFMTBCDField
      FieldName = 'PAGREC'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANSTATUSLAN: TFMTBCDField
      FieldName = 'STATUSLAN'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCODCOLXCX: TFMTBCDField
      FieldName = 'CODCOLXCX'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlFLANCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlFLANHISTORICO: TWideStringField
      FieldName = 'HISTORICO'
      ProviderFlags = [pfInUpdate]
      Size = 255
    end
    object sqlFLANDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFLANDATAVENCIMENTO: TSQLTimeStampField
      FieldName = 'DATAVENCIMENTO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlFLANDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlFLANDATAPREVBAIXA: TSQLTimeStampField
      FieldName = 'DATAPREVBAIXA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFLANVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlFLANVALORBAIXADO: TFMTBCDField
      FieldName = 'VALORBAIXADO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlFLANVALORJUROS: TFMTBCDField
      FieldName = 'VALORJUROS'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlFLANVALORDESCONTO: TFMTBCDField
      FieldName = 'VALORDESCONTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlFLANVALORAUXILIAR: TFMTBCDField
      FieldName = 'VALORAUXILIAR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlFLANVALORBASEIRRF: TFMTBCDField
      FieldName = 'VALORBASEIRRF'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlFLANCODCOLCFO: TFMTBCDField
      FieldName = 'CODCOLCFO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 25
    end
    object sqlFLANCODCOLCXA: TFMTBCDField
      FieldName = 'CODCOLCXA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCODCXA: TWideStringField
      FieldName = 'CODCXA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFLANCODTDO: TWideStringField
      FieldName = 'CODTDO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 10
    end
    object sqlFLANCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANSERIEDOCUMENTO: TWideStringField
      FieldName = 'SERIEDOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object sqlFLANCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlFLANTIPOCONTABILLAN: TFMTBCDField
      FieldName = 'TIPOCONTABILLAN'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCODMOEVALORORIGINAL: TWideStringField
      FieldName = 'CODMOEVALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFLANSEGUNDONUMERO: TWideStringField
      FieldName = 'SEGUNDONUMERO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFLANLIBAUTORIZADA: TFMTBCDField
      FieldName = 'LIBAUTORIZADA'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlFLANSTATUSEXPORTACAO: TFMTBCDField
      FieldName = 'STATUSEXPORTACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANNUMLOTECONTABIL: TFMTBCDField
      FieldName = 'NUMLOTECONTABIL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlFLANSTATUSEXTRATO: TFMTBCDField
      FieldName = 'STATUSEXTRATO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCODBAIXA: TFMTBCDField
      FieldName = 'CODBAIXA'
      ProviderFlags = [pfInUpdate]
      Precision = 10
      Size = 0
    end
    object sqlFLANUSUARIO: TWideStringField
      FieldName = 'USUARIO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFLANBAIXAAUTORIZADA: TFMTBCDField
      FieldName = 'BAIXAAUTORIZADA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFLANAPLICFORMULA: TWideStringField
      FieldName = 'APLICFORMULA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlFLANINSSEMOUTRAEMPRESA: TFMTBCDField
      FieldName = 'INSSEMOUTRAEMPRESA'
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlFLANREUTILIZACAO: TFMTBCDField
      FieldName = 'REUTILIZACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlFLANVALORSERVICO: TFMTBCDField
      FieldName = 'VALORSERVICO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlFLANCODAPLICACAO: TWideStringField
      FieldName = 'CODAPLICACAO'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object sqlFLANNUMBLOQUEIOS: TFMTBCDField
      FieldName = 'NUMBLOQUEIOS'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
  end
  object dspFLAN: TDataSetProvider
    DataSet = sqlFLAN
    UpdateMode = upWhereKeyOnly
    Left = 88
    Top = 272
  end
  object cdsFLAN: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFLAN'
    OnReconcileError = cdsFLANReconcileError
    Left = 152
    Top = 272
    object cdsFLANCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsFLANNUMERODOCUMENTO: TWideStringField
      FieldName = 'NUMERODOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 40
    end
    object cdsFLANNFOUDUP: TFMTBCDField
      FieldName = 'NFOUDUP'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCLASSIFICACAO: TFMTBCDField
      FieldName = 'CLASSIFICACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANPAGREC: TFMTBCDField
      FieldName = 'PAGREC'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANSTATUSLAN: TFMTBCDField
      FieldName = 'STATUSLAN'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCODCOLXCX: TFMTBCDField
      FieldName = 'CODCOLXCX'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object cdsFLANCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object cdsFLANHISTORICO: TWideStringField
      FieldName = 'HISTORICO'
      ProviderFlags = [pfInUpdate]
      Size = 255
    end
    object cdsFLANDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFLANDATAVENCIMENTO: TSQLTimeStampField
      FieldName = 'DATAVENCIMENTO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsFLANDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsFLANDATAPREVBAIXA: TSQLTimeStampField
      FieldName = 'DATAPREVBAIXA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFLANVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsFLANVALORBAIXADO: TFMTBCDField
      FieldName = 'VALORBAIXADO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsFLANVALORJUROS: TFMTBCDField
      FieldName = 'VALORJUROS'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsFLANVALORDESCONTO: TFMTBCDField
      FieldName = 'VALORDESCONTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsFLANVALORAUXILIAR: TFMTBCDField
      FieldName = 'VALORAUXILIAR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsFLANVALORBASEIRRF: TFMTBCDField
      FieldName = 'VALORBASEIRRF'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsFLANCODCOLCFO: TFMTBCDField
      FieldName = 'CODCOLCFO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 25
    end
    object cdsFLANCODCOLCXA: TFMTBCDField
      FieldName = 'CODCOLCXA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCODCXA: TWideStringField
      FieldName = 'CODCXA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFLANCODTDO: TWideStringField
      FieldName = 'CODTDO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 10
    end
    object cdsFLANCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANSERIEDOCUMENTO: TWideStringField
      FieldName = 'SERIEDOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object cdsFLANCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object cdsFLANTIPOCONTABILLAN: TFMTBCDField
      FieldName = 'TIPOCONTABILLAN'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCODMOEVALORORIGINAL: TWideStringField
      FieldName = 'CODMOEVALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFLANSEGUNDONUMERO: TWideStringField
      FieldName = 'SEGUNDONUMERO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFLANLIBAUTORIZADA: TFMTBCDField
      FieldName = 'LIBAUTORIZADA'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object cdsFLANSTATUSEXPORTACAO: TFMTBCDField
      FieldName = 'STATUSEXPORTACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANNUMLOTECONTABIL: TFMTBCDField
      FieldName = 'NUMLOTECONTABIL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsFLANSTATUSEXTRATO: TFMTBCDField
      FieldName = 'STATUSEXTRATO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCODBAIXA: TFMTBCDField
      FieldName = 'CODBAIXA'
      ProviderFlags = [pfInUpdate]
      Precision = 10
      Size = 0
    end
    object cdsFLANUSUARIO: TWideStringField
      FieldName = 'USUARIO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFLANBAIXAAUTORIZADA: TFMTBCDField
      FieldName = 'BAIXAAUTORIZADA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFLANAPLICFORMULA: TWideStringField
      FieldName = 'APLICFORMULA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsFLANINSSEMOUTRAEMPRESA: TFMTBCDField
      FieldName = 'INSSEMOUTRAEMPRESA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsFLANREUTILIZACAO: TFMTBCDField
      FieldName = 'REUTILIZACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsFLANVALORSERVICO: TFMTBCDField
      FieldName = 'VALORSERVICO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsFLANCODAPLICACAO: TWideStringField
      FieldName = 'CODAPLICACAO'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object cdsFLANNUMBLOQUEIOS: TFMTBCDField
      FieldName = 'NUMBLOQUEIOS'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
  end
  object sqlAnexos: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * '#13#10'FROM CRMDESPESAANEXOS'#13#10'WHERE CODCOLIGADA =:CODCOLIGAD' +
      'A AND'#13#10'IDCRMACERTODESPESA =:IDCRMACERTODESPESA AND'#13#10'SEQ =:SEQ'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftFMTBcd
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftFMTBcd
        Name = 'IDCRMACERTODESPESA'
        ParamType = ptInput
      end
      item
        DataType = ftFMTBcd
        Name = 'SEQ'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 496
    Top = 344
    object sqlAnexosCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAnexosIDCRMACERTODESPESA: TFMTBCDField
      FieldName = 'IDCRMACERTODESPESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAnexosSEQ: TFMTBCDField
      FieldName = 'SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAnexosIDCRMANEXO: TFMTBCDField
      FieldName = 'IDCRMANEXO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAnexosCAMINHO: TWideStringField
      FieldName = 'CAMINHO'
      ProviderFlags = [pfInUpdate]
      Size = 300
    end
    object sqlAnexosUSUARIOANEXO: TWideStringField
      FieldName = 'USUARIOANEXO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlAnexosDATAANEXO: TSQLTimeStampField
      FieldName = 'DATAANEXO'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dspAnexos: TDataSetProvider
    DataSet = sqlAnexos
    UpdateMode = upWhereKeyOnly
    Left = 496
    Top = 408
  end
  object cdsAnexos: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspAnexos'
    AfterInsert = cdsAnexosAfterInsert
    Left = 600
    Top = 352
    object cdsAnexosCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAnexosIDCRMACERTODESPESA: TFMTBCDField
      DisplayLabel = 'Id. Despesa'
      FieldName = 'IDCRMACERTODESPESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAnexosSEQ: TFMTBCDField
      DisplayLabel = 'Item'
      FieldName = 'SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAnexosIDCRMANEXO: TFMTBCDField
      DisplayLabel = 'Id. Anexo'
      FieldName = 'IDCRMANEXO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAnexosCAMINHO: TWideStringField
      DisplayLabel = 'Caminho'
      FieldName = 'CAMINHO'
      ProviderFlags = [pfInUpdate]
      Size = 300
    end
    object cdsAnexosUSUARIOANEXO: TWideStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USUARIOANEXO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsAnexosDATAANEXO: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATAANEXO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsAnexosID: TAggregateField
      FieldName = 'ID'
      ProviderFlags = []
      Active = True
      DisplayName = ''
      Expression = 'MAX(IDCRMANEXO) + 1'
    end
  end
  object dtsAnexos: TDataSource
    DataSet = cdsAnexos
    Left = 600
    Top = 408
  end
end
