object dmDadosRecapagem: TdmDadosRecapagem
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 247
  Width = 310
  object qryTipoRecapagem: TSQLQuery
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT * '
      'FROM CRMTIPORECAPAGEM '
      'WHERE (CODCOLIGADA = 0  OR CODCOLIGADA= :CODCOLIGADA)')
    SQLConnection = dmPrincipal.Conn
    Left = 88
    Top = 72
    object qryTipoRecapagemIDTIPORECAPAGEM: TFMTBCDField
      DisplayLabel = 'Id. Tipo Recapagem'
      FieldName = 'IDTIPORECAPAGEM'
      Required = True
      Precision = 32
    end
    object qryTipoRecapagemDESCRICAO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 250
    end
  end
  object dtsTipoRecapagem: TDataSource
    DataSet = qryTipoRecapagem
    Left = 88
    Top = 128
  end
  object cdsDados: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 216
    Top = 72
    object cdsDadosIDTIPORECAPAGEM: TIntegerField
      FieldName = 'IDTIPORECAPAGEM'
    end
  end
  object dtsDados: TDataSource
    DataSet = cdsDados
    Left = 216
    Top = 136
  end
end
