object frmCadAcertoDespesaItem: TfrmCadAcertoDespesaItem
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Cadastro de Itens da Despesa'
  ClientHeight = 442
  ClientWidth = 757
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 107
    Height = 442
    Align = alLeft
    BevelOuter = bvNone
    ParentBackground = False
    ParentColor = True
    TabOrder = 0
    object Label2: TLabel
      Left = 0
      Top = 0
      Width = 107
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
      ExplicitWidth = 108
    end
    object btnConfirmar: TJvXPButton
      Left = 6
      Top = 20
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
      Left = 6
      Top = 56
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
  object PageControl1: TPageControl
    Left = 107
    Top = 0
    Width = 650
    Height = 442
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 1
    object TabSheet1: TTabSheet
      Caption = 'Dados'
      object pnlTrabalho: TPanel
        Left = 0
        Top = 0
        Width = 642
        Height = 414
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object Label3: TLabel
          Left = 6
          Top = 74
          Width = 97
          Height = 13
          Caption = 'Rela'#231#227'o de Despesa'
        end
        object Label5: TLabel
          Left = 303
          Top = 74
          Width = 26
          Height = 13
          Caption = 'Data '
        end
        object Label1: TLabel
          Left = 405
          Top = 123
          Width = 24
          Height = 13
          Caption = 'Valor'
        end
        object Label4: TLabel
          Left = 6
          Top = 123
          Width = 126
          Height = 13
          Caption = 'Adicionar Centro de Custo'
        end
        object rgTipoDocumento: TDBRadioGroup
          Left = 6
          Top = 7
          Width = 499
          Height = 58
          Align = alCustom
          Caption = ' Tipo de Documento '
          Columns = 4
          DataField = 'TIPODOCUMENTO'
          DataSource = dmAcertoDespesa.dtsAcertoDespesaItem
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          Items.Strings = (
            'NF'
            'CF'
            'RB'
            'NFE')
          ParentFont = False
          TabOrder = 0
          Values.Strings = (
            'NF'
            'CF'
            'RB'
            'NFE')
        end
        object dbedt_IDCRMTIPODESPESA: TDBEdit
          Left = 6
          Top = 93
          Width = 46
          Height = 21
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'IDCRMTIPODESPESA'
          DataSource = dmAcertoDespesa.dtsAcertoDespesaItem
          TabOrder = 1
          OnExit = dbedt_IDCRMTIPODESPESAExit
        end
        object dtData: TJvDBDateTimePicker
          Left = 303
          Top = 93
          Width = 96
          Height = 21
          Date = 42130.495791168980000000
          Time = 42130.495791168980000000
          Checked = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 3
          DropDownDate = 42475.000000000000000000
          NullText = ' '
          ShowToday = False
          ShowTodayCircle = False
          DataField = 'DATADESPESA'
          DataSource = dmAcertoDespesa.dtsAcertoDespesaItem
        end
        object dbValor: TDBEdit
          Left = 405
          Top = 142
          Width = 97
          Height = 21
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'VALOR'
          DataSource = dmAcertoDespesa.dtsTemp
          TabOrder = 6
        end
        object dbedtTIPODESPESA_DESCRICAO: TDBEdit
          Left = 55
          Top = 93
          Width = 242
          Height = 21
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'TIPODESPESA'
          DataSource = dmAcertoDespesa.dtsAcertoDespesaItem
          TabOrder = 2
          OnExit = dbedt_IDCRMTIPODESPESAExit
        end
        object cxGrid1: TcxGrid
          Left = 0
          Top = 177
          Width = 642
          Height = 237
          Align = alBottom
          TabOrder = 8
          object cxGrid1DBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dmAcertoDespesa.dtsAcertoItemCC
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Kind = skSum
              end
              item
                Kind = skSum
                Column = cxGrid1DBTableView1VALOR
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            object cxGrid1DBTableView1CODCCUSTO: TcxGridDBColumn
              DataBinding.FieldName = 'CODCCUSTO'
              Width = 124
            end
            object cxGrid1DBTableView1CENTROCUSTO: TcxGridDBColumn
              DataBinding.FieldName = 'CENTROCUSTO'
            end
            object cxGrid1DBTableView1VALOR: TcxGridDBColumn
              Caption = 'Valor'
              DataBinding.FieldName = 'VALOR'
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
        object dbedt_CODCCUSTO: TDBEdit
          Left = 6
          Top = 142
          Width = 131
          Height = 21
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'CODCCUSTO'
          DataSource = dmAcertoDespesa.dtsTemp
          TabOrder = 4
          OnExit = dbedt_CODCCUSTOExit
        end
        object dbedtDESCRICAO_NOME: TDBEdit
          Left = 143
          Top = 142
          Width = 256
          Height = 21
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'DESCRICAO'
          DataSource = dmAcertoDespesa.dtsTemp
          TabOrder = 5
        end
        object btnAdicionar: TJvXPButton
          Left = 509
          Top = 138
          Width = 92
          Height = 28
          Hint = 'CRMi|Adicionar Centro de Custo|0'
          CustomHint = dmPrincipal.BalloonHint1
          Caption = 'Adicionar'
          TabOrder = 7
          Layout = blGlyphRight
          ParentShowHint = False
          ShowHint = True
          OnClick = btnAdicionarClick
        end
        object btExcluir: TJvXPButton
          Left = 607
          Top = 138
          Width = 26
          Height = 27
          Hint = 'CRMi|Excluir Centro de Custo'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 9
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
          OnClick = btExcluirClick
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Anexos'
      ImageIndex = 1
      OnShow = TabSheet2Show
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 642
        Height = 30
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object btnAddAnexo: TJvXPButton
          Left = 9
          Top = 2
          Width = 22
          Height = 22
          Hint = 'CRMi|Inserir Anexo'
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
          OnClick = btnAddAnexoClick
        end
        object btnExcluirAnexo: TJvXPButton
          Left = 37
          Top = 2
          Width = 22
          Height = 22
          Hint = 'CRMi|Excluir Anexo'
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
          OnClick = btnExcluirAnexoClick
        end
        object btnAbrirAnexo: TJvXPButton
          Left = 65
          Top = 2
          Width = 87
          Height = 22
          Hint = 'Processar Ordem de Servi'#231'o'
          CustomHint = dmPrincipal.BalloonHint1
          Caption = 'Abrir Anexo'
          TabOrder = 2
          Glyph.Data = {
            07544269746D617036030000424D360300000000000036000000280000001000
            000010000000010018000000000000030000C40E0000C40E0000000000000000
            0000FFFFFFFFFFFF414141020202020202020202020202020202020202020202
            020202020202020202020202414141FFFFFFFFFFFF4444440505050505050505
            0505050505050505050505050505050505050505050505050505050505050544
            4444FFFFFF090909090909656565D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFD1D1D1656565090909090909FFFFFF0C0C0C0C0C0CD2D2D2FFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D20C0C0C0C
            0C0CFFFFFF0F0F0F0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFA6A6A61E1E1ED3D3D3
            FFFFFFFFFFFFFFFFFFFFFFFF0F0F0F0F0F0FFFFFFF131313131313FFFFFFFFFF
            FFFFFFFFA7A7A7131313131313313131FFFFFFFFFFFFFFFFFFFFFFFF13131313
            1313FFFFFF161616161616FFFFFFFFFFFFA9A9A9161616161616161616161616
            5F5F5FFFFFFFFFFFFFFFFFFF161616161616FFFFFF1A1A1A1A1A1AFFFFFFAAAA
            AA1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A9B9B9BFFFFFFFFFFFFA9A9A91A
            1A1AFFFFFF1D1D1D1D1D1DFFFFFF1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D
            1D1D1D1D1D1DD6D6D6FFFFFFFFFFFFB9B9B9FFFFFF202020202020FFFFFFACAC
            AC2020202020204A4A4AFFFFFF4A4A4A2020202020203C3C3CF2F2F2FFFFFFFF
            FFFFFFFFFF242424242424FFFFFFFFFFFFADADAD4D4D4DFFFFFFFFFFFFFFFFFF
            4D4D4D242424242424696969FFFFFFFFFFFFFFFFFF272727272727D7D7D7FFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF505050272727272727A1A1A1FF
            FFFFFFFFFF2B2B2B2B2B2B7B7B7BCBCBCBCBCBCBCBCBCBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFF5252522B2B2B606060FFFFFFFFFFFF6262622E2E2E2E2E2E2E2E
            2E2E2E2E2E2E2E2E2E2EB2B2B2FFFFFFFFFFFFFFFFFFFFFFFF5555558A8A8AFF
            FFFFFFFFFFFFFFFF656565313131313131313131313131313131313131BFBFBF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFF}
          ParentShowHint = False
          ShowHint = True
          OnClick = btnAbrirAnexoClick
        end
      end
      object cxGrid5: TcxGrid
        Left = 0
        Top = 30
        Width = 642
        Height = 384
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object cxGridDBTableView4: TcxGridDBTableView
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
          DataController.DataSource = dmAcertoDespesa.dtsAnexos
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
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBTableView4IDCRMANEXO: TcxGridDBColumn
            DataBinding.FieldName = 'IDCRMANEXO'
            Width = 75
          end
          object cxGridDBTableView4CAMINHO: TcxGridDBColumn
            DataBinding.FieldName = 'CAMINHO'
            Width = 530
          end
        end
        object cxGridLevel4: TcxGridLevel
          GridView = cxGridDBTableView4
        end
      end
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 559
    Top = 176
  end
end
