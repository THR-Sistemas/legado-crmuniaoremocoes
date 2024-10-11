object dmSaldoEstoqueProduto: TdmSaldoEstoqueProduto
  OldCreateOrder = False
  Height = 173
  Width = 401
  object dspProduto: TDataSetProvider
    DataSet = sqlProduto
    Left = 138
    Top = 26
  end
  object cdsProduto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspProduto'
    Left = 231
    Top = 26
    object cdsProdutoCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsProdutoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsProdutoIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsProdutoCODCOLPRD: TFMTBCDField
      FieldName = 'CODCOLPRD'
      Required = True
      Precision = 5
      Size = 0
    end
  end
  object sqlProduto: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT CODIGOPRD, DESCRICAO, IDPRD, CODCOLPRD '#13#10'  FROM TPRODUTO'#13 +
      #10' WHERE CODCOLPRD = :CODCOLPRD'#13#10'   AND IDPRD = :IDPRD'
    MaxBlobSize = 1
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
    Left = 47
    Top = 26
    object sqlProdutoCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object sqlProdutoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object sqlProdutoIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlProdutoCODCOLPRD: TFMTBCDField
      FieldName = 'CODCOLPRD'
      Required = True
      Precision = 5
      Size = 0
    end
  end
  object dtsProduto: TDataSource
    DataSet = cdsProduto
    Left = 323
    Top = 26
  end
  object dspSaldo: TDataSetProvider
    DataSet = sqlSaldo
    Left = 138
    Top = 98
  end
  object cdsSaldo: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSaldo'
    Left = 231
    Top = 98
    object cdsSaldoSALDOFISICO2: TFMTBCDField
      DisplayLabel = 'Saldo'
      FieldName = 'SALDOFISICO2'
      Precision = 15
      Size = 4
    end
    object cdsSaldoNOME: TWideStringField
      DisplayLabel = 'Local de Estoque'
      FieldName = 'NOME'
      Size = 40
    end
    object cdsSaldoCODLOC: TWideStringField
      FieldName = 'CODLOC'
      Required = True
      Size = 15
    end
  end
  object sqlSaldo: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.SALDOFISICO2,'#13#10'       UPPER(B.NOME) NOME,'#13#10'       A.COD' +
      'LOC'#13#10'  FROM TPRDLOC A, TLOC B'#13#10' WHERE A.CODCOLIGADA = :CODCOLIGA' +
      'DA'#13#10'   AND A.CODFILIAL = :CODFILIAL'#13#10'   AND A.IDPRD = :IDPRD'#13#10'  ' +
      ' AND A.CODLOC = :CODLOC'#13#10'   AND A.CODCOLIGADA = B.CODCOLIGADA'#13#10' ' +
      '  AND A.CODLOC = B.CODLOC'#13#10'   AND A.CODFILIAL = B.CODFILIAL'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODLOC'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 47
    Top = 98
    object sqlSaldoSALDOFISICO2: TFMTBCDField
      FieldName = 'SALDOFISICO2'
      Precision = 15
      Size = 4
    end
    object sqlSaldoNOME: TWideStringField
      FieldName = 'NOME'
      Size = 40
    end
    object sqlSaldoCODLOC: TWideStringField
      FieldName = 'CODLOC'
      Required = True
      Size = 15
    end
  end
  object dtsSaldo: TDataSource
    DataSet = cdsSaldo
    Left = 323
    Top = 98
  end
end
