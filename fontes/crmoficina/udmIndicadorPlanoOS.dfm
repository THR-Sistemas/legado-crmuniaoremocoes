object dmIndicadorPlanoOS: TdmIndicadorPlanoOS
  OldCreateOrder = False
  Height = 152
  Width = 370
  object sqlIndicadorPlanoOS: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT 0 GERAOS,'#13#10'       A.IDCRMOBJETO,'#13#10'       D.DESCRICAO,'#13#10'  ' +
      '     D.PLACA,'#13#10'       C.IDCRMPLANOMANUTENCAO,'#13#10'       C.DESCRICA' +
      'O DESCRICAOPLANO,'#13#10'       C.CODUND,'#13#10'       A.POSICAOATUALINDICA' +
      'DORUSO,'#13#10'       (B.POSICAOATUAL + C.LIMITEPLANO) POSICAOLIMITE,'#13 +
      #10'       (B.POSICAOATUAL + C.LIMITEPLANO + C.TOLERANCIA) POSICAOT' +
      'OLERANCIA,'#13#10'       A.IDCRMOBJETOINDICADORUSO,'#13#10'       A.CODCOLIG' +
      'ADA'#13#10'FROM CRMOBJETOINDICADORUSO A'#13#10'INNER JOIN (SELECT MAX(E.POSI' +
      'CAOATUAL) POSICAOATUAL,E.IDCRMOBJETOINDICADORUSO, E.CODCOLIGADA,' +
      ' E.IDCRMPLANOMANUTENCAO '#13#10'            FROM CRMORDEMSERVICOINDICA' +
      'DOR E'#13#10'            INNER JOIN CRMORDEMSERVICO F ON F.CODCOLIGADA' +
      ' = E.CODCOLIGADA AND F.IDCRMORDEMSERVICO = E.IDCRMORDEMSERVICO'#13#10 +
      '            WHERE E.CODCOLIGADA = :PCOLIGADA'#13#10'              AND ' +
      'E.IDCRMPLANOMANUTENCAO <> 0'#13#10'              AND F.STATUS IN ('#39'P'#39',' +
      #39'I'#39','#39'F'#39')  '#13#10'            GROUP BY E.IDCRMOBJETOINDICADORUSO, E.CO' +
      'DCOLIGADA, E.IDCRMPLANOMANUTENCAO) B ON B.IDCRMOBJETOINDICADORUS' +
      'O = A.IDCRMOBJETOINDICADORUSO AND B.CODCOLIGADA = A.CODCOLIGADA'#13 +
      #10'INNER JOIN CRMPLANOMANUTENCAO C ON C.CODCOLIGADA = B.CODCOLIGAD' +
      'A AND C.IDCRMPLANOMANUTENCAO = B.IDCRMPLANOMANUTENCAO'#13#10'INNER JOI' +
      'N CRMOBJETO D ON D.CODCOLIGADA = A.CODCOLIGADA AND D.IDCRMOBJETO' +
      ' = A.IDCRMOBJETO'#13#10'WHERE A.CODCOLIGADA = :PCOLIGADA'#13#10'  AND A.ATIV' +
      'O = '#39'S'#39#13#10'  AND A.POSICAOATUALINDICADORUSO >= (B.POSICAOATUAL + C' +
      '.LIMITEPLANO)'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 40
    object sqlIndicadorPlanoOSGERAOS: TFMTBCDField
      FieldName = 'GERAOS'
      Precision = 32
    end
    object sqlIndicadorPlanoOSIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object sqlIndicadorPlanoOSDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlIndicadorPlanoOSPLACA: TWideStringField
      FieldName = 'PLACA'
      Size = 10
    end
    object sqlIndicadorPlanoOSIDCRMPLANOMANUTENCAO: TFMTBCDField
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Required = True
      Precision = 32
    end
    object sqlIndicadorPlanoOSDESCRICAOPLANO: TWideStringField
      FieldName = 'DESCRICAOPLANO'
      Size = 50
    end
    object sqlIndicadorPlanoOSCODUND: TWideStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object sqlIndicadorPlanoOSPOSICAOATUALINDICADORUSO: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO'
      Precision = 15
      Size = 4
    end
    object sqlIndicadorPlanoOSPOSICAOLIMITE: TFMTBCDField
      FieldName = 'POSICAOLIMITE'
      Precision = 32
    end
    object sqlIndicadorPlanoOSPOSICAOTOLERANCIA: TFMTBCDField
      FieldName = 'POSICAOTOLERANCIA'
      Precision = 32
    end
    object sqlIndicadorPlanoOSIDCRMOBJETOINDICADORUSO: TFMTBCDField
      FieldName = 'IDCRMOBJETOINDICADORUSO'
      Required = True
      Precision = 32
    end
    object sqlIndicadorPlanoOSCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
  end
  object dspIndicadorPlanoOS: TDataSetProvider
    DataSet = sqlIndicadorPlanoOS
    OnGetTableName = dspIndicadorPlanoOSGetTableName
    Left = 128
    Top = 64
  end
  object cdsIndicadorPlanoOS: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspIndicadorPlanoOS'
    OnReconcileError = cdsIndicadorPlanoOSReconcileError
    Left = 208
    Top = 48
    object cdsIndicadorPlanoOSGERAOS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Gera OS'
      FieldName = 'GERAOS'
      Precision = 32
    end
    object cdsIndicadorPlanoOSIDCRMOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Objeto'
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object cdsIndicadorPlanoOSDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsIndicadorPlanoOSPLACA: TWideStringField
      Tag = 1
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      Size = 10
    end
    object cdsIndicadorPlanoOSIDCRMPLANOMANUTENCAO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Plano Manuten'#231#227'o'
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Required = True
      Precision = 32
    end
    object cdsIndicadorPlanoOSDESCRICAOPLANO: TWideStringField
      Tag = 1
      DisplayLabel = 'Plano Manuten'#231#227'o'
      FieldName = 'DESCRICAOPLANO'
      Size = 50
    end
    object cdsIndicadorPlanoOSCODUND: TWideStringField
      Tag = 1
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsIndicadorPlanoOSPOSICAOATUALINDICADORUSO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Posi'#231#227'o Atual'
      FieldName = 'POSICAOATUALINDICADORUSO'
      Precision = 15
      Size = 4
    end
    object cdsIndicadorPlanoOSPOSICAOLIMITE: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Posi'#231#227'o Limite'
      FieldName = 'POSICAOLIMITE'
      Precision = 32
    end
    object cdsIndicadorPlanoOSPOSICAOTOLERANCIA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Posi'#231#227'o Toler'#226'ncia'
      FieldName = 'POSICAOTOLERANCIA'
      Precision = 32
    end
    object cdsIndicadorPlanoOSIDCRMOBJETOINDICADORUSO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Objeto x Indicador de Uso'
      FieldName = 'IDCRMOBJETOINDICADORUSO'
      Required = True
      Precision = 32
    end
    object cdsIndicadorPlanoOSCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
  end
  object dtsIndicadorPlanoOS: TDataSource
    DataSet = cdsIndicadorPlanoOS
    Left = 288
    Top = 72
  end
end
