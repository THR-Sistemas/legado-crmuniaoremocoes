object dmProduto: TdmProduto
  OldCreateOrder = False
  Height = 409
  Width = 772
  object sqlPrd: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT  A.CODCOLPRD, A.IDPRD, A.TIPO, A.ULTIMONIVEL, A.INATIVO, ' +
      'A.PESAVEL, A.CODIGOPRD, A.CODIGOAUXILIAR, '#13#10#9#9'A.NOMEFANTASIA, A.' +
      'DTCADASTRAMENTO, A.USUARIOCRIACAO, A.DATAULTALTERACAO, A.CODUSUA' +
      'RIO,'#13#10#9#9'A.DESCRICAO, A.DESCRICAOAUX, A.REFERENCIACCF, A.NUMEROCC' +
      'F, A.CODIGOEX, A.REFERENCIACP, A.CODIGOREDUZIDO, '#13#10#9'            ' +
      '    A.RECCREATEDBY, A.RECCREATEDON, A.RECMODIFIEDBY, A.RECMODIFI' +
      'EDON, '#13#10#9#9'B.CODFAB, C.NOME NOMEFAB, B.CODTB1FAT, T1.DESCRICAO NO' +
      'METRIBUTACAO, B.CODTB2FAT, T2.DESCRICAO TIPOPRODUTO,'#13#10#9#9'B.CODTB3' +
      'FAT, T3.DESCRICAO GRUPOPRODUTOS, B.CODUNDCONTROLE, U1.DESCRICAO ' +
      'UNDCONTROLE_NOME,'#13#10#9#9'B.CODUNDCOMPRA, U2.DESCRICAO UNDCOMPRA_NOME' +
      ', B.CODUNDVENDA, U3.DESCRICAO UNDVENDA_NOME'#13#10'FROM TPRODUTO A'#13#10'IN' +
      'NER JOIN TPRODUTODEF B ON B.CODCOLIGADA = A.CODCOLPRD AND B.IDPR' +
      'D = A.IDPRD'#13#10'LEFT OUTER JOIN TFAB C ON C.CODCOLIGADA = B.CODCOLI' +
      'GADA AND C.CODFAB = B.CODFAB'#13#10'LEFT OUTER JOIN TTB1 T1 ON T1.CODC' +
      'OLIGADA = B.CODCOLIGADA AND T1.CODTB1FAT = B.CODTB1FAT'#13#10'LEFT OUT' +
      'ER JOIN TTB2 T2 ON T2.CODCOLIGADA = B.CODCOLIGADA AND T2.CODTB2F' +
      'AT = B.CODTB2FAT'#13#10'LEFT OUTER JOIN TTB3 T3 ON T3.CODCOLIGADA = B.' +
      'CODCOLIGADA AND T3.CODTB3FAT = B.CODTB3FAT'#13#10'LEFT OUTER JOIN TUND' +
      ' U1 ON U1.CODUND = B.CODUNDCONTROLE'#13#10'LEFT OUTER JOIN TUND U2 ON ' +
      'U2.CODUND = B.CODUNDCOMPRA'#13#10'LEFT OUTER JOIN TUND U3 ON U3.CODUND' +
      ' = B.CODUNDVENDA'#13#10'WHERE A.CODCOLPRD =:CODCOLIGADA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 24
    object sqlPrdCODCOLPRD: TFMTBCDField
      FieldName = 'CODCOLPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlPrdIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlPrdTIPO: TWideStringField
      FieldName = 'TIPO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlPrdULTIMONIVEL: TFMTBCDField
      FieldName = 'ULTIMONIVEL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPrdINATIVO: TFMTBCDField
      FieldName = 'INATIVO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPrdPESAVEL: TFMTBCDField
      FieldName = 'PESAVEL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPrdCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlPrdCODIGOAUXILIAR: TWideStringField
      FieldName = 'CODIGOAUXILIAR'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPrdNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlPrdDTCADASTRAMENTO: TSQLTimeStampField
      FieldName = 'DTCADASTRAMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPrdUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPrdDATAULTALTERACAO: TSQLTimeStampField
      FieldName = 'DATAULTALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPrdCODUSUARIO: TWideStringField
      FieldName = 'CODUSUARIO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPrdDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 240
    end
    object sqlPrdDESCRICAOAUX: TWideStringField
      FieldName = 'DESCRICAOAUX'
      ProviderFlags = [pfInUpdate]
      Size = 240
    end
    object sqlPrdREFERENCIACCF: TWideStringField
      FieldName = 'REFERENCIACCF'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlPrdNUMEROCCF: TWideStringField
      FieldName = 'NUMEROCCF'
      ProviderFlags = [pfInUpdate]
      Size = 14
    end
    object sqlPrdCODIGOEX: TWideStringField
      FieldName = 'CODIGOEX'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object sqlPrdREFERENCIACP: TFMTBCDField
      FieldName = 'REFERENCIACP'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPrdCODIGOREDUZIDO: TWideStringField
      FieldName = 'CODIGOREDUZIDO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlPrdRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPrdRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPrdRECMODIFIEDBY: TWideStringField
      FieldName = 'RECMODIFIEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPrdRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPrdCODFAB: TWideStringField
      FieldName = 'CODFAB'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlPrdNOMEFAB: TWideStringField
      FieldName = 'NOMEFAB'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlPrdCODTB1FAT: TWideStringField
      FieldName = 'CODTB1FAT'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlPrdNOMETRIBUTACAO: TWideStringField
      FieldName = 'NOMETRIBUTACAO'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlPrdCODTB2FAT: TWideStringField
      FieldName = 'CODTB2FAT'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlPrdTIPOPRODUTO: TWideStringField
      FieldName = 'TIPOPRODUTO'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlPrdCODTB3FAT: TWideStringField
      FieldName = 'CODTB3FAT'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlPrdGRUPOPRODUTOS: TWideStringField
      FieldName = 'GRUPOPRODUTOS'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlPrdCODUNDCONTROLE: TWideStringField
      FieldName = 'CODUNDCONTROLE'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlPrdUNDCONTROLE_NOME: TWideStringField
      FieldName = 'UNDCONTROLE_NOME'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPrdCODUNDCOMPRA: TWideStringField
      FieldName = 'CODUNDCOMPRA'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlPrdUNDCOMPRA_NOME: TWideStringField
      FieldName = 'UNDCOMPRA_NOME'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPrdCODUNDVENDA: TWideStringField
      FieldName = 'CODUNDVENDA'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlPrdUNDVENDA_NOME: TWideStringField
      FieldName = 'UNDVENDA_NOME'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
  end
  object dspPrd: TDataSetProvider
    DataSet = sqlPrd
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspPrdGetTableName
    Left = 32
    Top = 80
  end
  object cdsPrd: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPrd'
    AfterInsert = cdsPrdAfterInsert
    OnReconcileError = cdsPrdReconcileError
    Left = 32
    Top = 136
    object cdsPrdCODCOLPRD: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsPrdIDPRD: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Produto'
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsPrdTIPO: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsPrdULTIMONIVEL: TFMTBCDField
      Tag = 1
      DisplayLabel = #218'ltimo N'#237'vel'
      FieldName = 'ULTIMONIVEL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPrdINATIVO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Inativo'
      FieldName = 'INATIVO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPrdPESAVEL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Pes'#225'vel'
      FieldName = 'PESAVEL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPrdCODIGOPRD: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGOPRD'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsPrdCODIGOAUXILIAR: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Aux.'
      FieldName = 'CODIGOAUXILIAR'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPrdNOMEFANTASIA: TWideStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsPrdDTCADASTRAMENTO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Dt.Cadastro'
      FieldName = 'DTCADASTRAMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPrdUSUARIOCRIACAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPrdDATAULTALTERACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Dt.'#218'ltima Atualiza'#231#227'o'
      FieldName = 'DATAULTALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPrdCODUSUARIO: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Usu'#225'rio'
      FieldName = 'CODUSUARIO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPrdDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 240
    end
    object cdsPrdDESCRICAOAUX: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Aux.'
      FieldName = 'DESCRICAOAUX'
      ProviderFlags = [pfInUpdate]
      Size = 240
    end
    object cdsPrdREFERENCIACCF: TWideStringField
      Tag = 1
      DisplayLabel = 'Ref. CCF'
      FieldName = 'REFERENCIACCF'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsPrdNUMEROCCF: TWideStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero CCF'
      FieldName = 'NUMEROCCF'
      ProviderFlags = [pfInUpdate]
      Size = 14
    end
    object cdsPrdCODIGOEX: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo Ex'
      FieldName = 'CODIGOEX'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object cdsPrdREFERENCIACP: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Ref. CP'
      FieldName = 'REFERENCIACP'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPrdCODIGOREDUZIDO: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Reduzido'
      FieldName = 'CODIGOREDUZIDO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsPrdRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsPrdRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPrdRECMODIFIEDBY: TWideStringField
      FieldName = 'RECMODIFIEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsPrdRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPrdCODFAB: TWideStringField
      FieldName = 'CODFAB'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsPrdNOMEFAB: TWideStringField
      FieldName = 'NOMEFAB'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsPrdCODTB1FAT: TWideStringField
      FieldName = 'CODTB1FAT'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsPrdNOMETRIBUTACAO: TWideStringField
      FieldName = 'NOMETRIBUTACAO'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsPrdCODTB2FAT: TWideStringField
      FieldName = 'CODTB2FAT'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsPrdTIPOPRODUTO: TWideStringField
      FieldName = 'TIPOPRODUTO'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsPrdCODTB3FAT: TWideStringField
      FieldName = 'CODTB3FAT'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsPrdGRUPOPRODUTOS: TWideStringField
      FieldName = 'GRUPOPRODUTOS'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsPrdCODUNDCONTROLE: TWideStringField
      FieldName = 'CODUNDCONTROLE'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object cdsPrdUNDCONTROLE_NOME: TWideStringField
      FieldName = 'UNDCONTROLE_NOME'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsPrdCODUNDCOMPRA: TWideStringField
      FieldName = 'CODUNDCOMPRA'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object cdsPrdUNDCOMPRA_NOME: TWideStringField
      FieldName = 'UNDCOMPRA_NOME'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsPrdCODUNDVENDA: TWideStringField
      FieldName = 'CODUNDVENDA'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object cdsPrdUNDVENDA_NOME: TWideStringField
      FieldName = 'UNDVENDA_NOME'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
  end
  object dtsPrd: TDataSource
    DataSet = cdsPrd
    OnStateChange = dtsPrdStateChange
    Left = 32
    Top = 192
  end
  object sqlPrdDef: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.CODCOLIGADA, A.IDPRD, A.CODFAB, A.NUMNOFABRIC, A.CODTB1' +
      'FAT, A.CODTB2FAT, A.CODTB3FAT, '#13#10#9'   A.CODUNDCONTROLE, A.CODUNDC' +
      'OMPRA, A.CODUNDVENDA, A.RECCREATEDBY, A.RECCREATEDON,'#13#10'A. RECMOD' +
      'IFIEDBY, A.RECMODIFIEDON,'#13#10#9'   C.NOME NOMEFAB, T1.DESCRICAO NOME' +
      'TRIBUTACAO, T2.DESCRICAO TIPOPRODUTO,'#13#10#9'   T3.DESCRICAO GRUPOPRO' +
      'DUTOS, U1.DESCRICAO UNDCONTROLE_NOME,'#13#10#9'   U2.DESCRICAO UNDCOMPR' +
      'A_NOME, U3.DESCRICAO UNDVENDA_NOME'#9'   '#13#10'FROM TPRODUTODEF A'#13#10'LEFT' +
      ' OUTER JOIN TFAB C ON C.CODCOLIGADA = A.CODCOLIGADA AND C.CODFAB' +
      ' = A.CODFAB'#13#10'LEFT OUTER JOIN TTB1 T1 ON T1.CODCOLIGADA = A.CODCO' +
      'LIGADA AND T1.CODTB1FAT = A.CODTB1FAT'#13#10'LEFT OUTER JOIN TTB2 T2 O' +
      'N T2.CODCOLIGADA = A.CODCOLIGADA AND T2.CODTB2FAT = A.CODTB2FAT'#13 +
      #10'LEFT OUTER JOIN TTB3 T3 ON T3.CODCOLIGADA = A.CODCOLIGADA AND T' +
      '3.CODTB3FAT = A.CODTB3FAT'#13#10'LEFT OUTER JOIN TUND U1 ON U1.CODUND ' +
      '= A.CODUNDCONTROLE'#13#10'LEFT OUTER JOIN TUND U2 ON U2.CODUND = A.COD' +
      'UNDCOMPRA'#13#10'LEFT OUTER JOIN TUND U3 ON U3.CODUND = A.CODUNDVENDA'#13 +
      #10'WHERE A.CODCOLIGADA =:CODCOLIGADA'#13#10'AND A.IDPRD =:IDPRD'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 128
    Top = 24
    object sqlPrdDefCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlPrdDefIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlPrdDefCODFAB: TWideStringField
      FieldName = 'CODFAB'
      Size = 15
    end
    object sqlPrdDefNUMNOFABRIC: TWideStringField
      FieldName = 'NUMNOFABRIC'
      Size = 100
    end
    object sqlPrdDefCODTB1FAT: TWideStringField
      FieldName = 'CODTB1FAT'
      Size = 10
    end
    object sqlPrdDefCODTB2FAT: TWideStringField
      FieldName = 'CODTB2FAT'
      Size = 10
    end
    object sqlPrdDefCODTB3FAT: TWideStringField
      FieldName = 'CODTB3FAT'
      Size = 10
    end
    object sqlPrdDefCODUNDCONTROLE: TWideStringField
      FieldName = 'CODUNDCONTROLE'
      Size = 5
    end
    object sqlPrdDefCODUNDCOMPRA: TWideStringField
      FieldName = 'CODUNDCOMPRA'
      Size = 5
    end
    object sqlPrdDefCODUNDVENDA: TWideStringField
      FieldName = 'CODUNDVENDA'
      Size = 5
    end
    object sqlPrdDefRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object sqlPrdDefRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object sqlPrdDefRECMODIFIEDBY: TWideStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object sqlPrdDefRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
    object sqlPrdDefNOMEFAB: TWideStringField
      FieldName = 'NOMEFAB'
      ProviderFlags = []
      Size = 60
    end
    object sqlPrdDefNOMETRIBUTACAO: TWideStringField
      FieldName = 'NOMETRIBUTACAO'
      ProviderFlags = []
      Size = 100
    end
    object sqlPrdDefTIPOPRODUTO: TWideStringField
      FieldName = 'TIPOPRODUTO'
      ProviderFlags = []
      Size = 100
    end
    object sqlPrdDefGRUPOPRODUTOS: TWideStringField
      FieldName = 'GRUPOPRODUTOS'
      ProviderFlags = []
      Size = 100
    end
    object sqlPrdDefUNDCONTROLE_NOME: TWideStringField
      FieldName = 'UNDCONTROLE_NOME'
      ProviderFlags = []
      Size = 50
    end
    object sqlPrdDefUNDCOMPRA_NOME: TWideStringField
      FieldName = 'UNDCOMPRA_NOME'
      ProviderFlags = []
      Size = 50
    end
    object sqlPrdDefUNDVENDA_NOME: TWideStringField
      FieldName = 'UNDVENDA_NOME'
      ProviderFlags = []
      Size = 50
    end
  end
  object dspPrdDef: TDataSetProvider
    DataSet = sqlPrdDef
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspPrdDefGetTableName
    Left = 128
    Top = 80
  end
  object cdsPrdDef: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPrdDef'
    AfterInsert = cdsPrdDefAfterInsert
    OnReconcileError = cdsPrdDefReconcileError
    Left = 128
    Top = 136
    object cdsPrdDefCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsPrdDefIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsPrdDefCODFAB: TWideStringField
      FieldName = 'CODFAB'
      Size = 15
    end
    object cdsPrdDefNUMNOFABRIC: TWideStringField
      FieldName = 'NUMNOFABRIC'
      Size = 100
    end
    object cdsPrdDefCODTB1FAT: TWideStringField
      FieldName = 'CODTB1FAT'
      Size = 10
    end
    object cdsPrdDefCODTB2FAT: TWideStringField
      FieldName = 'CODTB2FAT'
      Size = 10
    end
    object cdsPrdDefCODTB3FAT: TWideStringField
      FieldName = 'CODTB3FAT'
      Size = 10
    end
    object cdsPrdDefCODUNDCONTROLE: TWideStringField
      FieldName = 'CODUNDCONTROLE'
      Size = 5
    end
    object cdsPrdDefCODUNDCOMPRA: TWideStringField
      FieldName = 'CODUNDCOMPRA'
      Size = 5
    end
    object cdsPrdDefCODUNDVENDA: TWideStringField
      FieldName = 'CODUNDVENDA'
      Size = 5
    end
    object cdsPrdDefRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsPrdDefRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object cdsPrdDefRECMODIFIEDBY: TWideStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object cdsPrdDefRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
    object cdsPrdDefNOMEFAB: TWideStringField
      FieldName = 'NOMEFAB'
      ProviderFlags = []
      Size = 60
    end
    object cdsPrdDefNOMETRIBUTACAO: TWideStringField
      FieldName = 'NOMETRIBUTACAO'
      ProviderFlags = []
      Size = 100
    end
    object cdsPrdDefTIPOPRODUTO: TWideStringField
      FieldName = 'TIPOPRODUTO'
      ProviderFlags = []
      Size = 100
    end
    object cdsPrdDefGRUPOPRODUTOS: TWideStringField
      FieldName = 'GRUPOPRODUTOS'
      ProviderFlags = []
      Size = 100
    end
    object cdsPrdDefUNDCONTROLE_NOME: TWideStringField
      FieldName = 'UNDCONTROLE_NOME'
      ProviderFlags = []
      Size = 50
    end
    object cdsPrdDefUNDCOMPRA_NOME: TWideStringField
      FieldName = 'UNDCOMPRA_NOME'
      ProviderFlags = []
      Size = 50
    end
    object cdsPrdDefUNDVENDA_NOME: TWideStringField
      FieldName = 'UNDVENDA_NOME'
      ProviderFlags = []
      Size = 50
    end
  end
  object dtsPrdDef: TDataSource
    DataSet = cdsPrdDef
    OnStateChange = dtsPrdDefStateChange
    Left = 128
    Top = 192
  end
  object sqlFil: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT * '#13#10'FROM TPRDFIL '#13#10'WHERE CODCOLIGADA =:CODCOLIGADA'#13#10'AND I' +
      'DPRD =:IDPRD'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
    Params = <>
    Left = 304
    Top = 144
    object sqlFilCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlFilIDPRD: TIntegerField
      FieldName = 'IDPRD'
      Required = True
    end
    object sqlFilCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
      Required = True
    end
    object sqlFilPRECO: TFMTBCDField
      FieldName = 'PRECO'
      Precision = 15
      Size = 4
    end
    object sqlFilESTOCAVEL: TSmallintField
      FieldName = 'ESTOCAVEL'
      Required = True
    end
    object sqlFilCONSIGNADO: TSmallintField
      FieldName = 'CONSIGNADO'
      Required = True
    end
    object sqlFilPRIORIDADE: TSmallintField
      FieldName = 'PRIORIDADE'
    end
    object sqlFilRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object sqlFilRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object sqlFilRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object sqlFilRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
  end
  object dtsPrdLocInfo: TDataSource
    DataSet = cdsPrdLocInfo
    Left = 208
    Top = 200
  end
  object sqlPrdLocInfo: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'Select CODLOC, SALDFISMIN, SALDOFISMAX, PONTOREPOSICAO'#13#10'From TPR' +
      'DLOCINFO'#13#10'Where TPRDLOCINFO.CODCOLIGADA = :CODCOLPRD '#13#10'     and ' +
      'TPRDLOCINFO.IDPRD = :IDPRD'
    DataSource = dtsPrd
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLPRD'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 208
    Top = 24
    object sqlPrdLocInfoCODLOC: TWideStringField
      FieldName = 'CODLOC'
      Size = 15
    end
    object sqlPrdLocInfoSALDFISMIN: TFMTBCDField
      FieldName = 'SALDFISMIN'
      Precision = 15
      Size = 4
    end
    object sqlPrdLocInfoSALDOFISMAX: TFMTBCDField
      FieldName = 'SALDOFISMAX'
      Precision = 15
      Size = 4
    end
    object sqlPrdLocInfoPONTOREPOSICAO: TFMTBCDField
      FieldName = 'PONTOREPOSICAO'
      Precision = 15
      Size = 4
    end
  end
  object dspPrdLocInfo: TDataSetProvider
    DataSet = sqlPrdLocInfo
    OnGetTableName = dspPrdLocInfoGetTableName
    Left = 208
    Top = 80
  end
  object cdsPrdLocInfo: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPrdLocInfo'
    OnReconcileError = cdsPrdLocInfoReconcileError
    Left = 208
    Top = 144
    object cdsPrdLocInfoCODLOC: TWideStringField
      FieldName = 'CODLOC'
      Size = 15
    end
    object cdsPrdLocInfoSALDFISMIN: TFMTBCDField
      FieldName = 'SALDFISMIN'
      Precision = 15
      Size = 4
    end
    object cdsPrdLocInfoSALDOFISMAX: TFMTBCDField
      FieldName = 'SALDOFISMAX'
      Precision = 15
      Size = 4
    end
    object cdsPrdLocInfoPONTOREPOSICAO: TFMTBCDField
      FieldName = 'PONTOREPOSICAO'
      Precision = 15
      Size = 4
    end
  end
  object cdsParcelasFinan: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspParcelasFinan'
    OnReconcileError = cdsParcelasFinanReconcileError
    Left = 600
    Top = 40
    object cdsParcelasFinanCODCOLPRD: TFMTBCDField
      FieldName = 'CODCOLPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsParcelasFinanIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsParcelasFinanIDPARC: TFMTBCDField
      DisplayLabel = 'Parcela'
      FieldName = 'IDPARC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsParcelasFinanPERCENTUAL: TFMTBCDField
      DisplayLabel = 'Percentual'
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsParcelasFinanVENCIMENTO: TSQLTimeStampField
      DisplayLabel = 'Vencimento'
      FieldName = 'VENCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dtsParcelasFinan: TDataSource
    DataSet = cdsParcelasFinan
    Left = 692
    Top = 40
  end
  object sqlPrdCRM: TSQLDataSet
    CommandText = 
      'SELECT * FROM CRMPRODUTO '#13#10'WHERE CODCOLPRD =:CODCOLPRD AND'#13#10'IDPR' +
      'D =:IDPRD'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLPRD'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 424
    Top = 200
    object sqlPrdCRMCODCOLPRD: TFMTBCDField
      FieldName = 'CODCOLPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlPrdCRMIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlPrdCRMGERAFINANCEIRO: TFMTBCDField
      FieldName = 'GERAFINANCEIRO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPrdCRMGERAFOLHA: TFMTBCDField
      FieldName = 'GERAFOLHA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPrdCRMPARCFINANCEIRO: TFMTBCDField
      FieldName = 'PARCFINANCEIRO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPrdCRMPARCFOLHA: TFMTBCDField
      FieldName = 'PARCFOLHA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPrdCRMVENCFINANCEIRO: TSQLTimeStampField
      FieldName = 'VENCFINANCEIRO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPrdCRMVENCFOLHA: TSQLTimeStampField
      FieldName = 'VENCFOLHA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPrdCRMCODINTERNO: TWideStringField
      FieldName = 'CODINTERNO'
      ProviderFlags = [pfInUpdate]
      Size = 6
    end
    object sqlPrdCRMCODINTERNODESC: TWideStringField
      FieldName = 'CODINTERNODESC'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
    object sqlPrdCRMDESCRICAOEVENTO: TWideStringField
      FieldName = 'DESCRICAOEVENTO'
      Size = 200
    end
    object sqlPrdCRMCODTDO: TWideStringField
      FieldName = 'CODTDO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPrdCRMCODTDODESC: TWideStringField
      FieldName = 'CODTDODESC'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlPrdCRMCODIGO: TWideStringField
      FieldName = 'CODIGO'
      Size = 4
    end
    object sqlPrdCRMPERCENTUALDESCONTO: TFMTBCDField
      FieldName = 'PERCENTUALDESCONTO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlPrdCRMNUMEROPARCELAS: TFMTBCDField
      FieldName = 'NUMEROPARCELAS'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPrdCRMOBRIGATORIOANEXO: TFMTBCDField
      FieldName = 'OBRIGATORIOANEXO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
  end
  object dspPrdCRM: TDataSetProvider
    DataSet = sqlPrdCRM
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspPrdCRMGetTableName
    Left = 496
    Top = 200
  end
  object cdsPrdCRM: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPrdCRM'
    OnReconcileError = cdsPrdCRMReconcileError
    Left = 584
    Top = 200
    object cdsPrdCRMCODCOLPRD: TFMTBCDField
      FieldName = 'CODCOLPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsPrdCRMIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsPrdCRMGERAFINANCEIRO: TFMTBCDField
      FieldName = 'GERAFINANCEIRO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPrdCRMGERAFOLHA: TFMTBCDField
      FieldName = 'GERAFOLHA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPrdCRMPARCFINANCEIRO: TFMTBCDField
      FieldName = 'PARCFINANCEIRO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPrdCRMPARCFOLHA: TFMTBCDField
      FieldName = 'PARCFOLHA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPrdCRMVENCFINANCEIRO: TSQLTimeStampField
      FieldName = 'VENCFINANCEIRO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPrdCRMVENCFOLHA: TSQLTimeStampField
      FieldName = 'VENCFOLHA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPrdCRMCODINTERNO: TWideStringField
      FieldName = 'CODINTERNO'
      ProviderFlags = [pfInUpdate]
      Size = 6
    end
    object cdsPrdCRMCODINTERNODESC: TWideStringField
      FieldName = 'CODINTERNODESC'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
    object cdsPrdCRMDESCRICAOEVENTO: TWideStringField
      FieldName = 'DESCRICAOEVENTO'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
    object cdsPrdCRMCODTDO: TWideStringField
      FieldName = 'CODTDO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPrdCRMCODTDODESC: TWideStringField
      FieldName = 'CODTDODESC'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsPrdCRMCODIGO: TWideStringField
      FieldName = 'CODIGO'
      Size = 4
    end
    object cdsPrdCRMPERCENTUALDESCONTO: TFMTBCDField
      FieldName = 'PERCENTUALDESCONTO'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsPrdCRMNUMEROPARCELAS: TFMTBCDField
      FieldName = 'NUMEROPARCELAS'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPrdCRMOBRIGATORIOANEXO: TFMTBCDField
      FieldName = 'OBRIGATORIOANEXO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
  end
  object sqlParcelasFinan: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMPARCELASFINAN'#13#10'WHERE CODCOLPRD =:CODCOLPRD AND'#13 +
      #10'IDPRD =:IDPRD'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLPRD'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 416
    Top = 40
    object sqlParcelasFinanCODCOLPRD: TFMTBCDField
      FieldName = 'CODCOLPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlParcelasFinanIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlParcelasFinanIDPARC: TFMTBCDField
      FieldName = 'IDPARC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlParcelasFinanPERCENTUAL: TFMTBCDField
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlParcelasFinanVENCIMENTO: TSQLTimeStampField
      FieldName = 'VENCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dspParcelasFinan: TDataSetProvider
    DataSet = sqlParcelasFinan
    UpdateMode = upWhereKeyOnly
    Left = 504
    Top = 40
  end
  object dtsPrdCRM: TDataSource
    DataSet = cdsPrdCRM
    OnStateChange = dtsPrdCRMStateChange
    Left = 656
    Top = 200
  end
  object sqlParcelasFolha: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMPARCELASFOLHA'#13#10'WHERE CODCOLPRD =:CODCOLPRD AND'#13 +
      #10'IDPRD =:IDPRD'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLPRD'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 416
    Top = 104
    object sqlParcelasFolhaCODCOLPRD: TFMTBCDField
      FieldName = 'CODCOLPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlParcelasFolhaIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlParcelasFolhaIDPARC: TFMTBCDField
      FieldName = 'IDPARC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlParcelasFolhaPERCENTUAL: TFMTBCDField
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlParcelasFolhaVENCIMENTO: TSQLTimeStampField
      FieldName = 'VENCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dspParcelasFolha: TDataSetProvider
    DataSet = sqlParcelasFolha
    UpdateMode = upWhereKeyOnly
    Left = 504
    Top = 104
  end
  object cdsParcelasFolha: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspParcelasFolha'
    Left = 600
    Top = 104
    object cdsParcelasFolhaCODCOLPRD: TFMTBCDField
      FieldName = 'CODCOLPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsParcelasFolhaIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsParcelasFolhaIDPARC: TFMTBCDField
      DisplayLabel = 'Parcela'
      FieldName = 'IDPARC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsParcelasFolhaPERCENTUAL: TFMTBCDField
      DisplayLabel = 'Percentual'
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsParcelasFolhaVENCIMENTO: TSQLTimeStampField
      DisplayLabel = 'Vencimento'
      FieldName = 'VENCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dtsParcelasFolha: TDataSource
    DataSet = cdsParcelasFolha
    Left = 688
    Top = 104
  end
  object sqlDescontoFilial: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*,B.NOMEFANTASIA'#13#10'FROM CRMDESCONTOFILIAL A'#13#10'INNER JOIN ' +
      'GFILIAL B ON A.CODCOLIGADA ='#13#10'B.CODCOLIGADA AND A.CODFILIAL = B.' +
      'CODFILIAL'#13#10'WHERE A.CODCOLIGADA =:CODCOLIGADA'#13#10'AND A.IDPRD =:IDPR' +
      'D'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 120
    Top = 304
    object sqlDescontoFilialCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlDescontoFilialIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      Required = True
      Precision = 32
    end
    object sqlDescontoFilialCODFILIAL: TFMTBCDField
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlDescontoFilialDESCONTO: TFMTBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'DESCONTO'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object sqlDescontoFilialNOMEFANTASIA: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 100
    end
  end
  object dspDescontoFilial: TDataSetProvider
    DataSet = sqlDescontoFilial
    UpdateMode = upWhereKeyOnly
    Left = 224
    Top = 304
  end
  object cdsDescontoFilial: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspDescontoFilial'
    AfterInsert = cdsDescontoFilialAfterInsert
    OnReconcileError = cdsDescontoFilialReconcileError
    Left = 320
    Top = 304
    object cdsDescontoFilialCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsDescontoFilialIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsDescontoFilialCODFILIAL: TFMTBCDField
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsDescontoFilialDESCONTO: TFMTBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'DESCONTO'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsDescontoFilialNOMEFANTASIA: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 100
    end
  end
  object dtsDescontoFilial: TDataSource
    DataSet = cdsDescontoFilial
    Left = 416
    Top = 304
  end
end
