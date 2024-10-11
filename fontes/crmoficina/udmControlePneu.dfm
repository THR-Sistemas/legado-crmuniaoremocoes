object dmControlePneu: TdmControlePneu
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 369
  Width = 660
  object dspPneu: TDataSetProvider
    DataSet = sqlPneu
    Left = 160
    Top = 34
  end
  object cdsPneu: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPneu'
    Left = 269
    Top = 34
    object cdsPneuCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsPneuIDCRMPNEU: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Pneu'
      FieldName = 'IDCRMPNEU'
      Required = True
      Precision = 32
    end
    object cdsPneuNUMEROFOGO: TWideStringField
      Tag = 1
      DisplayLabel = 'N'#186' Fogo'
      FieldName = 'NUMEROFOGO'
      Size = 25
    end
    object cdsPneuSERIE: TWideStringField
      Tag = 1
      DisplayLabel = 'S'#233'rie'
      FieldName = 'SERIE'
      Size = 15
    end
    object cdsPneuIDCRMMARCAPNEU: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Marca Pneu'
      FieldName = 'IDCRMMARCAPNEU'
      Precision = 32
    end
    object cdsPneuIDCRMTIPO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Tipo'
      FieldName = 'IDCRMTIPO'
      Precision = 32
    end
    object cdsPneuIDCRMDIMENSAO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Dimens'#227'o'
      FieldName = 'IDCRMDIMENSAO'
      Precision = 32
    end
    object cdsPneuIDCRMDESENHO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Desenho'
      FieldName = 'IDCRMDESENHO'
      Precision = 32
    end
    object cdsPneuIDCRMTIPOAVARIA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Tipo Avaria'
      FieldName = 'IDCRMTIPOAVARIA'
      Precision = 32
    end
    object cdsPneuLOCAL: TWideStringField
      DisplayLabel = 'Local'
      FieldName = 'LOCAL'
    end
    object cdsPneuFLAGPNEUNOVO: TWideStringField
      FieldName = 'FLAGPNEUNOVO'
      Size = 1
    end
    object cdsPneuFLAGPNEUJAUTILIZACAO: TWideStringField
      FieldName = 'FLAGPNEUJAUTILIZACAO'
      Size = 1
    end
    object cdsPneuNUMEROVIDAS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'N'#186' Vidas'
      FieldName = 'NUMEROVIDAS'
      Precision = 32
    end
    object cdsPneuKMACUMULADA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Km Acumulada'
      FieldName = 'KMACUMULADA'
      Precision = 32
    end
    object cdsPneuGASTORECAPAGEM: TFMTBCDField
      FieldName = 'GASTORECAPAGEM'
      Precision = 15
      Size = 2
    end
    object cdsPneuGASTOBORRACHARIA: TFMTBCDField
      FieldName = 'GASTOBORRACHARIA'
      Precision = 15
      Size = 2
    end
    object cdsPneuTIPOBORRACHA: TWideStringField
      FieldName = 'TIPOBORRACHA'
      Size = 1
    end
    object cdsPneuCODCFO: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Fornec.'
      FieldName = 'CODCFO'
      Size = 10
    end
    object cdsPneuDATACOMPRA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Compra'
      FieldName = 'DATACOMPRA'
    end
    object cdsPneuNOTAFISCAL: TWideStringField
      Tag = 1
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'NOTAFISCAL'
    end
    object cdsPneuPRECO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Pre'#231'o'
      FieldName = 'PRECO'
      Precision = 15
      Size = 2
    end
    object cdsPneuCUSTOREPOSICAO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Custo Reposi'#231#227'o'
      FieldName = 'CUSTOREPOSICAO'
      Precision = 15
      Size = 2
    end
    object cdsPneuDOT: TWideStringField
      FieldName = 'DOT'
    end
    object cdsPneuTEMPOGARANTIA: TFMTBCDField
      DisplayLabel = 'Tempo Garantia'
      FieldName = 'TEMPOGARANTIA'
      Precision = 32
    end
    object cdsPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsPneuSTATUS: TWideStringField
      Tag = 1
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object cdsPneuIDCRMOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Objeto'
      FieldName = 'IDCRMOBJETO'
      Precision = 32
    end
    object cdsPneuPOSICAOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Posi'#231#227'o Objeto'
      FieldName = 'POSICAOOBJETO'
      Precision = 32
    end
    object cdsPneuNOMEFORNECEDOR: TWideStringField
      Tag = 1
      DisplayLabel = 'Fornecedor'
      FieldName = 'NOMEFORNECEDOR'
      Size = 60
    end
    object cdsPneuDESCRICAOMARCA: TWideStringField
      Tag = 1
      DisplayLabel = 'Marca'
      FieldName = 'DESCRICAOMARCA'
      Size = 50
    end
    object cdsPneuDESCRICAOTIPO: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'DESCRICAOTIPO'
      Size = 50
    end
    object cdsPneuDESCRICAODIMENSAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Dimens'#227'o'
      FieldName = 'DESCRICAODIMENSAO'
      Size = 50
    end
    object cdsPneuDESCRICAODESENHO: TWideStringField
      Tag = 1
      DisplayLabel = 'Desenho'
      FieldName = 'DESCRICAODESENHO'
      Size = 50
    end
    object cdsPneuDESCRICAOAVARIA: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo Avaria'
      FieldName = 'DESCRICAOAVARIA'
      Size = 50
    end
    object cdsPneuDESCRICAOSTATUS: TWideStringField
      DisplayLabel = 'Status'
      FieldName = 'DESCRICAOSTATUS'
      Size = 12
    end
    object cdsPneuCODFILIAL: TFMTBCDField
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
      ProviderFlags = []
      Precision = 32
    end
    object cdsPneuFILIAL: TWideStringField
      DisplayLabel = 'Filial'
      FieldName = 'FILIAL'
      ProviderFlags = []
      Size = 100
    end
    object cdsPneuOBJETO: TWideStringField
      DisplayLabel = 'Objeto'
      FieldName = 'OBJETO'
      ProviderFlags = []
      Size = 50
    end
    object cdsPneuCENTROCUSTOOBJETO: TWideStringField
      DisplayLabel = 'Centro de Custo'
      FieldName = 'CENTROCUSTOOBJETO'
      ProviderFlags = []
      Size = 25
    end
  end
  object sqlPneu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       B.NOMEFANTASIA NOMEFORNECEDOR,'#13#10'       C.DES' +
      'CRICAO DESCRICAOMARCA,'#13#10'       D.DESCRICAO DESCRICAOTIPO,'#13#10'     ' +
      '  E.DESCRICAO DESCRICAODIMENSAO,'#13#10'       F.DESCRICAO DESCRICAODE' +
      'SENHO,'#13#10'       G.DESCRICAO DESCRICAOAVARIA,'#13#10'       CASE NVL(A.S' +
      'TATUS, '#39#39#39#39')'#13#10'         WHEN '#39'E'#39' THEN '#39'ESTOQUE'#39#13#10'         WHEN '#39'S' +
      #39' THEN '#39'SUCATA'#39#13#10'         WHEN '#39'R'#39' THEN '#39'RECAPAGEM'#39#13#10'         WH' +
      'EN '#39'B'#39' THEN '#39'BORRACHARIA'#39#13#10'         WHEN '#39'O'#39' THEN '#39'EM OPERA'#199#195'O'#39#13 +
      #10'         ELSE '#39'N'#195'O DEFINIDO'#39#13#10'       END AS DESCRICAOSTATUS,'#13#10'A' +
      '.CODFILIAL,'#13#10'I.NOMEFANTASIA FILIAL,'#13#10'H.DESCRICAO OBJETO,'#13#10' H.COD' +
      'CCUSTO CENTROCUSTOOBJETO'#13#10'  FROM CRMPNEU A LEFT OUTER JOIN FCFO ' +
      'B ON ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) AN' +
      'D A.CODCFO = B.CODCFO'#13#10'       LEFT OUTER JOIN CRMAVARIAPNEU G ON' +
      ' ((A.CODCOLIGADA = G.CODCOLIGADA) OR (G.CODCOLIGADA = 0)) AND A.' +
      'IDCRMTIPOAVARIA = G.IDCRMAVARIAPNEU'#13#10'LEFT OUTER JOIN GFILIAL I O' +
      'N I.CODCOLIGADA = A.CODCOLIGADA AND I.CODFILIAL = A.CODFILIAL'#13#10'L' +
      'EFT OUTER JOIN CRMOBJETO H ON ((A.CODCOLIGADA = H.CODCOLIGADA) O' +
      'R (H.CODCOLIGADA = 0))'#13#10'                             AND A.IDCRM' +
      'OBJETO = H.IDCRMOBJETO,'#13#10'       CRMMARCAPNEU C,'#13#10'       CRMTIPOP' +
      'NEU D,'#13#10'       CRMDIMENSAOPNEU E,'#13#10'       CRMDESENHOPNEU F'#13#10' WHE' +
      'RE ((A.CODCOLIGADA = :P_CODCOLIGADA) OR (A.CODCOLIGADA = 0))'#13#10'  ' +
      ' AND ((A.CODCOLIGADA = C.CODCOLIGADA) OR (C.CODCOLIGADA = 0))'#13#10' ' +
      '  AND A.IDCRMMARCAPNEU = C.IDCRMMARCAPNEU'#13#10'   AND ((A.CODCOLIGAD' +
      'A = D.CODCOLIGADA) OR (D.CODCOLIGADA = 0))'#13#10'   AND A.IDCRMTIPO =' +
      ' D.IDCRMTIPOPNEU'#13#10'   AND ((A.CODCOLIGADA = E.CODCOLIGADA) OR (E.' +
      'CODCOLIGADA = 0))'#13#10'   AND A.IDCRMDIMENSAO = E.IDCRMDIMENSAOPNEU'#13 +
      #10'   AND ((A.CODCOLIGADA = F.CODCOLIGADA) OR (F.CODCOLIGADA = 0))' +
      #13#10'   AND A.IDCRMDESENHO = F.IDCRMDESENHOPNEU'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 53
    Top = 34
    object sqlPneuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlPneuIDCRMPNEU: TFMTBCDField
      FieldName = 'IDCRMPNEU'
      Required = True
      Precision = 32
    end
    object sqlPneuNUMEROFOGO: TWideStringField
      FieldName = 'NUMEROFOGO'
      Size = 25
    end
    object sqlPneuSERIE: TWideStringField
      FieldName = 'SERIE'
      Size = 15
    end
    object sqlPneuIDCRMMARCAPNEU: TFMTBCDField
      FieldName = 'IDCRMMARCAPNEU'
      Precision = 32
    end
    object sqlPneuIDCRMTIPO: TFMTBCDField
      FieldName = 'IDCRMTIPO'
      Precision = 32
    end
    object sqlPneuIDCRMDIMENSAO: TFMTBCDField
      FieldName = 'IDCRMDIMENSAO'
      Precision = 32
    end
    object sqlPneuIDCRMDESENHO: TFMTBCDField
      FieldName = 'IDCRMDESENHO'
      Precision = 32
    end
    object sqlPneuIDCRMTIPOAVARIA: TFMTBCDField
      FieldName = 'IDCRMTIPOAVARIA'
      Precision = 32
    end
    object sqlPneuLOCAL: TWideStringField
      FieldName = 'LOCAL'
    end
    object sqlPneuFLAGPNEUNOVO: TWideStringField
      FieldName = 'FLAGPNEUNOVO'
      Size = 1
    end
    object sqlPneuFLAGPNEUJAUTILIZACAO: TWideStringField
      FieldName = 'FLAGPNEUJAUTILIZACAO'
      Size = 1
    end
    object sqlPneuNUMEROVIDAS: TFMTBCDField
      FieldName = 'NUMEROVIDAS'
      Precision = 32
    end
    object sqlPneuKMACUMULADA: TFMTBCDField
      FieldName = 'KMACUMULADA'
      Precision = 32
    end
    object sqlPneuGASTORECAPAGEM: TFMTBCDField
      FieldName = 'GASTORECAPAGEM'
      Precision = 15
      Size = 2
    end
    object sqlPneuGASTOBORRACHARIA: TFMTBCDField
      FieldName = 'GASTOBORRACHARIA'
      Precision = 15
      Size = 2
    end
    object sqlPneuTIPOBORRACHA: TWideStringField
      FieldName = 'TIPOBORRACHA'
      Size = 1
    end
    object sqlPneuCODCFO: TWideStringField
      FieldName = 'CODCFO'
      Size = 10
    end
    object sqlPneuDATACOMPRA: TSQLTimeStampField
      FieldName = 'DATACOMPRA'
    end
    object sqlPneuNOTAFISCAL: TWideStringField
      FieldName = 'NOTAFISCAL'
    end
    object sqlPneuPRECO: TFMTBCDField
      FieldName = 'PRECO'
      Precision = 15
      Size = 2
    end
    object sqlPneuCUSTOREPOSICAO: TFMTBCDField
      FieldName = 'CUSTOREPOSICAO'
      Precision = 15
      Size = 2
    end
    object sqlPneuDOT: TWideStringField
      FieldName = 'DOT'
    end
    object sqlPneuTEMPOGARANTIA: TFMTBCDField
      FieldName = 'TEMPOGARANTIA'
      Precision = 32
    end
    object sqlPneuDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlPneuUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlPneuDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlPneuUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlPneuSTATUS: TWideStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPneuIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Precision = 32
    end
    object sqlPneuPOSICAOOBJETO: TFMTBCDField
      FieldName = 'POSICAOOBJETO'
      Precision = 32
    end
    object sqlPneuNOMEFORNECEDOR: TWideStringField
      FieldName = 'NOMEFORNECEDOR'
      Size = 60
    end
    object sqlPneuDESCRICAOMARCA: TWideStringField
      FieldName = 'DESCRICAOMARCA'
      Size = 50
    end
    object sqlPneuDESCRICAOTIPO: TWideStringField
      FieldName = 'DESCRICAOTIPO'
      Size = 50
    end
    object sqlPneuDESCRICAODIMENSAO: TWideStringField
      FieldName = 'DESCRICAODIMENSAO'
      Size = 50
    end
    object sqlPneuDESCRICAODESENHO: TWideStringField
      FieldName = 'DESCRICAODESENHO'
      Size = 50
    end
    object sqlPneuDESCRICAOAVARIA: TWideStringField
      FieldName = 'DESCRICAOAVARIA'
      Size = 50
    end
    object sqlPneuDESCRICAOSTATUS: TWideStringField
      FieldName = 'DESCRICAOSTATUS'
      Size = 12
    end
    object sqlPneuCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = []
      Precision = 32
    end
    object sqlPneuFILIAL: TWideStringField
      FieldName = 'FILIAL'
      ProviderFlags = []
      Size = 100
    end
    object sqlPneuOBJETO: TWideStringField
      FieldName = 'OBJETO'
      ProviderFlags = []
      Size = 50
    end
    object sqlPneuCENTROCUSTOOBJETO: TWideStringField
      FieldName = 'CENTROCUSTOOBJETO'
      ProviderFlags = []
      Size = 25
    end
  end
  object dtsPneu: TDataSource
    DataSet = cdsPneu
    OnDataChange = dtsPneuDataChange
    Left = 377
    Top = 34
  end
  object dspObjeto: TDataSetProvider
    DataSet = sqlObjeto
    Left = 160
    Top = 106
  end
  object cdsObjeto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspObjeto'
    BeforeOpen = cdsObjetoBeforeOpen
    Left = 269
    Top = 106
    object cdsObjetoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsObjetoIDCRMOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Objeto'
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object cdsObjetoIDCRMTIPOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Tipo Objeto'
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object cdsObjetoDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsObjetoATIVO: TWideStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Size = 1
    end
    object cdsObjetoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsObjetoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsObjetoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsObjetoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsObjetoIDCRMMODELOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Modelo'
      FieldName = 'IDCRMMODELOOBJETO'
      Precision = 32
    end
    object cdsObjetoNUMEROFROTA: TWideStringField
      Tag = 1
      DisplayLabel = 'N'#186' Frota'
      FieldName = 'NUMEROFROTA'
    end
    object cdsObjetoPREFIXO: TWideStringField
      Tag = 1
      DisplayLabel = 'Prefixo'
      FieldName = 'PREFIXO'
      Size = 15
    end
    object cdsObjetoPLACA: TWideStringField
      Tag = 1
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      Size = 10
    end
    object cdsObjetoCODFAB: TWideStringField
      FieldName = 'CODFAB'
      Size = 15
    end
    object cdsObjetoESTADOCONSERVACAO: TWideStringField
      FieldName = 'ESTADOCONSERVACAO'
      Size = 25
    end
    object cdsObjetoTRANSMISSAO: TWideStringField
      FieldName = 'TRANSMISSAO'
      Size = 15
    end
    object cdsObjetoDIFERENCIAL: TWideStringField
      FieldName = 'DIFERENCIAL'
      Size = 15
    end
    object cdsObjetoANOFABRICACAO: TWideStringField
      FieldName = 'ANOFABRICACAO'
      Size = 5
    end
    object cdsObjetoANOMODELO: TWideStringField
      FieldName = 'ANOMODELO'
      Size = 5
    end
    object cdsObjetoDATACOMPRA: TSQLTimeStampField
      FieldName = 'DATACOMPRA'
    end
    object cdsObjetoDATAVENDA: TSQLTimeStampField
      FieldName = 'DATAVENDA'
    end
    object cdsObjetoVALORCOMPRA: TFMTBCDField
      FieldName = 'VALORCOMPRA'
      Precision = 15
      Size = 2
    end
    object cdsObjetoVALORVENDA: TFMTBCDField
      FieldName = 'VALORVENDA'
      Precision = 15
      Size = 2
    end
    object cdsObjetoKMINICIAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Km Inicial'
      FieldName = 'KMINICIAL'
      Precision = 32
    end
    object cdsObjetoMEDIDAPNEU: TWideStringField
      FieldName = 'MEDIDAPNEU'
      Size = 10
    end
    object cdsObjetoTIPOCARROCERIA: TWideStringField
      FieldName = 'TIPOCARROCERIA'
    end
    object cdsObjetoPOTENCIAMOTOR: TWideStringField
      FieldName = 'POTENCIAMOTOR'
      Size = 10
    end
    object cdsObjetoMARCAMOTOR: TWideStringField
      FieldName = 'MARCAMOTOR'
      Size = 15
    end
    object cdsObjetoMODELOMOTOR: TWideStringField
      FieldName = 'MODELOMOTOR'
      Size = 15
    end
    object cdsObjetoRENAVAM: TWideStringField
      FieldName = 'RENAVAM'
      Size = 15
    end
    object cdsObjetoCHASSI: TWideStringField
      FieldName = 'CHASSI'
      Size = 25
    end
    object cdsObjetoMEDIACONSUMO: TFMTBCDField
      FieldName = 'MEDIACONSUMO'
      Precision = 8
      Size = 2
    end
    object cdsObjetoMARGEMERROCONSUMO: TFMTBCDField
      FieldName = 'MARGEMERROCONSUMO'
      Precision = 4
      Size = 2
    end
    object cdsObjetoCHAPA: TWideStringField
      FieldName = 'CHAPA'
      Size = 16
    end
    object cdsObjetoOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      BlobType = ftOraClob
      Size = 1
    end
    object cdsObjetoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Precision = 32
    end
    object cdsObjetoINDICADOR: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Indicador'
      FieldName = 'INDICADOR'
      Precision = 32
    end
    object cdsObjetoIDCRMOBJETOPAI: TFMTBCDField
      DisplayLabel = 'Id Objeto Pai'
      FieldName = 'IDCRMOBJETOPAI'
      Precision = 32
    end
    object cdsObjetoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object cdsObjetoCODUNDPNEU: TWideStringField
      FieldName = 'CODUNDPNEU'
      Size = 10
    end
    object cdsObjetoDESCRICAOTIPOOBJETO: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo Objeto'
      FieldName = 'DESCRICAOTIPOOBJETO'
      Size = 50
    end
    object cdsObjetoNOMECHAPA: TWideStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOMECHAPA'
      Size = 120
    end
  end
  object sqlObjeto: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       A.*,'#13#10'       B.DESCRICAO DESCRICAOTIPOOBJETO,'#13#10'  ' +
      '     C.NOME NOMECHAPA'#13#10'  FROM CRMOBJETO A LEFT OUTER JOIN PFUNC ' +
      'C ON A.CODCOLIGADA = C.CODCOLIGADA AND A.CHAPA = C.CHAPA , CRMTI' +
      'POOBJETO B, CRMMODELOOBJETO D'#13#10' WHERE ((A.CODCOLIGADA = :P_COLIG' +
      'ADA) OR (A.CODCOLIGADA = 0))'#13#10'     AND ((A.CODCOLIGADA = B.CODCO' +
      'LIGADA) OR (B.CODCOLIGADA = 0))'#13#10'     AND A.IDCRMTIPOOBJETO = B.' +
      'IDCRMTIPOOBJETO'#13#10'     AND ((A.CODCOLIGADA = D.CODCOLIGADA) OR (D' +
      '.CODCOLIGADA = 0))'#13#10'     AND A.IDCRMMODELOOBJETO = D.IDCRMMODELO' +
      'OBJETO'#13#10'AND A.ATIVO = '#39'S'#39
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'P_COLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 53
    Top = 106
    object sqlObjetoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlObjetoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object sqlObjetoIDCRMTIPOOBJETO: TFMTBCDField
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object sqlObjetoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlObjetoATIVO: TWideStringField
      FieldName = 'ATIVO'
      Size = 1
    end
    object sqlObjetoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlObjetoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlObjetoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlObjetoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlObjetoIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      Precision = 32
    end
    object sqlObjetoNUMEROFROTA: TWideStringField
      FieldName = 'NUMEROFROTA'
    end
    object sqlObjetoPREFIXO: TWideStringField
      FieldName = 'PREFIXO'
      Size = 15
    end
    object sqlObjetoPLACA: TWideStringField
      FieldName = 'PLACA'
      Size = 10
    end
    object sqlObjetoCODFAB: TWideStringField
      FieldName = 'CODFAB'
      Size = 15
    end
    object sqlObjetoESTADOCONSERVACAO: TWideStringField
      FieldName = 'ESTADOCONSERVACAO'
      Size = 25
    end
    object sqlObjetoTRANSMISSAO: TWideStringField
      FieldName = 'TRANSMISSAO'
      Size = 15
    end
    object sqlObjetoDIFERENCIAL: TWideStringField
      FieldName = 'DIFERENCIAL'
      Size = 15
    end
    object sqlObjetoANOFABRICACAO: TWideStringField
      FieldName = 'ANOFABRICACAO'
      Size = 5
    end
    object sqlObjetoANOMODELO: TWideStringField
      FieldName = 'ANOMODELO'
      Size = 5
    end
    object sqlObjetoDATACOMPRA: TSQLTimeStampField
      FieldName = 'DATACOMPRA'
    end
    object sqlObjetoDATAVENDA: TSQLTimeStampField
      FieldName = 'DATAVENDA'
    end
    object sqlObjetoVALORCOMPRA: TFMTBCDField
      FieldName = 'VALORCOMPRA'
      Precision = 15
      Size = 2
    end
    object sqlObjetoVALORVENDA: TFMTBCDField
      FieldName = 'VALORVENDA'
      Precision = 15
      Size = 2
    end
    object sqlObjetoKMINICIAL: TFMTBCDField
      FieldName = 'KMINICIAL'
      Precision = 32
    end
    object sqlObjetoMEDIDAPNEU: TWideStringField
      FieldName = 'MEDIDAPNEU'
      Size = 10
    end
    object sqlObjetoTIPOCARROCERIA: TWideStringField
      FieldName = 'TIPOCARROCERIA'
    end
    object sqlObjetoPOTENCIAMOTOR: TWideStringField
      FieldName = 'POTENCIAMOTOR'
      Size = 10
    end
    object sqlObjetoMARCAMOTOR: TWideStringField
      FieldName = 'MARCAMOTOR'
      Size = 15
    end
    object sqlObjetoMODELOMOTOR: TWideStringField
      FieldName = 'MODELOMOTOR'
      Size = 15
    end
    object sqlObjetoRENAVAM: TWideStringField
      FieldName = 'RENAVAM'
      Size = 15
    end
    object sqlObjetoCHASSI: TWideStringField
      FieldName = 'CHASSI'
      Size = 25
    end
    object sqlObjetoMEDIACONSUMO: TFMTBCDField
      FieldName = 'MEDIACONSUMO'
      Precision = 8
      Size = 2
    end
    object sqlObjetoMARGEMERROCONSUMO: TFMTBCDField
      FieldName = 'MARGEMERROCONSUMO'
      Precision = 4
      Size = 2
    end
    object sqlObjetoCHAPA: TWideStringField
      FieldName = 'CHAPA'
      Size = 16
    end
    object sqlObjetoOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      BlobType = ftOraClob
      Size = 1
    end
    object sqlObjetoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Precision = 32
    end
    object sqlObjetoINDICADOR: TFMTBCDField
      FieldName = 'INDICADOR'
      Precision = 32
    end
    object sqlObjetoIDCRMOBJETOPAI: TFMTBCDField
      FieldName = 'IDCRMOBJETOPAI'
      Precision = 32
    end
    object sqlObjetoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object sqlObjetoCODUNDPNEU: TWideStringField
      FieldName = 'CODUNDPNEU'
      Size = 10
    end
    object sqlObjetoDESCRICAOTIPOOBJETO: TWideStringField
      FieldName = 'DESCRICAOTIPOOBJETO'
      Size = 50
    end
    object sqlObjetoNOMECHAPA: TWideStringField
      FieldName = 'NOMECHAPA'
      Size = 120
    end
  end
  object dtsObjeto: TDataSource
    DataSet = cdsObjeto
    OnDataChange = dtsObjetoDataChange
    Left = 377
    Top = 106
  end
  object sqlAux1: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 464
    Top = 76
  end
  object sqlAux2: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 527
    Top = 76
  end
  object sqlAux3: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 583
    Top = 76
  end
end
