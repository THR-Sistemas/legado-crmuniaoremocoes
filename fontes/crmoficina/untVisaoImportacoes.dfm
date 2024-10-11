object frmVisaoImportacoes: TfrmVisaoImportacoes
  Left = 0
  Top = 0
  Caption = 'Hist'#243'rico de Importa'#231#245'es '
  ClientHeight = 303
  ClientWidth = 512
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlFundo: TPanel
    Left = 0
    Top = 0
    Width = 512
    Height = 303
    Align = alClient
    TabOrder = 0
    object pnlAbaixo: TPanel
      Left = 1
      Top = 256
      Width = 510
      Height = 46
      Align = alBottom
      TabOrder = 0
      object btnEstornar: TJvXPButton
        Left = 310
        Top = 6
        Width = 94
        Height = 31
        Hint = 'CRMi|Confirmar Opera'#231#227'o|0'
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Estornar'
        TabOrder = 0
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
          000000200806000000737A7AF40000000467414D410000B18F0BFC6105000000
          097048597300000B1300000B1301009A9C1800000117494441545847EDD53D6A
          02411880E12D0231D8C5CE34292209226A4413BC4452A435450EE005BC808D47
          D0420B2F616521F6563941CC8F9A04923A79BF0DC2B27CB8CBEC321298171E70
          069919D675D773B95CFFB5738C70E78F2C57C4337EF02D13362BE115B2F996B5
          CA784370736B07B8C40AE1CDAD1CA0860DB4CDC523C6B84716A9D6C03BB48D35
          72D00E0E91B86B7C40DB28CA020518D7C427B4C5E3927BA60AA3D2388058E204
          465DC1F427089AC0B83A76FD03E2BA8571F20C58435B38AE19125581F6141407
          C8416EB81606D0AEDA291225EF81178417D6CAA08DE0411E90B8E09B70D701B6
          E531877CAF271369748127C8A25F3211D111A618FAA3943A431F37FE28BA6374
          FF3EEE2FB9122E972B94E7FD02D6B9B11F90BD641B0000000049454E44AE4260
          82}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnEstornarClick
      end
      object btnSair: TJvXPButton
        Left = 410
        Top = 7
        Width = 94
        Height = 31
        Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
        CustomHint = dmPrincipal.BalloonHint1
        Caption = '  Sair'
        TabOrder = 1
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
          000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
          097048597300000B1300000B1301009A9C180000008F49444154484BED92490A
          80300C00FB181FE5C1BB07BFE0F67045136A214ADA260DEAA50303121B0745F7
          15874111DCA25411AAC3173590E5F5006500577FC9630934E006E27E34627D83
          16DCC168C41A4092915420DCD37A8B8421075DD2280E48E9C0F089161C50AC01
          FAF019074F2C01FA9B4E38E0B004901E1CFD254F4940B5530359C2E11245708B
          52FFC4B91318709ED3505315290000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSairClick
      end
    end
    object cxGrid1: TcxGrid
      Left = 1
      Top = 1
      Width = 510
      Height = 255
      Align = alClient
      TabOrder = 1
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dtsImportacao
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.GroupByBox = False
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
          Width = 62
        end
        object cxGrid1DBTableView1IDCRMIMPORTACAO: TcxGridDBColumn
          DataBinding.FieldName = 'IDCRMIMPORTACAO'
          Width = 84
        end
        object cxGrid1DBTableView1DATAIMPORTACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATAIMPORTACAO'
          Width = 100
        end
        object cxGrid1DBTableView1USUARIOIMPORTACAO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOIMPORTACAO'
          Width = 238
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
  end
  object sqlImportacao: TSQLDataSet
    CommandText = 
      'SELECT * '#13#10'FROM CRMIMPORTACAO'#13#10'WHERE CODCOLIGADA =:CODCOLIGADA'#13#10 +
      'ORDER BY IDCRMIMPORTACAO DESC'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 64
    Top = 56
    object sqlImportacaoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlImportacaoIDCRMIMPORTACAO: TFMTBCDField
      FieldName = 'IDCRMIMPORTACAO'
      Required = True
      Precision = 32
    end
    object sqlImportacaoDATAIMPORTACAO: TSQLTimeStampField
      FieldName = 'DATAIMPORTACAO'
    end
    object sqlImportacaoUSUARIOIMPORTACAO: TWideStringField
      FieldName = 'USUARIOIMPORTACAO'
      Size = 60
    end
  end
  object dspImportacao: TDataSetProvider
    DataSet = sqlImportacao
    Left = 168
    Top = 56
  end
  object cdsImportacao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspImportacao'
    Left = 64
    Top = 120
    object cdsImportacaoCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsImportacaoIDCRMIMPORTACAO: TFMTBCDField
      DisplayLabel = 'Id. Importa'#231#227'o'
      FieldName = 'IDCRMIMPORTACAO'
      Required = True
      Precision = 32
    end
    object cdsImportacaoDATAIMPORTACAO: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATAIMPORTACAO'
    end
    object cdsImportacaoUSUARIOIMPORTACAO: TWideStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USUARIOIMPORTACAO'
      Size = 60
    end
  end
  object dtsImportacao: TDataSource
    DataSet = cdsImportacao
    Left = 168
    Top = 120
  end
end
