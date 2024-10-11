object dmAprovacaoRH: TdmAprovacaoRH
  OldCreateOrder = False
  Height = 289
  Width = 347
  object sqlAprovacaoRH: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT XX.*, (XX.VALORMULTA / XX.NUMFUNC) VALORFINAL'#13#10'FROM ('#13#10'SE' +
      'LECT A.CODCOLIGADA, A.IDCRMAPROVACAO, A.IDCRMORDEMSERVICO, A.IDC' +
      'RMORDEMSERVICOPRODUTO, A.CHAPA, A.STATUS,'#13#10'       F.DESCRICAO CL' +
      'ASSE, C.NOMEFANTASIA ITEM, D.NOME FUNCIONARIO,'#13#10'       B.VALOR V' +
      'ALORMULTA, D.SALARIO, G.DESCRICAO OBJETO, G.PLACA, H.NOMEFANTASI' +
      'A FILIAL,'#13#10'       I.NOME RESPONSAVELOS, A.CODINTERNO, J.DESCRICA' +
      'O CODINTERNODESC, A.CODIGO,'#13#10'       J.DESCRICAO CODIGODESC, A.NU' +
      'MEROPARCELAS, A.PERCENTUALDESCONTO, A.VALORDESCONTO,'#13#10'       (SE' +
      'LECT COUNT(X.CHAPA) FROM CRMOSFUNC X WHERE X.CODCOLIGADA = A.COD' +
      'COLIGADA AND'#13#10'       X.IDCRMORDEMSERVICO = A.IDCRMORDEMSERVICO A' +
      'ND X.IDCRMORDEMSERVICOPRODUTO ='#13#10'       A.IDCRMORDEMSERVICOPRODU' +
      'TO) NUMFUNC,'#13#10'A.USUARIOAPROVACAO, A.DATAAPROVACAO, A.CODIGOGERAD' +
      'O, A.DATADESCONTO,'#13#10'E.ASSUNTO, A.OBSERVACAO, E.NUMEROS, E.DATAEM' +
      'ISSAO,  L.DESCRICAO SITUACAO'#13#10'FROM CRMAPROVACAORH A'#13#10'INNER JOIN ' +
      'CRMORDEMSERVICOPRODUTO B ON A.CODCOLIGADA = B.CODCOLIGADA AND '#13#10 +
      '                                       A.IDCRMORDEMSERVICOPRODUT' +
      'O = B.IDCRMORDEMSERVICOPRODUTO'#13#10'INNER JOIN TPRODUTO C ON B.CODCO' +
      'LIGADA = C.CODCOLPRD AND B.IDPRD = C.IDPRD'#13#10'INNER JOIN PFUNC D O' +
      'N D.CODCOLIGADA = A.CODCOLIGADA AND D.CHAPA = A.CHAPA'#13#10'INNER JOI' +
      'N PCODSITUACAO L ON L.CODCLIENTE = D.CODSITUACAO'#13#10'INNER JOIN CRM' +
      'ORDEMSERVICO E ON B.CODCOLIGADA = E.CODCOLIGADA AND '#13#10'          ' +
      '                      B.IDCRMORDEMSERVICO = E.IDCRMORDEMSERVICO'#13 +
      #10'INNER JOIN CRMCLASSEOS F ON E.CODCOLIGADA = F.CODCOLIGADA AND E' +
      '.IDCRMCLASSEOS = F.IDCRMCLASSEOS '#13#10'INNER JOIN CRMOBJETO G ON G.C' +
      'ODCOLIGADA = E.CODCOLIGADA AND G.IDCRMOBJETO = E.IDCRMOBJETO '#13#10'I' +
      'NNER JOIN GFILIAL H ON H.CODCOLIGADA = E.CODCOLIGADA AND H.CODFI' +
      'LIAL = E.CODFILIAL  '#13#10'INNER JOIN CRMMAODEOBRA I ON I.IDCRMMAODEO' +
      'BRA = E.IDCRMMAODEOBRA AND I.CODCOLIGADA = 0'#13#10'LEFT OUTER JOIN PC' +
      'ODEMPRT J ON J.CODCOLIGADA = A.CODCOLIGADA AND J.CODINTERNO = A.' +
      'CODINTERNO'#13#10'LEFT OUTER JOIN PEVENTO K ON K.CODCOLIGADA = A.CODCO' +
      'LIGADA AND K.CODIGO = A.CODIGO'#13#10'WHERE A.CODCOLIGADA =:CODCOLIGAD' +
      'A'#13#10') XX'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 56
    Top = 32
    object sqlAprovacaoRHCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAprovacaoRHIDCRMAPROVACAO: TFMTBCDField
      FieldName = 'IDCRMAPROVACAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAprovacaoRHIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = []
      Precision = 32
    end
    object sqlAprovacaoRHIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = []
      Precision = 32
    end
    object sqlAprovacaoRHCHAPA: TWideStringField
      FieldName = 'CHAPA'
      ProviderFlags = []
    end
    object sqlAprovacaoRHSTATUS: TWideStringField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlAprovacaoRHCLASSE: TWideStringField
      FieldName = 'CLASSE'
      ProviderFlags = []
      Size = 60
    end
    object sqlAprovacaoRHITEM: TWideStringField
      FieldName = 'ITEM'
      ProviderFlags = []
      Size = 100
    end
    object sqlAprovacaoRHFUNCIONARIO: TWideStringField
      FieldName = 'FUNCIONARIO'
      ProviderFlags = []
      Size = 120
    end
    object sqlAprovacaoRHVALORMULTA: TFMTBCDField
      FieldName = 'VALORMULTA'
      ProviderFlags = []
      Precision = 15
      Size = 4
    end
    object sqlAprovacaoRHSALARIO: TFMTBCDField
      FieldName = 'SALARIO'
      ProviderFlags = []
      Precision = 15
      Size = 2
    end
    object sqlAprovacaoRHOBJETO: TWideStringField
      FieldName = 'OBJETO'
      ProviderFlags = []
      Size = 50
    end
    object sqlAprovacaoRHPLACA: TWideStringField
      FieldName = 'PLACA'
      ProviderFlags = []
      Size = 10
    end
    object sqlAprovacaoRHFILIAL: TWideStringField
      FieldName = 'FILIAL'
      ProviderFlags = []
      Size = 100
    end
    object sqlAprovacaoRHRESPONSAVELOS: TWideStringField
      FieldName = 'RESPONSAVELOS'
      ProviderFlags = []
      Size = 75
    end
    object sqlAprovacaoRHCODINTERNO: TWideStringField
      FieldName = 'CODINTERNO'
      ProviderFlags = [pfInUpdate]
      Size = 6
    end
    object sqlAprovacaoRHCODINTERNODESC: TWideStringField
      FieldName = 'CODINTERNODESC'
      ProviderFlags = []
      Size = 50
    end
    object sqlAprovacaoRHCODIGO: TWideStringField
      FieldName = 'CODIGO'
      ProviderFlags = [pfInUpdate]
      Size = 4
    end
    object sqlAprovacaoRHCODIGODESC: TWideStringField
      FieldName = 'CODIGODESC'
      ProviderFlags = []
      Size = 50
    end
    object sqlAprovacaoRHNUMEROPARCELAS: TFMTBCDField
      FieldName = 'NUMEROPARCELAS'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAprovacaoRHPERCENTUALDESCONTO: TFMTBCDField
      FieldName = 'PERCENTUALDESCONTO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAprovacaoRHVALORDESCONTO: TFMTBCDField
      FieldName = 'VALORDESCONTO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAprovacaoRHNUMFUNC: TFMTBCDField
      FieldName = 'NUMFUNC'
      ProviderFlags = []
      Precision = 32
    end
    object sqlAprovacaoRHVALORFINAL: TFMTBCDField
      FieldName = 'VALORFINAL'
      ProviderFlags = []
      Precision = 32
    end
    object sqlAprovacaoRHUSUARIOAPROVACAO: TWideStringField
      FieldName = 'USUARIOAPROVACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlAprovacaoRHDATAAPROVACAO: TSQLTimeStampField
      FieldName = 'DATAAPROVACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlAprovacaoRHCODIGOGERADO: TWideStringField
      FieldName = 'CODIGOGERADO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlAprovacaoRHDATADESCONTO: TSQLTimeStampField
      FieldName = 'DATADESCONTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlAprovacaoRHASSUNTO: TMemoField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'ASSUNTO'
      ProviderFlags = []
      BlobType = ftOraClob
      Size = 1
    end
    object sqlAprovacaoRHOBSERVACAO: TBlobField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraBlob
      Size = 1
    end
    object sqlAprovacaoRHNUMEROS: TWideStringField
      DisplayLabel = 'N'#250'mero O.S'
      FieldName = 'NUMEROS'
      ProviderFlags = []
      Size = 10
    end
    object sqlAprovacaoRHDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
      ProviderFlags = []
    end
    object sqlAprovacaoRHSITUACAO: TWideStringField
      FieldName = 'SITUACAO'
      ProviderFlags = []
      Size = 50
    end
  end
  object dspAprovacaoRH: TDataSetProvider
    DataSet = sqlAprovacaoRH
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspAprovacaoRHGetTableName
    Left = 56
    Top = 88
  end
  object cdsAprovacaoRH: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspAprovacaoRH'
    Left = 56
    Top = 144
    object cdsAprovacaoRHCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAprovacaoRHIDCRMAPROVACAO: TFMTBCDField
      FieldName = 'IDCRMAPROVACAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAprovacaoRHIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = []
      Precision = 32
    end
    object cdsAprovacaoRHIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = []
      Precision = 32
    end
    object cdsAprovacaoRHCHAPA: TWideStringField
      DisplayLabel = 'Chapa'
      FieldName = 'CHAPA'
      ProviderFlags = []
    end
    object cdsAprovacaoRHSTATUS: TWideStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsAprovacaoRHCLASSE: TWideStringField
      DisplayLabel = 'Classifica'#231#227'o'
      FieldName = 'CLASSE'
      ProviderFlags = []
      Size = 60
    end
    object cdsAprovacaoRHITEM: TWideStringField
      DisplayLabel = 'Item'
      FieldName = 'ITEM'
      ProviderFlags = []
      Size = 100
    end
    object cdsAprovacaoRHFUNCIONARIO: TWideStringField
      DisplayLabel = 'Funcion'#225'rio'
      FieldName = 'FUNCIONARIO'
      ProviderFlags = []
      Size = 120
    end
    object cdsAprovacaoRHVALORMULTA: TFMTBCDField
      DisplayLabel = 'Valor da Multa'
      FieldName = 'VALORMULTA'
      ProviderFlags = []
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsAprovacaoRHSALARIO: TFMTBCDField
      DisplayLabel = 'Sal'#225'rio'
      FieldName = 'SALARIO'
      ProviderFlags = []
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 2
    end
    object cdsAprovacaoRHOBJETO: TWideStringField
      DisplayLabel = 'Objeto'
      FieldName = 'OBJETO'
      ProviderFlags = []
      Size = 50
    end
    object cdsAprovacaoRHPLACA: TWideStringField
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      ProviderFlags = []
      Size = 10
    end
    object cdsAprovacaoRHFILIAL: TWideStringField
      DisplayLabel = 'Filial'
      FieldName = 'FILIAL'
      ProviderFlags = []
      Size = 100
    end
    object cdsAprovacaoRHRESPONSAVELOS: TWideStringField
      DisplayLabel = 'Respons'#225'vel O.S'
      FieldName = 'RESPONSAVELOS'
      ProviderFlags = []
      Size = 75
    end
    object cdsAprovacaoRHCODINTERNO: TWideStringField
      DisplayLabel = 'Tipo de Lan'#231'amento'
      FieldName = 'CODINTERNO'
      ProviderFlags = [pfInUpdate]
      Size = 6
    end
    object cdsAprovacaoRHCODINTERNODESC: TWideStringField
      DisplayLabel = 'Descri'#231#227'o Tipo Lan'#231'amento'
      FieldName = 'CODINTERNODESC'
      ProviderFlags = []
      Size = 50
    end
    object cdsAprovacaoRHCODIGO: TWideStringField
      DisplayLabel = 'C'#243'd. Evento'
      FieldName = 'CODIGO'
      ProviderFlags = [pfInUpdate]
      Size = 4
    end
    object cdsAprovacaoRHCODIGODESC: TWideStringField
      DisplayLabel = 'Desc. Evento'
      FieldName = 'CODIGODESC'
      ProviderFlags = []
      Size = 50
    end
    object cdsAprovacaoRHNUMEROPARCELAS: TFMTBCDField
      DisplayLabel = 'N'#250'mero de Parcelas'
      FieldName = 'NUMEROPARCELAS'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsAprovacaoRHPERCENTUALDESCONTO: TFMTBCDField
      DisplayLabel = 'Percentual de Desconto'
      FieldName = 'PERCENTUALDESCONTO'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsAprovacaoRHVALORDESCONTO: TFMTBCDField
      DisplayLabel = 'Valor do Desconto'
      FieldName = 'VALORDESCONTO'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsAprovacaoRHNUMFUNC: TFMTBCDField
      FieldName = 'NUMFUNC'
      ProviderFlags = []
      Precision = 32
    end
    object cdsAprovacaoRHVALORFINAL: TFMTBCDField
      DisplayLabel = 'Valor Final'
      FieldName = 'VALORFINAL'
      ProviderFlags = []
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
    object cdsAprovacaoRHUSUARIOAPROVACAO: TWideStringField
      FieldName = 'USUARIOAPROVACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsAprovacaoRHDATAAPROVACAO: TSQLTimeStampField
      FieldName = 'DATAAPROVACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsAprovacaoRHCODIGOGERADO: TWideStringField
      FieldName = 'CODIGOGERADO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsAprovacaoRHDATADESCONTO: TSQLTimeStampField
      DisplayLabel = 'Data do Desconto'
      FieldName = 'DATADESCONTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsAprovacaoRHASSUNTO: TMemoField
      FieldName = 'ASSUNTO'
      ProviderFlags = []
      BlobType = ftOraClob
      Size = 1
    end
    object cdsAprovacaoRHOBSERVACAO: TBlobField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraBlob
      Size = 1
    end
    object cdsAprovacaoRHNUMEROS: TWideStringField
      DisplayLabel = 'N'#250'mero O.S'
      FieldName = 'NUMEROS'
      ProviderFlags = []
      Size = 10
    end
    object cdsAprovacaoRHDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
      ProviderFlags = []
    end
    object cdsAprovacaoRHSITUACAO: TWideStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'SITUACAO'
      ProviderFlags = []
      Size = 50
    end
  end
  object dtsAprovacaoRH: TDataSource
    DataSet = cdsAprovacaoRH
    OnStateChange = dtsAprovacaoRHStateChange
    Left = 56
    Top = 208
  end
  object sqlPFEMPRT: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * '#13#10'FROM PFEMPRT'#13#10'WHERE CODCOLIGADA = 0'#13#10'AND CHAPA = 9999' +
      '9'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 211
    Top = 41
    object sqlPFEMPRTCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlPFEMPRTCHAPA: TWideStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 16
    end
    object sqlPFEMPRTCODIGO: TWideStringField
      FieldName = 'CODIGO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlPFEMPRTCODEVENTO: TWideStringField
      FieldName = 'CODEVENTO'
      ProviderFlags = [pfInUpdate]
      Size = 4
    end
    object sqlPFEMPRTDTEMPRESTIMO: TSQLTimeStampField
      FieldName = 'DTEMPRESTIMO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPFEMPRTVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlPFEMPRTNROPARCELAS: TFMTBCDField
      FieldName = 'NROPARCELAS'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlPFEMPRTPERIODICIDADE: TFMTBCDField
      FieldName = 'PERIODICIDADE'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlPFEMPRTCODFORMCORRECAO: TWideStringField
      FieldName = 'CODFORMCORRECAO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object sqlPFEMPRTSALDODEVEDOR: TFMTBCDField
      FieldName = 'SALDODEVEDOR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlPFEMPRTNROPARCPAGAS: TFMTBCDField
      FieldName = 'NROPARCPAGAS'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlPFEMPRTAPLICACAO: TWideStringField
      FieldName = 'APLICACAO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlPFEMPRTINICIODESCONTO: TSQLTimeStampField
      FieldName = 'INICIODESCONTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPFEMPRTTIPOEMPRESTIMO: TWideStringField
      FieldName = 'TIPOEMPRESTIMO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlPFEMPRTCODFORMLANC: TWideStringField
      FieldName = 'CODFORMLANC'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object sqlPFEMPRTOBSERVACAO: TWideStringField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object sqlPFEMPRTRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPFEMPRTRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPFEMPRTRECMODIFIEDBY: TWideStringField
      FieldName = 'RECMODIFIEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPFEMPRTRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dspPFEMPRT: TDataSetProvider
    DataSet = sqlPFEMPRT
    UpdateMode = upWhereKeyOnly
    Left = 211
    Top = 97
  end
  object cdsPFEMPRT: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPFEMPRT'
    Left = 211
    Top = 145
    object cdsPFEMPRTCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsPFEMPRTCHAPA: TWideStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 16
    end
    object cdsPFEMPRTCODIGO: TWideStringField
      FieldName = 'CODIGO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsPFEMPRTCODEVENTO: TWideStringField
      FieldName = 'CODEVENTO'
      ProviderFlags = [pfInUpdate]
      Size = 4
    end
    object cdsPFEMPRTDTEMPRESTIMO: TSQLTimeStampField
      FieldName = 'DTEMPRESTIMO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPFEMPRTVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsPFEMPRTNROPARCELAS: TFMTBCDField
      FieldName = 'NROPARCELAS'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object cdsPFEMPRTPERIODICIDADE: TFMTBCDField
      FieldName = 'PERIODICIDADE'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object cdsPFEMPRTCODFORMCORRECAO: TWideStringField
      FieldName = 'CODFORMCORRECAO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object cdsPFEMPRTSALDODEVEDOR: TFMTBCDField
      FieldName = 'SALDODEVEDOR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsPFEMPRTNROPARCPAGAS: TFMTBCDField
      FieldName = 'NROPARCPAGAS'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object cdsPFEMPRTAPLICACAO: TWideStringField
      FieldName = 'APLICACAO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsPFEMPRTINICIODESCONTO: TSQLTimeStampField
      FieldName = 'INICIODESCONTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPFEMPRTTIPOEMPRESTIMO: TWideStringField
      FieldName = 'TIPOEMPRESTIMO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsPFEMPRTCODFORMLANC: TWideStringField
      FieldName = 'CODFORMLANC'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object cdsPFEMPRTOBSERVACAO: TWideStringField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object cdsPFEMPRTRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsPFEMPRTRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPFEMPRTRECMODIFIEDBY: TWideStringField
      FieldName = 'RECMODIFIEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsPFEMPRTRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
      ProviderFlags = [pfInUpdate]
    end
  end
end
