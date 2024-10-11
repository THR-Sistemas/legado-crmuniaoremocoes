object frmCadOrdemServicoProduto: TfrmCadOrdemServicoProduto
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Cadastro de Item de Ordem de Servi'#231'o'
  ClientHeight = 302
  ClientWidth = 705
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 101
    Height = 302
    Align = alLeft
    BevelOuter = bvNone
    ParentBackground = False
    ParentColor = True
    TabOrder = 0
    object Label4: TLabel
      Left = 0
      Top = 0
      Width = 101
      Height = 20
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = 'Confirma'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
      ExplicitLeft = -1
    end
    object btnConfirmar: TJvXPButton
      Left = 4
      Top = 17
      Width = 94
      Height = 31
      Hint = 'CRMi|Confirmar Opera'#231#227'o|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Confirmar'
      TabOrder = 0
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C000001DB494441545847C5D1BD4A2B61100660955389880316923F922637
        10D86B10A244489126458AB0A408849CDE5A38C7664DA7C55E828560632596D6
        E2157817C2F8669985C9EE7C7E5943D6E261F9E62F2F6487997F95592C93592C
        93592C53AE309FCFF7E0C470909D75C1ECBEECEC5A7D2D57C012011B2EB3B32E
        980D656701DF86C81566B319011B9C01D00BE141B4E59DEE2DC0192257984EA7
        046C7006402F52730184EABDB4003344AE30994C08D8E00C805EA4E60208D53B
        7503B9102B8FA5F1784CC0066700F422351740A8DE5A3BBBBBF2581A8D46046C
        7006402F52730184EAADF9030C874302363803A017A9B90042F5D6FC01068301
        011B9C01D03B872B518310AC1BFE00FD7E9F800D5770BCA6BF60DDF007E8F57A
        04BC25FE00DD6E9780B7C41FA0D3E910B078CCF68BC28D58DDF30768B55A042C
        9200F85EC35D41B7B21B437ACF1FA0D96C12B04802E07B0F2F053DCB6E0CE93D
        7F8046A341C062E3BF00376275CF1FA05EAF13B04802E0FB0CEF05BDC96E0CE9
        BD1F07B884FF05FD93DD62016AB51A018B2400BE87705494ECC690DEF307A856
        AB042C9200F87EA8DABA3E653756B51F0738858B827AB2BB51805738DBD013AC
        1FA052A910F096AC15600F4EB6E44FF6F7561EBFC12C96C92C96C92C968777BE
        0023740476AA67A0A00000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnConfirmarClick
    end
    object btnCancelar: TJvXPButton
      Left = 4
      Top = 54
      Width = 94
      Height = 31
      Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = '  Cancelar '
      TabOrder = 1
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C00000193494441545847DDCEAF4B835118C5F10982D9BA5F6CA041933083
        D1302C0B131606B230615C160663D8048BCDBF416D36837151D0208849906BF3
        1FD032ED8FDFC13B7891B3C1F5C22B183E30CE73DEBB9333B33F25C32CC9304B
        32CC920CB324C34546A3D132B671805EE210BB5855DF2C22C379923FF1B03926
        3856DFCE234365381C6E6282779CA08EADC40EBA7882E148BDA1C850190C0667
        F8C09ABA4F715BC6186FEAAEC850E9F7FB37B850B7343A7B30ACA8FB4F324CEB
        F57A97F0F8C47BF27B9137185EF18275F5EE8C0C67BADD6E0B96B8C3758009A6
        DFDD6249BD3F25C3994EA7738A7B18EAAA330F7D8F0F9C634375A66498D66EB7
        1D0C4103E87B3CAB5B9A0CD35AAD96832168007D8FF801CD66D3C1103480BE47
        FC8046A3E160081A40DF237E40AD567330040DA0EF113FA05AAD3A188206D0F7
        881F50A9541C0C4103E87BC40F2897CB0E86A001F43DE207944A250743D000FA
        1EFF6040B1587430040DA0EF113FA0502838188206D0F7F85F031E310EF085F8
        01F97C7E1F0FBF74A5DE4C93619664982519664986D9B1DC37606AE2823F9667
        410000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelarClick
    end
  end
  object pcPrincipal: TPageControl
    Left = 101
    Top = 0
    Width = 604
    Height = 302
    ActivePage = tsDados
    Align = alClient
    TabOrder = 1
    object tsDados: TTabSheet
      Caption = 'Dados'
      object pnlTrabalho: TPanel
        Left = 0
        Top = 0
        Width = 596
        Height = 274
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object Label32: TLabel
          Left = 3
          Top = 38
          Width = 22
          Height = 13
          Caption = 'Item'
        end
        object Label1: TLabel
          Left = 3
          Top = 86
          Width = 39
          Height = 13
          Caption = 'Unidade'
        end
        object Label3: TLabel
          Left = 247
          Top = 86
          Width = 56
          Height = 13
          Caption = 'Quantidade'
        end
        object Label2: TLabel
          Left = 3
          Top = 206
          Width = 26
          Height = 13
          Caption = 'Plano'
        end
        object Label5: TLabel
          Left = 3
          Top = 134
          Width = 66
          Height = 13
          Caption = 'Local Estoque'
        end
        object Label9: TLabel
          Left = 331
          Top = 86
          Width = 24
          Height = 13
          Caption = 'Valor'
        end
        object rbProduto: TRadioButton
          Left = 2
          Top = 15
          Width = 113
          Height = 17
          Caption = 'Manual'
          Checked = True
          TabOrder = 0
          TabStop = True
          OnClick = rbProdutoClick
        end
        object dbedt_CODIGOPRD: TDBEdit
          Left = 3
          Top = 52
          Width = 78
          Height = 21
          Color = clInfoBk
          DataField = 'CODIGOPRD'
          DataSource = dmOrdemServico.dtsOSProduto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnExit = dbedt_CODIGOPRDExit
        end
        object dbedt_DESCRICAO: TDBEdit
          Left = 84
          Top = 52
          Width = 325
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAOPRODUTO'
          DataSource = dmOrdemServico.dtsOSProduto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnExit = dbedt_CODIGOPRDExit
        end
        object dbedt_codund: TDBEdit
          Left = 2
          Top = 100
          Width = 78
          Height = 21
          Color = clInfoBk
          DataField = 'CODUND'
          DataSource = dmOrdemServico.dtsOSProduto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 3
        end
        object dbedtcodund_descricao: TDBEdit
          Left = 84
          Top = 100
          Width = 157
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAOUNIDADE'
          DataSource = dmOrdemServico.dtsOSProduto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 4
        end
        object dbQtd: TDBEdit
          Left = 247
          Top = 100
          Width = 78
          Height = 21
          Color = clInfoBk
          DataField = 'QUANTIDADE'
          DataSource = dmOrdemServico.dtsOSProduto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 5
        end
        object rbPlano: TRadioButton
          Left = 3
          Top = 183
          Width = 113
          Height = 17
          Caption = 'Plano Manuten'#231#227'o'
          TabOrder = 9
          OnClick = rbPlanoClick
        end
        object dbedt_IDCRMPLANOMANUTENCAO: TDBEdit
          Left = 3
          Top = 220
          Width = 78
          Height = 21
          Color = clBtnFace
          DataField = 'IDCRMPLANOMANUTENCAO'
          DataSource = dmOrdemServico.dtsOSProduto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 10
          OnExit = dbedt_IDCRMPLANOMANUTENCAOExit
        end
        object dbedtPLANO_DESCRICAO: TDBEdit
          Left = 84
          Top = 220
          Width = 325
          Height = 21
          Color = clBtnFace
          DataField = 'DESCRICAOPLANOMANUTENCAO'
          DataSource = dmOrdemServico.dtsOSProduto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 11
          OnExit = dbedt_IDCRMPLANOMANUTENCAOExit
        end
        object dbedt_CODLOC: TDBEdit
          Left = 3
          Top = 148
          Width = 78
          Height = 21
          Color = clWhite
          DataField = 'CODLOC'
          DataSource = dmOrdemServico.dtsOSProduto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 7
          OnExit = dbedt_CODLOCExit
        end
        object dbedtLOCALESTOQUE_NOME: TDBEdit
          Left = 84
          Top = 148
          Width = 298
          Height = 21
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'NOMELOCALESTOQUE'
          DataSource = dmOrdemServico.dtsOSProduto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 8
          OnExit = dbedt_CODLOCExit
        end
        object btSaldo: TJvXPButton
          Left = 385
          Top = 147
          Width = 24
          Height = 22
          Hint = 'CRMi|Pesquisa de Objetos'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 12
          AutoGray = False
          Glyph.Data = {
            07544269746D6170F6060000424DF60600000000000036000000280000001800
            0000180000000100180000000000C0060000C40E0000C40E0000000000000000
            0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFC8641EC8641EC8641EC8641EC8641EC8641EC8641EC864
            1EC8641EC8641EC8641EC8641EC8641EC8641EC8641EFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641ED16D27D5712BD5712BD5712BD5712B
            D5712BD5712BD5712BD5712BD5712BD5712BD5712BD5712BD5712BD16D27C864
            1EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EDE8A4FDF8648D5722CD5
            722CD5722CD5722CD5722CD5722CD5722CD5722CD5722CD5722CD5722CD5722C
            D5722CD5722CD16E28C8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A
            64DF8749D6732DD6732DD6732DD6732DD6732DD6732DD6732DD6732DCB6822C8
            641ED6732DD6732DD6732DD6732DD6732DC8641EFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFC8641EE89A64E08749D7732DD7732DD7732DD7732DD7732DD7732DD773
            2DCC6822C8641EF2DAC8FFFFFFD7732DD7732DD7732DD7732DC8641EFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E08749D7742ED5722CCD6923C96620
            C96620CD6923CC6822C8641EF2DAC8FFFFFFF5DDCBD7742ED7742ED7742ED774
            2EC8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E0884AD5722CC9
            651FCE7436EDCCB5FAF0EAFAF0EAEDCCB5F3DDCEFFFFFFF5DDCCD8752FD8752F
            D8752FD8752FD8752FC8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A
            64E1894BCE6A24D17E43FBF4EFFFFFFFFFFFFFFFFFFFFFFFFFFCF4F0F7E3D4DA
            7731DA7731DA7731DA7731DA7731DA7731C8641EFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFC8641EE89A64E2894BC9651FEECEB8FFFFFFF5D9C5DF8545DF8545F5D9
            C5FFFFFFF4D4BEDB7731DB7731DB7731DB7731DB7731DB7731C8641EFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E2894BC9651FFCF6F2FFFFFFE08648
            DC7832DC7832E08648FFFFFFFDF9F5DC7832DC7832DC7832DC7832DC7832DC78
            32C8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E38A4CCF6B25FC
            F6F2FFFFFFDF8545DC7832DC7832DF8545FFFFFFFDF9F5DD7A34DD7A34DD7A34
            DD7A34DD7A34DD7A34C8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A
            64E38B4DDB7731EECDB6FFFFFFF6DECCE3955DE3955DF6DECCFFFFFFF5D5BFDE
            7B35DE7B35DE7B35DE7B35DE7B35DE7B35C8641EFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFC8641EE89A64E48B4DDF7C36E28D52FCF5F0FFFFFFFFFFFFFFFFFFFFFF
            FFFDF6F1E49257DF7C36DF7C36DF7C36DF7C36DF7C36DF7C36C8641EFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E48B4DDF7C36DF7C36E28A4BF4D2BA
            FCF1EAFCF1EAF4D2BAE28A4BDF7C36DF7C36DF7C36DF7C36DF7C36DF7C36DF7C
            36C8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E48C4EE07D37E0
            7D37E07D37E07D37E07D37E07D37E07D37E07D37E07D37E07D37E07D37E07D37
            E07D37E07D37E07D37C8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EDE8A
            4FE89A64E58C4EE58C4EE58C4EE58C4EE58C4EE58C4EE58C4EE58C4EE58C4EE5
            8C4EE58C4EE58C4EE58C4EE58C4ED97630C8641EFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFC8641EDE8A4FE89A64E89A64E89A64E89A64E89A64E89A64E89A
            64E89A64E89A64E89A64E89A64E89A64E89A64DE8A4FC8641EFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EC8641EC8641EC8641EC8641E
            C8641EC8641EC8641EC8641EC8641EC8641EC8641EC8641EC8641EC8641EFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFF}
          Spacing = 0
          ParentShowHint = False
          ShowHint = True
          OnClick = btn_IDCRMOBJETOClick
        end
        object dbValor: TDBEdit
          Left = 331
          Top = 100
          Width = 78
          Height = 21
          Color = clWhite
          DataField = 'VALOR'
          DataSource = dmOrdemServico.dtsOSProduto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 6
        end
        object dbchkSemDesconto: TDBCheckBox
          Left = 256
          Top = 184
          Width = 153
          Height = 17
          Caption = 'Sem Desconto'
          DataField = 'SEMDESCONTO'
          DataSource = dmOrdemServico.dtsOSProduto
          TabOrder = 13
          ValueChecked = '1'
          ValueUnchecked = '0'
        end
      end
    end
    object tsCondPagamento: TTabSheet
      Caption = 'Financeiro'
      ImageIndex = 1
      object pcFinanceiro: TPageControl
        Left = 0
        Top = 0
        Width = 596
        Height = 274
        ActivePage = tsDadosFinan
        Align = alClient
        MultiLine = True
        TabOrder = 0
        TabPosition = tpBottom
        object tsFinanceiro: TTabSheet
          Caption = 'Condi'#231#227'o de Pagamento - Financeiro'
          OnShow = tsFinanceiroShow
          object GroupBox6: TGroupBox
            Left = 3
            Top = 16
            Width = 137
            Height = 52
            Caption = ' Total '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object Label27: TLabel
              Left = 48
              Top = 22
              Width = 54
              Height = 19
              Caption = '100 %'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object GroupBox7: TGroupBox
            Left = 146
            Top = 16
            Width = 137
            Height = 52
            Caption = ' N'#250'mero de Parcelas '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object edtNumParcelas: TDBEdit
              Left = 38
              Top = 20
              Width = 54
              Height = 27
              DataField = 'PARCFINANCEIRO'
              DataSource = dmOrdemServico.dtsCRMOsPrd
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
            end
          end
          object GroupBox8: TGroupBox
            Left = 3
            Top = 74
            Width = 137
            Height = 52
            Caption = ' Primeiro Vencimento '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            object dtDataVencimento: TJvDBDateTimePicker
              Left = 14
              Top = 21
              Width = 106
              Height = 26
              Date = 0.494489155091287100
              Time = 0.494489155091287100
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DropDownDate = 41666.000000000000000000
              NullText = ' '
              DataField = 'VENCFINANCEIRO'
              DataSource = dmOrdemServico.dtsCRMOsPrd
            end
          end
          object btnSimularParcelas: TJvXPButton
            Left = 146
            Top = 95
            Width = 137
            Height = 31
            Hint = 'CRMi|Simular Parcelas|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Simular Parcelas'
            TabOrder = 3
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
              0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
              D949444154384FB594410AC23010458B1E4E5C24D32E7A0F11445D1910D47A08
              5D7A33779EC1FEA49352C3D0A669FDF01669332F991092C544EB62A7757EE4E1
              B44074025FA6E2CF6981C07464D3A444B412649EB4F695A2AB20731015379E36
              2E7F91A2F812CA3A189ED6C4AE32048A2AA5F24F206A41177BD6B9D5C5490934
              3B157E4CC1CC2AB4C7337FCBF64087C0CA0714BC03418BDB596C8C310BA58A87
              24627EAF4D5FAC8C287F0A124FBCAC2CCBA5D6F412249E78990D2EF25A9078D2
              5E1C4837826CDCCEC2E0B5DECE26F381E88CF3BCF3B0275956036D556C985C35
              2E210000000049454E44AE426082}
            Layout = blGlyphRight
            ParentShowHint = False
            ShowHint = True
            OnClick = btnSimularParcelasClick
          end
          object cxGrid2: TcxGrid
            Left = 301
            Top = 2
            Width = 274
            Height = 197
            TabOrder = 4
            object cxGrid2DBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = dmOrdemServico.dstOSParcelasFinan
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Kind = skSum
                  Column = cxGrid2DBTableView1VALOR
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              object cxGrid2DBTableView1IDPARC: TcxGridDBColumn
                DataBinding.FieldName = 'IDPARC'
                Options.Editing = False
                Width = 43
              end
              object cxGrid2DBTableView1VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'VALOR'
              end
              object cxGrid2DBTableView1VENCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'VENCIMENTO'
                Width = 75
              end
              object cxGrid2DBTableView1STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = dmPrincipal.imgGeral
                Properties.Items = <
                  item
                    ImageIndex = 0
                    Value = 0
                  end
                  item
                    ImageIndex = 1
                    Value = 1
                  end>
                Width = 50
              end
            end
            object cxGrid2Level1: TcxGridLevel
              GridView = cxGrid2DBTableView1
            end
          end
          object btnConfirmarParcelas: TJvXPButton
            Left = 301
            Top = 205
            Width = 274
            Height = 31
            Hint = 'CRMi|Simular Parcelas|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Confirmar Parcelas'
            TabOrder = 5
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
              0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000001
              5349444154384F8DD54D2B45411CC7F123C23BB88937E005781116521EA27829
              2C8814457767C94259B0E14558D87A4A62614FCAB3C2F7779AB9CD99FB9F73E6
              579F3A33F7CC9C39F3706E91C800167084477CE1DB5D1F6311BA272BD3B8C75F
              8307CC22995E6CC36A5CA78D3E7465135683941F2CE3191A482513F885D5D0A2
              CE66A08CE109936589687273E6CCFBC438C28CE20C832A6862AD86168DCC5A88
              16AE31AFC201C246A9D1D6757609DD73A88A1B57900D68B5E38758AFA90CE316
              FEBE3B142FAEB08B1E55907E9C42F53923F3DE502EFB397C673E5AAC13E47626
              AF28AE5C41FB3027F16B86545F99AF2555D4243532AF5C9478DBA43A6DEA4CCA
              6DA355BD7015DE16C28C20F59A9E1ED639D3D6D15B8132046DDAF0B798DA768E
              9ECF2AE21B7710EED394757445DB660D56833A3A0CF196AB640AB91F58FFC569
              8C36F51CF6A0C97EC787BBDE8756D3F80B288A7F39FDE698A4E50C1900000000
              49454E44AE426082}
            Layout = blGlyphRight
            ParentShowHint = False
            ShowHint = True
            OnClick = btnConfirmarParcelasClick
          end
        end
        object tsFolha: TTabSheet
          Caption = 'Condi'#231#227'o de Pagamento - Folha'
          ImageIndex = 1
          object GroupBox1: TGroupBox
            Left = 3
            Top = 16
            Width = 137
            Height = 52
            Caption = ' Total '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object Label6: TLabel
              Left = 48
              Top = 22
              Width = 54
              Height = 19
              Caption = '100 %'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object GroupBox2: TGroupBox
            Left = 146
            Top = 16
            Width = 137
            Height = 52
            Caption = ' N'#250'mero de Parcelas '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object edtNumParcelasFolha: TDBEdit
              Left = 38
              Top = 20
              Width = 54
              Height = 27
              DataField = 'PARCFOLHA'
              DataSource = dmOrdemServico.dtsCRMOsPrd
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
            end
          end
          object GroupBox3: TGroupBox
            Left = 3
            Top = 74
            Width = 137
            Height = 52
            Caption = ' Primeiro Vencimento '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            object dtDataVencimentoFolha: TJvDBDateTimePicker
              Left = 14
              Top = 21
              Width = 106
              Height = 26
              Date = 42020.494489155090000000
              Time = 42020.494489155090000000
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DropDownDate = 41666.000000000000000000
              NullText = ' '
              DataField = 'VENCFOLHA'
              DataSource = dmOrdemServico.dtsCRMOsPrd
            end
          end
          object btnSimularParcelasFolha: TJvXPButton
            Left = 146
            Top = 95
            Width = 137
            Height = 31
            Hint = 'CRMi|Simular Parcelas|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Simular Parcelas'
            TabOrder = 3
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
              0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
              D949444154384FB594410AC23010458B1E4E5C24D32E7A0F11445D1910D47A08
              5D7A33779EC1FEA49352C3D0A669FDF01669332F991092C544EB62A7757EE4E1
              B44074025FA6E2CF6981C07464D3A444B412649EB4F695A2AB20731015379E36
              2E7F91A2F812CA3A189ED6C4AE32048A2AA5F24F206A41177BD6B9D5C5490934
              3B157E4CC1CC2AB4C7337FCBF64087C0CA0714BC03418BDB596C8C310BA58A87
              24627EAF4D5FAC8C287F0A124FBCAC2CCBA5D6F412249E78990D2EF25A9078D2
              5E1C4837826CDCCEC2E0B5DECE26F381E88CF3BCF3B0275956036D556C985C35
              2E210000000049454E44AE426082}
            Layout = blGlyphRight
            ParentShowHint = False
            ShowHint = True
            OnClick = btnSimularParcelasFolhaClick
          end
          object cxGrid1: TcxGrid
            Left = 301
            Top = 16
            Width = 274
            Height = 132
            TabOrder = 4
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = dmOrdemServico.dstOSParcelasFolha
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsView.GroupByBox = False
              object cxGridDBTableView1IDPARC: TcxGridDBColumn
                DataBinding.FieldName = 'IDPARC'
                Options.Editing = False
                Width = 43
              end
              object cxGridDBTableView1PERCENTUAL: TcxGridDBColumn
                DataBinding.FieldName = 'PERCENTUAL'
                Options.Editing = False
                Width = 63
              end
              object cxGridDBTableView1VENCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'VENCIMENTO'
                Width = 77
              end
              object cxGridDBTableView1STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = dmPrincipal.imgGeral
                Properties.Items = <
                  item
                    ImageIndex = 0
                    Value = 0
                  end
                  item
                    ImageIndex = 1
                    Value = 1
                  end>
                Width = 50
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
          object btnConfirmarParcelasFolha: TJvXPButton
            Left = 301
            Top = 154
            Width = 274
            Height = 31
            Hint = 'CRMi|Simular Parcelas|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Confirmar Parcelas'
            TabOrder = 5
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
              0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000001
              5349444154384F8DD54D2B45411CC7F123C23BB88937E005781116521EA27829
              2C8814457767C94259B0E14558D87A4A62614FCAB3C2F7779AB9CD99FB9F73E6
              579F3A33F7CC9C39F3706E91C800167084477CE1DB5D1F6311BA272BD3B8C75F
              8307CC22995E6CC36A5CA78D3E7465135683941F2CE3191A482513F885D5D0A2
              CE66A08CE109936589687273E6CCFBC438C28CE20C832A6862AD86168DCC5A88
              16AE31AFC201C246A9D1D6757609DD73A88A1B57900D68B5E38758AFA90CE316
              FEBE3B142FAEB08B1E55907E9C42F53923F3DE502EFB397C673E5AAC13E47626
              AF28AE5C41FB3027F16B86545F99AF2555D4243532AF5C9478DBA43A6DEA4CCA
              6DA355BD7015DE16C28C20F59A9E1ED639D3D6D15B8132046DDAF0B798DA768E
              9ECF2AE21B7710EED394757445DB660D56833A3A0CF196AB640AB91F58FFC569
              8C36F51CF6A0C97EC787BBDE8756D3F80B288A7F39FDE698A4E50C1900000000
              49454E44AE426082}
            Layout = blGlyphRight
            ParentShowHint = False
            ShowHint = True
            OnClick = btnConfirmarParcelasFolhaClick
          end
        end
        object tsDadosFinan: TTabSheet
          Caption = 'Dados Financeiros'
          ImageIndex = 2
          OnShow = tsDadosFinanShow
          object Label8: TLabel
            Left = 19
            Top = 136
            Width = 59
            Height = 13
            Caption = 'Conta Caixa'
          end
          object Label7: TLabel
            Left = 19
            Top = 94
            Width = 78
            Height = 13
            Caption = 'Plano Financeiro'
          end
          object Label10: TLabel
            Left = 19
            Top = 11
            Width = 55
            Height = 13
            Caption = 'Fornecedor'
          end
          object Label12: TLabel
            Left = 19
            Top = 52
            Width = 164
            Height = 13
            Caption = 'Natureza Or'#231'ament'#225'ria Financeira'
          end
          object dbedt_CODCXA: TDBEdit
            Left = 19
            Top = 151
            Width = 78
            Height = 21
            Color = clWhite
            DataField = 'CODCXA'
            DataSource = dmOrdemServico.dtsCRMOsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            OnExit = dbedt_CODCXAExit
          end
          object dbedtcodcxa_descricao: TDBEdit
            Left = 100
            Top = 151
            Width = 298
            Height = 21
            CharCase = ecUpperCase
            Color = clWhite
            DataField = 'CODCXADESC'
            DataSource = dmOrdemServico.dtsCRMOsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 7
            OnExit = dbedt_CODCXAExit
          end
          object dbedt_CODTB1FLX: TDBEdit
            Left = 19
            Top = 109
            Width = 78
            Height = 21
            Color = clWhite
            DataField = 'CODTB1FLX'
            DataSource = dmOrdemServico.dtsCRMOsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            OnExit = db
          end
          object dbedtcodtb1flx_descricao: TDBEdit
            Left = 100
            Top = 109
            Width = 298
            Height = 21
            CharCase = ecUpperCase
            Color = clWhite
            DataField = 'CODTB1FLXDESC'
            DataSource = dmOrdemServico.dtsCRMOsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            OnExit = db
          end
          object dbedt_CODCFO: TDBEdit
            Left = 19
            Top = 26
            Width = 78
            Height = 21
            Color = clWhite
            DataField = 'CODCFO'
            DataSource = dmOrdemServico.dtsCRMOsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = dbedt_CODCFOExit
          end
          object dbedtcodcfo_nomefantasia: TDBEdit
            Left = 100
            Top = 26
            Width = 298
            Height = 21
            CharCase = ecUpperCase
            Color = clWhite
            DataField = 'CODCFONOME'
            DataSource = dmOrdemServico.dtsCRMOsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = dbedt_CODCFOExit
          end
          object dbedt_CODTBORCAMENTO: TDBEdit
            Left = 19
            Top = 67
            Width = 78
            Height = 21
            Color = clWhite
            DataField = 'CODTBORCAMENTO'
            DataSource = dmOrdemServico.dtsCRMOsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnExit = dbedt_CODTBORCAMENTOExit
          end
          object dbedtCODTBORCAMENTO_DESCRICAO: TDBEdit
            Left = 100
            Top = 67
            Width = 298
            Height = 21
            CharCase = ecUpperCase
            Color = clWhite
            DataField = 'CODTBORCAMENTODESC'
            DataSource = dmOrdemServico.dtsCRMOsPrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnExit = dbedt_CODTBORCAMENTOExit
          end
        end
      end
    end
    object tsFuncionarios: TTabSheet
      Caption = 'Funcion'#225'rios - Desconto'
      ImageIndex = 2
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 596
        Height = 41
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object Bevel2: TBevel
          Left = 65
          Top = 13
          Width = 16
          Height = 22
          Shape = bsLeftLine
        end
        object btnAddFunc: TJvXPButton
          Left = 9
          Top = 13
          Width = 22
          Height = 22
          Hint = 'CRMi|Inserir Funcion'#225'rio'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 0
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
            5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
            8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
            314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
            0049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btnAddFuncClick
        end
        object btnExcluirFunc: TJvXPButton
          Left = 37
          Top = 13
          Width = 22
          Height = 22
          Hint = 'CRMi|Excluir Funcion'#225'rio'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 1
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
            D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
            67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
            01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
            A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
            40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
            BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
            A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
            1AB30000000049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btnExcluirFuncClick
        end
        object pFolha: TPanel
          Left = 70
          Top = 1
          Width = 106
          Height = 40
          BevelOuter = bvNone
          TabOrder = 2
          object Label13: TLabel
            Left = 1
            Top = -3
            Width = 98
            Height = 13
            Caption = 'Folha de Pagamento'
          end
          object btGerarFolha: TJvXPButton
            Left = 6
            Top = 12
            Width = 40
            Height = 22
            Hint = 'CRMi|Gerar Folha de Pagamento'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 0
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000001
              5D49444154384F9DD33B2F05411887F16DD08A4BA1415412A2D18A42A3F00D44
              A19288285412E2F219142E1FC01790D0282468241A22244AD746E21EC4F57926
              3BC9EE9E15897FF2CBD99D79DF3967F6CC2625E9C6124E70933A4EC79CFB35D5
              58C617BEF181F394D78E39B7086B73716013165D610C0D98C7101AD3B16B5863
              6D6E911538B18B7A07483B1EB18326078873D6586B4F48273E71010BAAB00A8B
              A2378CC35873097BEC4D1660D188376414DEAFE3090738840D6D30D65A636F78
              C2EFA8F586CCC0C959DC630D5DB0A905C65A7BEC0DFBF449C7B8771B5D4477F0
              D7F4219B333C7B515CC0B4620EEEDD6F72213F7B11634F58A0B88529ECA319B7
              D8C0205C641AC65ACF46D842F1210EC0FB2DBCE0147BF010F5C0E41E62075CCD
              BF269E8149BCC222B99509988ABFD1783C2DCC1EA43A3C603BBD36CE551C2453
              83B2A33C8C7EFC79948D03BE71FF7A99B289AFF3117C0EF2BAE4754E921FCC6E
              7F9471438CE30000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btGerarFolhaClick
          end
          object btEstornarFolha: TJvXPButton
            Left = 52
            Top = 12
            Width = 40
            Height = 22
            Hint = 'CRMi|Estornar Folha de Pagamento'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 1
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
              0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
              AE49444154384FEDD3BD0902311887F1EC616361292A0A0A16DA890B388AAD03
              B8832E20B88523B884F881829DA0CFDFBB8397239848C4EA1EF871B9146F91DC
              B9AABF54C7385BA6D7C201F7F75B62035CF0CC25D5C111C53099A186AFEBE204
              3BACF0C0060D44D5C319BE6196CE748A6023DCE01B52A6A14D041BE20ADF90B2
              1DA2EAC3DEB02CB1C6DEEC89BE86A8749EF6726CBA942DB4BFD0466C6D7CFAB0
              E75865CBF842BFDE247F56FD24E75E6C6D45096B6FD46E0000000049454E44AE
              426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btEstornarFolhaClick
          end
        end
      end
      object cxGrid3: TcxGrid
        Left = 0
        Top = 41
        Width = 596
        Height = 187
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object cxGridDBTableView2: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          Navigator.Buttons.PriorPage.Enabled = False
          Navigator.Buttons.PriorPage.Visible = False
          Navigator.Buttons.Prior.Visible = True
          Navigator.Buttons.NextPage.Enabled = False
          Navigator.Buttons.NextPage.Visible = False
          Navigator.Buttons.Insert.Enabled = False
          Navigator.Buttons.Insert.Visible = False
          Navigator.Buttons.Append.Enabled = False
          Navigator.Buttons.Delete.Enabled = False
          Navigator.Buttons.Delete.Visible = False
          Navigator.Buttons.Edit.Enabled = False
          Navigator.Buttons.Edit.Visible = False
          Navigator.Buttons.Post.Enabled = False
          Navigator.Buttons.Post.Visible = False
          Navigator.Buttons.Cancel.Enabled = False
          Navigator.Buttons.Cancel.Visible = False
          Navigator.Buttons.Refresh.Enabled = False
          Navigator.Buttons.Refresh.Visible = False
          Navigator.Buttons.SaveBookmark.Enabled = False
          Navigator.Buttons.SaveBookmark.Visible = False
          Navigator.Buttons.GotoBookmark.Enabled = False
          Navigator.Buttons.GotoBookmark.Visible = False
          Navigator.Buttons.Filter.Enabled = False
          Navigator.Buttons.Filter.Visible = False
          FilterBox.CustomizeDialog = False
          DataController.DataSource = dmOrdemServico.dtsOsFunc
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          DateTimeHandling.IgnoreTimeForFiltering = True
          DateTimeHandling.DateFormat = 'DD/MM/YYYY'
          DateTimeHandling.Grouping = dtgByDate
          DateTimeHandling.HourFormat = 'HH:NN:SS'
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.InvertSelect = False
          OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
          OptionsView.Indicator = True
          object cxGridDBTableView2CHAPA: TcxGridDBColumn
            DataBinding.FieldName = 'CHAPA'
            Width = 97
          end
          object cxGridDBTableView2NOME: TcxGridDBColumn
            DataBinding.FieldName = 'NOME'
            Width = 394
          end
          object cxGridDBTableView2STATUS: TcxGridDBColumn
            DataBinding.FieldName = 'STATUS'
            PropertiesClassName = 'TcxImageComboBoxProperties'
            Properties.Images = dmPrincipal.imgGeral
            Properties.Items = <
              item
                ImageIndex = 0
                Value = 0
              end
              item
                ImageIndex = 1
                Value = 1
              end>
            Width = 50
          end
        end
        object cxGridLevel2: TcxGridLevel
          GridView = cxGridDBTableView2
        end
      end
      object pCadastroFunc: TPanel
        Left = 0
        Top = 228
        Width = 596
        Height = 46
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 2
        Visible = False
        object Label11: TLabel
          Left = 11
          Top = 2
          Width = 55
          Height = 13
          Caption = 'Funcion'#225'rio'
        end
        object dbedt_CHAPA: TDBEdit
          Left = 10
          Top = 17
          Width = 87
          Height = 21
          Color = clInfoBk
          DataField = 'CHAPA'
          DataSource = dmOrdemServico.dtsOsFunc
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnExit = dbedt_CHAPAExit
        end
        object dbedtPFUNC_NOME: TDBEdit
          Left = 103
          Top = 17
          Width = 277
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NOME'
          DataSource = dmOrdemServico.dtsOsFunc
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnExit = dbedt_CHAPAExit
        end
        object btnSalvarFunc: TJvXPButton
          Left = 396
          Top = 11
          Width = 37
          Height = 31
          Hint = 'CRMi|Salvar Funcion'#225'rio'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 2
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
            000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
            1974455874536F6674776172650041646F626520496D616765526561647971C9
            653C000001DB494441545847C5D1BD4A2B61100660955389880316923F922637
            10D86B10A244489126458AB0A408849CDE5A38C7664DA7C55E828560632596D6
            E2157817C2F8669985C9EE7C7E5943D6E261F9E62F2F6487997F95592C93592C
            93592C53AE309FCFF7E0C470909D75C1ECBEECEC5A7D2D57C012011B2EB3B32E
            980D656701DF86C81566B319011B9C01D00BE141B4E59DEE2DC0192257984EA7
            046C7006402F52730184EABDB4003344AE30994C08D8E00C805EA4E60208D53B
            7503B9102B8FA5F1784CC0066700F422351740A8DE5A3BBBBBF2581A8D46046C
            7006402F52730184EAADF9030C874302363803A017A9B90042F5D6FC01068301
            011B9C01D03B872B518310AC1BFE00FD7E9F800D5770BCA6BF60DDF007E8F57A
            04BC25FE00DD6E9780B7C41FA0D3E910B078CCF68BC28D58DDF30768B55A042C
            9200F85EC35D41B7B21B437ACF1FA0D96C12B04802E07B0F2F053DCB6E0CE93D
            7F8046A341C062E3BF00376275CF1FA05EAF13B04802E0FB0CEF05BDC96E0CE9
            BD1F07B884FF05FD93DD62016AB51A018B2400BE87705494ECC690DEF307A856
            AB042C9200F87EA8DABA3E653756B51F0738858B827AB2BB51805738DBD013AC
            1FA052A910F096AC15600F4EB6E44FF6F7561EBFC12C96C92C96C92C968777BE
            0023740476AA67A0A00000000049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btnSalvarFuncClick
        end
        object btnCancelarFunc: TJvXPButton
          Left = 439
          Top = 11
          Width = 34
          Height = 31
          Hint = 'CRMi|Cancelar'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 3
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
            000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
            1974455874536F6674776172650041646F626520496D616765526561647971C9
            653C00000193494441545847DDCEAF4B835118C5F10982D9BA5F6CA041933083
            D1302C0B131606B230615C160663D8048BCDBF416D36837151D0208849906BF3
            1FD032ED8FDFC13B7891B3C1F5C22B183E30CE73DEBB9333B33F25C32CC9304B
            32CC920CB324C34546A3D132B671805EE210BB5855DF2C22C379923FF1B03926
            3856DFCE234365381C6E6282779CA08EADC40EBA7882E148BDA1C850190C0667
            F8C09ABA4F715BC6186FEAAEC850E9F7FB37B850B7343A7B30ACA8FB4F324CEB
            F57A97F0F8C47BF27B9137185EF18275F5EE8C0C67BADD6E0B96B8C3758009A6
            DFDD6249BD3F25C3994EA7738A7B18EAAA330F7D8F0F9C634375A66498D66EB7
            1D0C4103E87B3CAB5B9A0CD35AAD96832168007D8FF801CD66D3C1103480BE47
            FC8046A3E160081A40DF237E40AD567330040DA0EF113FA05AAD3A188206D0F7
            881F50A9541C0C4103E87BC40F2897CB0E86A001F43DE207944A250743D000FA
            1EFF6040B1587430040DA0EF113FA0502838188206D0F7F85F031E310EF085F8
            01F97C7E1F0FBF74A5DE4C93619664982519664986D9B1DC37606AE2823F9667
            410000000049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btnCancelarFuncClick
        end
      end
    end
  end
end
