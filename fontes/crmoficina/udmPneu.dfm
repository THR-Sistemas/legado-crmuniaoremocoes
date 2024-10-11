object dmPneu: TdmPneu
  OldCreateOrder = False
  Height = 458
  Width = 620
  object dspPneu: TDataSetProvider
    DataSet = sqlPneu
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspPneuGetTableName
    Left = 126
    Top = 22
  end
  object cdsPneu: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspPneu'
    AfterInsert = cdsPneuAfterInsert
    BeforePost = cdsPneuBeforePost
    AfterApplyUpdates = cdsPneuAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsPneuIDCRMPNEU: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMPNEU'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsPneuNUMEROFOGO: TWideStringField
      Tag = 1
      DisplayLabel = 'N'#186' Fogo'
      FieldName = 'NUMEROFOGO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object cdsPneuSERIE: TWideStringField
      Tag = 1
      DisplayLabel = 'S'#233'rie'
      FieldName = 'SERIE'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsPneuIDCRMMARCAPNEU: TFMTBCDField
      FieldName = 'IDCRMMARCAPNEU'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuIDCRMTIPO: TFMTBCDField
      FieldName = 'IDCRMTIPO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuIDCRMDIMENSAO: TFMTBCDField
      FieldName = 'IDCRMDIMENSAO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuIDCRMDESENHO: TFMTBCDField
      FieldName = 'IDCRMDESENHO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuIDCRMTIPOAVARIA: TFMTBCDField
      FieldName = 'IDCRMTIPOAVARIA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuLOCAL: TWideStringField
      FieldName = 'LOCAL'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPneuFLAGPNEUNOVO: TWideStringField
      FieldName = 'FLAGPNEUNOVO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsPneuFLAGPNEUJAUTILIZACAO: TWideStringField
      FieldName = 'FLAGPNEUJAUTILIZACAO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsPneuNUMEROVIDAS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'N'#186' Vidas'
      FieldName = 'NUMEROVIDAS'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuKMACUMULADA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'KM Acumulada'
      FieldName = 'KMACUMULADA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuGASTORECAPAGEM: TFMTBCDField
      FieldName = 'GASTORECAPAGEM'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsPneuGASTOBORRACHARIA: TFMTBCDField
      FieldName = 'GASTOBORRACHARIA'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsPneuTIPOBORRACHA: TWideStringField
      FieldName = 'TIPOBORRACHA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsPneuCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsPneuDATACOMPRA: TSQLTimeStampField
      FieldName = 'DATACOMPRA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPneuNOTAFISCAL: TWideStringField
      FieldName = 'NOTAFISCAL'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPneuPRECO: TFMTBCDField
      FieldName = 'PRECO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsPneuCUSTOREPOSICAO: TFMTBCDField
      FieldName = 'CUSTOREPOSICAO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsPneuDOT: TWideStringField
      FieldName = 'DOT'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPneuTEMPOGARANTIA: TFMTBCDField
      FieldName = 'TEMPOGARANTIA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsPneuSTATUS: TWideStringField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsPneuIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuPOSICAOOBJETO: TFMTBCDField
      FieldName = 'POSICAOOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuDESCRICAOMARCA: TWideStringField
      Tag = 1
      DisplayLabel = 'Marca'
      FieldName = 'DESCRICAOMARCA'
      ProviderFlags = []
      Size = 50
    end
    object cdsPneuDESCRICAOTIPO: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'DESCRICAOTIPO'
      ProviderFlags = []
      Size = 50
    end
    object cdsPneuDESCRICAODIMENSAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Dimens'#227'o'
      FieldName = 'DESCRICAODIMENSAO'
      ProviderFlags = []
      Size = 50
    end
    object cdsPneuDESCRICAODESENHO: TWideStringField
      Tag = 1
      DisplayLabel = 'Desenho'
      FieldName = 'DESCRICAODESENHO'
      ProviderFlags = []
      Size = 50
    end
    object cdsPneuDESCRICAOAVARIA: TWideStringField
      Tag = 1
      DisplayLabel = 'Avaria'
      FieldName = 'DESCRICAOAVARIA'
      ProviderFlags = []
      Size = 50
    end
    object cdsPneuDESCRICAOSTATUS: TWideStringField
      Tag = 1
      DisplayLabel = 'Status'
      FieldName = 'DESCRICAOSTATUS'
      ProviderFlags = []
      Size = 13
    end
    object cdsPneuDESCRICAOLOCALIZACAO: TWideStringField
      FieldName = 'DESCRICAOLOCALIZACAO'
      ProviderFlags = []
      Size = 50
    end
    object cdsPneuNOMEFORNECEDOR: TWideStringField
      FieldName = 'NOMEFORNECEDOR'
      ProviderFlags = []
      Size = 100
    end
    object cdsPneuIDCRMMODELOPNEU: TFMTBCDField
      FieldName = 'IDCRMMODELOPNEU'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuESTEPEATIVO: TFMTBCDField
      FieldName = 'ESTEPEATIVO'
      ProviderFlags = []
      Precision = 32
    end
    object cdsPneuCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsPneuDESCRICAOFILIAL: TWideStringField
      FieldName = 'DESCRICAOFILIAL'
      ProviderFlags = []
      Size = 100
    end
  end
  object sqlPneu: TSQLDataSet
    CommandText = 
      'SELECT A.*,'#13#10'      B.NOMEFANTASIA NOMEFORNECEDOR,'#13#10'       C.DESC' +
      'RICAO DESCRICAOMARCA,'#13#10'       D.DESCRICAO DESCRICAOTIPO,'#13#10'      ' +
      ' E.DESCRICAO DESCRICAODIMENSAO,'#13#10'       F.DESCRICAO DESCRICAODES' +
      'ENHO,'#13#10'       G.DESCRICAO DESCRICAOAVARIA,'#13#10'       CASE NVL(A.ST' +
      'ATUS, '#39#39#39#39')'#13#10'         WHEN '#39'E'#39' THEN '#39'ESTOQUE'#39#13#10'         WHEN '#39'S'#39 +
      ' THEN '#39'SUCATA'#39#13#10'         WHEN '#39'R'#39' THEN '#39'RECAPAGEM'#39#13#10'         WHE' +
      'N '#39'B'#39' THEN '#39'BORRACHARIA'#39#13#10'         WHEN '#39'O'#39' THEN '#39'EM OPERA'#199#195'O'#39#13#10 +
      '         ELSE '#39'N'#195'O DEFINIDO'#39#13#10'       END AS DESCRICAOSTATUS,'#13#10'  ' +
      '     H.DESCRICAO DESCRICAOLOCALIZACAO,'#13#10'A.CODFILIAL, '#13#10'I.NOMEFAN' +
      'TASIA DESCRICAOFILIAL'#13#10'  FROM CRMPNEU A '#13#10'INNER JOIN CRMMARCAPNE' +
      'U C ON  ((A.CODCOLIGADA = C.CODCOLIGADA) OR (C.CODCOLIGADA = 0))' +
      #13#10'                                                     AND A.IDC' +
      'RMMARCAPNEU = C.IDCRMMARCAPNEU'#13#10'INNER JOIN CRMTIPOPNEU D ON  ((A' +
      '.CODCOLIGADA = D.CODCOLIGADA) OR (D.CODCOLIGADA = 0))'#13#10'         ' +
      '                                            AND A.IDCRMTIPO = D.' +
      'IDCRMTIPOPNEU'#13#10'INNER JOIN  CRMDIMENSAOPNEU E ON ((A.CODCOLIGADA ' +
      '= E.CODCOLIGADA) OR (E.CODCOLIGADA = 0))'#13#10'                      ' +
      '                               AND A.IDCRMDIMENSAO = E.IDCRMDIME' +
      'NSAOPNEU'#13#10'INNER JOIN CRMDESENHOPNEU F ON ((A.CODCOLIGADA = F.COD' +
      'COLIGADA) OR (F.CODCOLIGADA = 0))'#13#10'                             ' +
      '                        AND A.IDCRMDESENHO = F.IDCRMDESENHOPNEU'#13 +
      #10'LEFT OUTER JOIN CRMAVARIAPNEU G ON ((A.CODCOLIGADA = G.CODCOLIG' +
      'ADA) OR (G.CODCOLIGADA = 0)) AND A.IDCRMTIPOAVARIA = G.IDCRMAVAR' +
      'IAPNEU'#13#10'LEFT OUTER JOIN CRMOBJETO H ON ((A.CODCOLIGADA = H.CODCO' +
      'LIGADA) OR (H.CODCOLIGADA = 0)) AND A.IDCRMOBJETO = H.IDCRMOBJET' +
      'O'#13#10'LEFT OUTER JOIN FCFO B ON ((A.CODCOLIGADA = B.CODCOLIGADA) OR' +
      ' (B.CODCOLIGADA = 0)) AND A.CODCFO = B.CODCFO'#13#10'LEFT OUTER JOIN G' +
      'FILIAL I ON A.CODCOLIGADA = I.CODCOLIGADA AND A.CODFILIAL = I.CO' +
      'DFILIAL'#13#10'WHERE ((A.CODCOLIGADA = :PCODCOLIGADA) OR (A.CODCOLIGAD' +
      'A = 0))'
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
    object sqlPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlPneuIDCRMPNEU: TFMTBCDField
      FieldName = 'IDCRMPNEU'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlPneuNUMEROFOGO: TWideStringField
      FieldName = 'NUMEROFOGO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlPneuSERIE: TWideStringField
      FieldName = 'SERIE'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlPneuIDCRMMARCAPNEU: TFMTBCDField
      FieldName = 'IDCRMMARCAPNEU'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuIDCRMTIPO: TFMTBCDField
      FieldName = 'IDCRMTIPO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuIDCRMDIMENSAO: TFMTBCDField
      FieldName = 'IDCRMDIMENSAO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuIDCRMDESENHO: TFMTBCDField
      FieldName = 'IDCRMDESENHO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuIDCRMTIPOAVARIA: TFMTBCDField
      FieldName = 'IDCRMTIPOAVARIA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuLOCAL: TWideStringField
      FieldName = 'LOCAL'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPneuFLAGPNEUNOVO: TWideStringField
      FieldName = 'FLAGPNEUNOVO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlPneuFLAGPNEUJAUTILIZACAO: TWideStringField
      FieldName = 'FLAGPNEUJAUTILIZACAO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlPneuNUMEROVIDAS: TFMTBCDField
      FieldName = 'NUMEROVIDAS'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuKMACUMULADA: TFMTBCDField
      FieldName = 'KMACUMULADA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuGASTORECAPAGEM: TFMTBCDField
      FieldName = 'GASTORECAPAGEM'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlPneuGASTOBORRACHARIA: TFMTBCDField
      FieldName = 'GASTOBORRACHARIA'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlPneuTIPOBORRACHA: TWideStringField
      FieldName = 'TIPOBORRACHA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlPneuCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlPneuDATACOMPRA: TSQLTimeStampField
      FieldName = 'DATACOMPRA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPneuNOTAFISCAL: TWideStringField
      FieldName = 'NOTAFISCAL'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPneuPRECO: TFMTBCDField
      FieldName = 'PRECO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlPneuCUSTOREPOSICAO: TFMTBCDField
      FieldName = 'CUSTOREPOSICAO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlPneuDOT: TWideStringField
      FieldName = 'DOT'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPneuTEMPOGARANTIA: TFMTBCDField
      FieldName = 'TEMPOGARANTIA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlPneuSTATUS: TWideStringField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlPneuIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuPOSICAOOBJETO: TFMTBCDField
      FieldName = 'POSICAOOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuDESCRICAOMARCA: TWideStringField
      FieldName = 'DESCRICAOMARCA'
      ProviderFlags = []
      Size = 50
    end
    object sqlPneuDESCRICAOTIPO: TWideStringField
      FieldName = 'DESCRICAOTIPO'
      ProviderFlags = []
      Size = 50
    end
    object sqlPneuDESCRICAODIMENSAO: TWideStringField
      FieldName = 'DESCRICAODIMENSAO'
      ProviderFlags = []
      Size = 50
    end
    object sqlPneuDESCRICAODESENHO: TWideStringField
      FieldName = 'DESCRICAODESENHO'
      ProviderFlags = []
      Size = 50
    end
    object sqlPneuDESCRICAOAVARIA: TWideStringField
      FieldName = 'DESCRICAOAVARIA'
      ProviderFlags = []
      Size = 50
    end
    object sqlPneuDESCRICAOSTATUS: TWideStringField
      FieldName = 'DESCRICAOSTATUS'
      ProviderFlags = []
      Size = 12
    end
    object sqlPneuDESCRICAOLOCALIZACAO: TWideStringField
      FieldName = 'DESCRICAOLOCALIZACAO'
      ProviderFlags = []
      Size = 50
    end
    object sqlPneuNOMEFORNECEDOR: TWideStringField
      FieldName = 'NOMEFORNECEDOR'
      ProviderFlags = []
      Size = 100
    end
    object sqlPneuIDCRMMODELOPNEU: TFMTBCDField
      FieldName = 'IDCRMMODELOPNEU'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuESTEPEATIVO: TFMTBCDField
      FieldName = 'ESTEPEATIVO'
      ProviderFlags = []
      Precision = 32
    end
    object sqlPneuCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlPneuDESCRICAOFILIAL: TWideStringField
      FieldName = 'DESCRICAOFILIAL'
      ProviderFlags = []
      Size = 100
    end
  end
  object dtsPneu: TDataSource
    DataSet = cdsPneu
    OnStateChange = dtsPneuStateChange
    OnDataChange = dtsPneuDataChange
    Left = 295
    Top = 22
  end
  object dspHistorico: TDataSetProvider
    DataSet = sqlHistorico
    Left = 126
    Top = 86
  end
  object cdsHistorico: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspHistorico'
    AfterInsert = cdsPneuAfterInsert
    BeforePost = cdsPneuBeforePost
    AfterApplyUpdates = cdsPneuAfterApplyUpdates
    Left = 211
    Top = 86
    object cdsHistoricoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsHistoricoIDCRMPNEUHISTORICO: TFMTBCDField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMPNEUHISTORICO'
      Required = True
      Precision = 32
    end
    object cdsHistoricoIDCRMPNEU: TFMTBCDField
      FieldName = 'IDCRMPNEU'
      Required = True
      Precision = 32
    end
    object cdsHistoricoSTATUSANTIGO: TWideStringField
      DisplayLabel = 'Status Antigo'
      FieldName = 'STATUSANTIGO'
      Size = 1
    end
    object cdsHistoricoSTATUSNOVO: TWideStringField
      DisplayLabel = 'Status Novo'
      FieldName = 'STATUSNOVO'
      Size = 1
    end
    object cdsHistoricoDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsHistoricoUSUARIO: TWideStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USUARIO'
      Size = 50
    end
    object cdsHistoricoDESCRICAOANTIGO: TWideStringField
      FieldName = 'DESCRICAOANTIGO'
      Size = 75
    end
    object cdsHistoricoDESCRICAONOVO: TWideStringField
      FieldName = 'DESCRICAONOVO'
      Size = 75
    end
    object cdsHistoricoKMACUMULADA: TFMTBCDField
      DisplayLabel = 'KM Acumulada'
      FieldName = 'KMACUMULADA'
      Precision = 32
    end
    object cdsHistoricoPOSICAOANTIGA: TFMTBCDField
      DisplayLabel = 'Posi'#231#227'o Antiga'
      FieldName = 'POSICAOANTIGA'
      Precision = 32
    end
    object cdsHistoricoPOSICAONOVA: TFMTBCDField
      DisplayLabel = 'Posi'#231#227'o Nova'
      FieldName = 'POSICAONOVA'
      Precision = 32
    end
    object cdsHistoricoOBJETOANTIGO: TFMTBCDField
      DisplayLabel = 'Objeto Antigo'
      FieldName = 'OBJETOANTIGO'
      Precision = 32
    end
    object cdsHistoricoOBJETONOVO: TFMTBCDField
      DisplayLabel = 'Objeto Novo'
      FieldName = 'OBJETONOVO'
      Precision = 32
    end
    object cdsHistoricoDESCRICAOOBJETOANTIGO: TWideStringField
      DisplayLabel = 'Objeto Antigo'
      FieldName = 'DESCRICAOOBJETOANTIGO'
      Size = 50
    end
    object cdsHistoricoDESCRICAOOBJETONOVO: TWideStringField
      DisplayLabel = 'Objeto Novo'
      FieldName = 'DESCRICAOOBJETONOVO'
      Size = 50
    end
    object cdsHistoricoIDTIPORECAPAGEM: TFMTBCDField
      FieldName = 'IDTIPORECAPAGEM'
      Precision = 32
    end
    object cdsHistoricoTIPORECAPAGEM: TWideStringField
      DisplayLabel = 'Tipo de Recapagem'
      FieldName = 'TIPORECAPAGEM'
      Size = 250
    end
  end
  object sqlHistorico: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       (SELECT G.NOME FROM CRMOBJETO X INNER JOIN G' +
      'CCUSTO G ON G.CODCOLIGADA = X.CODCOLIGADA AND G.CODCCUSTO = X.CO' +
      'DCCUSTO '#13#10'        WHERE X.CODCOLIGADA = A.CODCOLIGADA AND X.IDCR' +
      'MOBJETO = OBJETOANTIGO) DESCRICAOOBJETOANTIGO,'#13#10'       (SELECT G' +
      '.NOME FROM CRMOBJETO X INNER JOIN GCCUSTO G ON G.CODCOLIGADA = X' +
      '.CODCOLIGADA AND G.CODCCUSTO = X.CODCCUSTO'#13#10'        WHERE X.CODC' +
      'OLIGADA = A.CODCOLIGADA AND X.IDCRMOBJETO = OBJETONOVO) DESCRICA' +
      'OOBJETONOVO,'#13#10'      (SELECT B.DESCRICAO FROM CRMTIPORECAPAGEM B ' +
      'WHERE B.CODCOLIGADA = 0 AND A.IDTIPORECAPAGEM = B.IDTIPORECAPAGE' +
      'M) TIPORECAPAGEM'#13#10'  FROM CRMPNEUHISTORICO A'#13#10' WHERE ((A.CODCOLIG' +
      'ADA = :PCODCOLIGADA) OR (A.CODCOLIGADA = 0))'#13#10'      AND A.IDCRMP' +
      'NEU = :PIDCRMPNEU'#13#10'ORDER BY A.IDCRMPNEUHISTORICO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PIDCRMPNEU'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 86
    object sqlHistoricoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlHistoricoIDCRMPNEUHISTORICO: TFMTBCDField
      FieldName = 'IDCRMPNEUHISTORICO'
      Required = True
      Precision = 32
    end
    object sqlHistoricoIDCRMPNEU: TFMTBCDField
      FieldName = 'IDCRMPNEU'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlHistoricoSTATUSANTIGO: TWideStringField
      FieldName = 'STATUSANTIGO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlHistoricoSTATUSNOVO: TWideStringField
      FieldName = 'STATUSNOVO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlHistoricoDATA: TSQLTimeStampField
      FieldName = 'DATA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHistoricoUSUARIO: TWideStringField
      FieldName = 'USUARIO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlHistoricoDESCRICAOANTIGO: TWideStringField
      FieldName = 'DESCRICAOANTIGO'
      ProviderFlags = [pfInUpdate]
      Size = 75
    end
    object sqlHistoricoDESCRICAONOVO: TWideStringField
      FieldName = 'DESCRICAONOVO'
      ProviderFlags = [pfInUpdate]
      Size = 75
    end
    object sqlHistoricoKMACUMULADA: TFMTBCDField
      FieldName = 'KMACUMULADA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlHistoricoPOSICAOANTIGA: TFMTBCDField
      FieldName = 'POSICAOANTIGA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlHistoricoPOSICAONOVA: TFMTBCDField
      FieldName = 'POSICAONOVA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlHistoricoOBJETOANTIGO: TFMTBCDField
      FieldName = 'OBJETOANTIGO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlHistoricoOBJETONOVO: TFMTBCDField
      FieldName = 'OBJETONOVO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlHistoricoDESCRICAOOBJETOANTIGO: TWideStringField
      FieldName = 'DESCRICAOOBJETOANTIGO'
      ProviderFlags = []
      Size = 50
    end
    object sqlHistoricoDESCRICAOOBJETONOVO: TWideStringField
      FieldName = 'DESCRICAOOBJETONOVO'
      ProviderFlags = []
      Size = 50
    end
    object sqlHistoricoIDTIPORECAPAGEM: TFMTBCDField
      FieldName = 'IDTIPORECAPAGEM'
      Precision = 32
    end
    object sqlHistoricoTIPORECAPAGEM: TWideStringField
      DisplayLabel = 'Tipo de Recapagem'
      FieldName = 'TIPORECAPAGEM'
      Size = 250
    end
  end
  object dsHistorico: TDataSource
    DataSet = cdsHistorico
    OnStateChange = dtsPneuStateChange
    Left = 295
    Top = 86
  end
  object dspVidas: TDataSetProvider
    DataSet = sqlVidas
    Left = 126
    Top = 150
  end
  object cdsVidas: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspVidas'
    AfterInsert = cdsPneuAfterInsert
    BeforePost = cdsPneuBeforePost
    AfterApplyUpdates = cdsPneuAfterApplyUpdates
    Left = 211
    Top = 150
    object cdsVidasCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsVidasIDCRMPNEUHISTORICOVIDA: TFMTBCDField
      FieldName = 'IDCRMPNEUHISTORICOVIDA'
      Required = True
      Precision = 32
    end
    object cdsVidasIDCRMPNEU: TFMTBCDField
      FieldName = 'IDCRMPNEU'
      Required = True
      Precision = 32
    end
    object cdsVidasVIDA: TWideStringField
      Tag = 1
      DisplayLabel = 'Vida'
      FieldName = 'VIDA'
      Size = 10
    end
    object cdsVidasINDICADOR: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Indicador'
      FieldName = 'INDICADOR'
      Precision = 32
    end
    object cdsVidasCODUND: TWideStringField
      Tag = 1
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 10
    end
    object cdsVidasDATA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Encerramento'
      FieldName = 'DATA'
    end
    object cdsVidasUSUARIO: TWideStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Encerramento'
      FieldName = 'USUARIO'
      Size = 50
    end
    object cdsVidasTIPORECAPAGEM: TWideStringField
      DisplayLabel = 'Tipo de Recapagem'
      FieldName = 'TIPORECAPAGEM'
      Size = 250
    end
  end
  object sqlVidas: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'      (SELECT B.DESCRICAO FROM CRMTIPORECAPAGEM B W' +
      'HERE B.CODCOLIGADA = 0 AND A.IDTIPORECAPAGEM = B.IDTIPORECAPAGEM' +
      ')  TIPORECAPAGEM'#13#10'FROM CRMPNEUHISTORICOVIDA A'#13#10' WHERE A.CODCOLIG' +
      'ADA = :CODCOLIGADA'#13#10'   AND A.IDCRMPNEU = :IDCRMPNEU'#13#10'ORDER BY A.' +
      'IDCRMPNEUHISTORICOVIDA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMPNEU'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 150
    object sqlVidasCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlVidasIDCRMPNEUHISTORICOVIDA: TFMTBCDField
      FieldName = 'IDCRMPNEUHISTORICOVIDA'
      Required = True
      Precision = 32
    end
    object sqlVidasIDCRMPNEU: TFMTBCDField
      FieldName = 'IDCRMPNEU'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlVidasVIDA: TWideStringField
      FieldName = 'VIDA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlVidasINDICADOR: TFMTBCDField
      FieldName = 'INDICADOR'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlVidasCODUND: TWideStringField
      FieldName = 'CODUND'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlVidasDATA: TSQLTimeStampField
      FieldName = 'DATA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlVidasUSUARIO: TWideStringField
      FieldName = 'USUARIO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlVidasTIPORECAPAGEM: TWideStringField
      FieldName = 'TIPORECAPAGEM'
      Size = 250
    end
  end
  object dsVidas: TDataSource
    DataSet = cdsVidas
    OnStateChange = dtsPneuStateChange
    Left = 295
    Top = 150
  end
  object qryModeloPneu: TSQLQuery
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMMARCAPNEU'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT IDCRMMARCAPNEU, IDCRMMODELOPNEU, DESCRICAO'
      'FROM CRMMODELOPNEU'
      'WHERE CODCOLIGADA =:CODCOLIGADA'
      'AND IDCRMMARCAPNEU =:IDCRMMARCAPNEU')
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 224
    object qryModeloPneuDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 250
    end
    object qryModeloPneuIDCRMMARCAPNEU: TFMTBCDField
      FieldName = 'IDCRMMARCAPNEU'
      Required = True
      Precision = 32
    end
    object qryModeloPneuIDCRMMODELOPNEU: TFMTBCDField
      FieldName = 'IDCRMMODELOPNEU'
      Required = True
      Precision = 32
    end
  end
  object dtsModeloPneu: TDataSource
    DataSet = qryModeloPneu
    Left = 136
    Top = 224
  end
  object sqlAbastecimento: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * '#13#10'FROM CRMPNEUINDICADOR'#13#10'WHERE CODCOLIGADA =:CODCOLIGAD' +
      'A'#13#10'AND IDCRMPNEU =:IDCRMPNEU'#13#10'ORDER BY IDCRMIMPORTACAO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftFMTBcd
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftFMTBcd
        Name = 'IDCRMPNEU'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 56
    Top = 288
    object sqlAbastecimentoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlAbastecimentoIDCRMPNEU: TFMTBCDField
      FieldName = 'IDCRMPNEU'
      Required = True
      Precision = 32
    end
    object sqlAbastecimentoIDCRMIMPORTACAO: TFMTBCDField
      FieldName = 'IDCRMIMPORTACAO'
      Precision = 32
    end
    object sqlAbastecimentoKM: TFMTBCDField
      FieldName = 'KM'
      Precision = 15
      Size = 4
    end
  end
  object dspAbastecimento: TDataSetProvider
    DataSet = sqlAbastecimento
    Left = 152
    Top = 288
  end
  object cdsAbastecimento: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspAbastecimento'
    Left = 256
    Top = 288
    object cdsAbastecimentoCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsAbastecimentoIDCRMPNEU: TFMTBCDField
      DisplayLabel = 'Id. Pneu'
      FieldName = 'IDCRMPNEU'
      Required = True
      Precision = 32
    end
    object cdsAbastecimentoIDCRMIMPORTACAO: TFMTBCDField
      DisplayLabel = 'Id. Importa'#231#227'o'
      FieldName = 'IDCRMIMPORTACAO'
      Precision = 32
    end
    object cdsAbastecimentoKM: TFMTBCDField
      DisplayLabel = 'Km'
      FieldName = 'KM'
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
  end
  object dtsAbastecimento: TDataSource
    DataSet = cdsAbastecimento
    Left = 352
    Top = 288
  end
  object qryKM: TSQLQuery
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMPNEU'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT X.* '
      'FROM ('
      '  SELECT KMACUMULADA KM'
      '  FROM CRMPNEUHISTORICO'
      '  WHERE CODCOLIGADA =:CODCOLIGADA'
      '  AND IDCRMPNEU =:IDCRMPNEU'
      '  ORDER BY IDCRMPNEUHISTORICO DESC'
      ') X'
      'WHERE ROWNUM = 1')
    SQLConnection = dmPrincipal.Conn
    Left = 56
    Top = 360
    object qryKMKM: TFMTBCDField
      FieldName = 'KM'
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
  end
  object dtsKM: TDataSource
    DataSet = qryKM
    Left = 136
    Top = 360
  end
end
