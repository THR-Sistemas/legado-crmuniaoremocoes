inherited frmVisaoTicketCar: TfrmVisaoTicketCar
  Caption = 'Importa'#231#227'o de Dados'
  ClientHeight = 510
  ClientWidth = 1051
  OnShow = FormShow
  ExplicitWidth = 1057
  ExplicitHeight = 539
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 491
    Width = 1051
    ExplicitTop = 491
    ExplicitWidth = 1051
  end
  object pFundo: TPanel
    Left = 0
    Top = 0
    Width = 1051
    Height = 491
    Align = alClient
    ParentBackground = False
    TabOrder = 1
    object pTopo: TPanel
      Left = 1
      Top = 1
      Width = 1049
      Height = 104
      Align = alTop
      TabOrder = 0
      object GroupBox1: TGroupBox
        Left = 1
        Top = 1
        Width = 1047
        Height = 102
        Align = alClient
        Caption = '  Selecione o Arquivo TXT que deseja importar '
        TabOrder = 0
        object Label1: TLabel
          Left = 681
          Top = 61
          Width = 256
          Height = 14
          Caption = ' Linhas em Vermelho necessitam de rateio'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 681
          Top = 76
          Width = 403
          Height = 14
          Caption = ' Linhas em Amarelo n'#227'o possuem o objeto cadastrado no sistema'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtCaminho: TEdit
          Left = 16
          Top = 28
          Width = 321
          Height = 21
          ReadOnly = True
          TabOrder = 0
        end
        object btnAbrir: TJvXPButton
          Left = 342
          Top = 22
          Width = 107
          Height = 33
          Hint = 'Abrir Arquivo TXT'
          CustomHint = dmPrincipal.BalloonHint1
          Caption = 'Abrir Arquivo'
          TabOrder = 1
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
            000000200806000000737A7AF40000000467414D410000B18F0BFC6105000000
            097048597300000B1300000B1301009A9C180000011B494441545847631805A3
            60148C0262C0E38986BB9E4C303A8D8C1FF769AEFBBF8A8119AA84B6E0C934CB
            DFCFA6DBFE47C64FFA74FFFFAFB767812AA13EF8742422E3F5B5C57FDE5C5FFA
            EFF5A579FF5EA1E1D75717FF03C9C1F0CB432DFF9EEF2A43C57BAAFF3D79F2E4
            D7952B57E4A0C6120F3EEE347BF26997C97F62F1C72DC6FF9F4ED4FEFFB84713
            8E9FF46BFF7FFEFCF9FFEBD7AF2B408D251E90EA0010063B6212C21174770008
            233B62401C00C21FB6421C31600E006190239E4DD31B380780F0C79DB603EB80
            4F7BED471D30841D707FB5C1CFBBABF5FF5382EFAF3622DF017757EAFDBEBD42
            FF3F25F8CE4A83FF0F1F3E3C76E3C60D11A8B1C483279B4C7C9FAC370CA7043F
            DBA81704356E148C8251300A700006060054293580C2D6AC110000000049454E
            44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btnAbrirClick
        end
        object btnCarregar: TJvXPButton
          Left = 455
          Top = 22
          Width = 107
          Height = 33
          Hint = 'Carregar Importa'#231#227'o'
          CustomHint = dmPrincipal.BalloonHint1
          Caption = 'Carregar'
          TabOrder = 2
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
            000000200806000000737A7AF40000000467414D410000B18F0BFC6105000005
            7D494441545847C5935B4C146714C727B60F6D63AB03E5B2EE65167657A05089
            A50F4D4C93F6A10F4D93DA077B89A6491F9AA68D090A1590A208A258ACA01444
            D95D117051845561B9A9082A20B8CA526F15AF4DD098DA8250625BDD7A393DE7
            9B9D61D61D76796A1F7EF9CE77BE73FEFF33DFCC7000F0BFA29AFC2F514D06A3
            D26D2CB0BA8587B641BDD7EE2174DE5D1EED3FF62142E3B579340F90BFAD839A
            87F6B3962755836F3E2A6C8DF7ACAAD51BD5F40212C1B09E89CD749C4F79EA1E
            4F85BEB165D03BF629F48C2E6150DC37B6144EDDFB1C06C6BF84D3135F61FE13
            700E7F00CE6B8B606B57FC031C22F9594DBF4D302AFA05133ED163F7781A7826
            B38272D55BCAC8DA93025F6F4F8415F62438F44B0A14B8622671889794BA7E26
            C1B09D8D3D7278E4635543254393AB99F9DE738B61F9CE78585E99C0C8752641
            C3B584A7ABF6184A94BA7E26D351D6A7E72BDDA6C7BDA3CBA0F3D7F7A0F5F642
            68BEF51A348DC441CBED64E8B8B3084EFCBE04CE4CAC60E643F7D360C5AE3848
            B5CDC75564E5EE38705C8A87FC6603DDC22C493BC04C8DF25386CFAACE094FF7
            5DE72118CD23AF433FBEFF03C31F417AB549A4C6CCC8AAB74051A7052AFA0DF4
            2DBC2D690798A951DEAFEDAABE18017BAFF14169B8A1853EFC088B3ADE800C47
            0C23B32E1632F7C6C2BA26C4150BD517F49837EC91B403CCD428EBD58F3B86C3
            A0EE2A1F94C61B0274DDFD10B2F60990BDDF478300394E01D6B789583D3A58D3
            A81D97B403CCD42839A9F33AAEF0108AC69BB170F0660A1A6A61ED411DAC3D80
            1CD2417E8B16361ED1C1C6C33A28ED9B87DFC1BC3F25ED003335B6E200B5C33C
            84A2E18619EA8713F0BA3590EF8A66E4B9345078241ABE3F2652D213059B3A34
            93927680991A2527F5DE9ACB3C84623F0E507BC904056D91321B3A2261737704
            FC705CA4A42702B67445DF97B403CCD4283E6EF056FFCC4328EAAF9BA0B45778
            F29D330E82517434EAA1A41D60A6C6E66EA377F7451E42B1EF4A0CBEE798BFD6
            B7C7BCBCDC9EC8A9F18D35812169FB194D4751A7D15B75818750382EEBA1A0DD
            247FE1334135F92C85478D5EDB391ED4B02BA8BEA8C15FCD34A6A6311DAAC967
            C16BF55A7FE22114F6F311F8D55B46D534A6430E36B52FC4DFC67C4FC4A258E7
            FFB1A1DDF4A472888750D8CF87E32F18F7687D8B6582C847F25ACC13792EF3F8
            BA66F32879487E1272507C2CE95D2A383812054DB70468BFB3003AEFBE03DDBF
            BDCF723B3D7C48A88EEAA98FFA49877204696F6A4B7E4B694EC8011670544085
            749DF444D2D592F88EB333C386F51256D4A05532270FA539210785ADC9DCC6B6
            643604C66C001294CC2BCECC0CE975500FADA4256A2E408F057EE6841C6C7025
            21895C4173121BA2C095083B0679281B0883ED285CEE9E193470F9E930A8706B
            01F59839698AFA497EE6841CE41F8AF7831A716542DB7AC2A1EC340E33034A7B
            C3590FF5FA34FC7495E6841CAC739AB95C445A0912C03D132C39118E8384C18F
            03BC2A744635549BEBB430734927B7714A57694EC8C19AFD462EA7DE38B53204
            36444EBD200FB15565886DBD6150DC2D9A632F33CF9175049F96B8579A137290
            5DA7E5B21D3AB6AE9611F724882B33D8D2F52A1BA4B41FAF1BA1818A314767D8
            C3CCA957D2C97650AC635AB4579A1372905113C5652AC8A8F5C5B422248C7B71
            8863E21004C594A333AA219D8C9A483F3DD2627B5C95E6841CA4578571DF5685
            FB50C65390417A9578D5642C99E31933976B778BFD58EBD74F28CD093958699B
            C3A5212B6D737DAB92A91C19A5D9E730630273CC9CCEA49A34AC97FA44C43342
            694E4C051C37CBC7733E5E405E44E622E14824A241745FE4C52C4EAD9C0DA93B
            6703C594F39D510DD5520FF59286A4C7F495E6CC5761FEBC0F292681D9C82B48
            34624004C48C5890441F14538ECEA8866AA9877A4943A9C9E2A90180FB177AEB
            8158C91540690000000049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btnCarregarClick
        end
        object btnFinalizar: TJvXPButton
          Left = 568
          Top = 22
          Width = 107
          Height = 33
          Hint = 'Finalizar Importa'#231#227'o'
          CustomHint = dmPrincipal.BalloonHint1
          Caption = 'Finalizar'
          TabOrder = 3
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
          ParentShowHint = False
          ShowHint = True
          OnClick = btnFinalizarClick
        end
        object ProgressBar1: TProgressBar
          Left = 16
          Top = 55
          Width = 320
          Height = 17
          TabOrder = 4
          Visible = False
        end
        object rgTipo: TRadioGroup
          Left = 342
          Top = 61
          Width = 333
          Height = 31
          Columns = 2
          ItemIndex = 0
          Items.Strings = (
            'Ticket Car'
            'Good Card')
          TabOrder = 5
        end
        object btnEstornar: TJvXPButton
          Left = 681
          Top = 22
          Width = 107
          Height = 33
          Hint = 'Finalizar Importa'#231#227'o'
          CustomHint = dmPrincipal.BalloonHint1
          Caption = 'Estornar'
          TabOrder = 6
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
      end
    end
    object cxGrid5: TcxGrid
      Left = 1
      Top = 105
      Width = 1049
      Height = 385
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
        OnCellDblClick = cxGridDBTableView4CellDblClick
        OnCustomDrawCell = cxGridDBTableView4CustomDrawCell
        DataController.DataSource = dtsDados
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = cxGridDBTableView4KMATUAL
          end
          item
            Kind = skSum
            Column = cxGridDBTableView4VALOR
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.DateFormat = 'DD/MM/YYYY'
        DateTimeHandling.Grouping = dtgByDate
        DateTimeHandling.HourFormat = 'HH:NN:SS'
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnSorting = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.InvertSelect = False
        OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object cxGridDBTableView4DATATRANSACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATATRANSACAO'
          Width = 99
        end
        object cxGridDBTableView4KMATUAL: TcxGridDBColumn
          DataBinding.FieldName = 'KMATUAL'
        end
        object cxGridDBTableView4QTDE: TcxGridDBColumn
          DataBinding.FieldName = 'QTDE'
        end
        object cxGridDBTableView4PLACA: TcxGridDBColumn
          DataBinding.FieldName = 'PLACA'
        end
        object cxGridDBTableView4VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'VALOR'
          Width = 80
        end
        object cxGridDBTableView4COMBUSTIVEL: TcxGridDBColumn
          DataBinding.FieldName = 'COMBUSTIVEL'
          Width = 163
        end
        object cxGridDBTableView4VALORUNIT: TcxGridDBColumn
          DataBinding.FieldName = 'VALORUNIT'
          Width = 80
        end
        object cxGridDBTableView4NUMNOTA: TcxGridDBColumn
          DataBinding.FieldName = 'NUMNOTA'
          Width = 107
        end
        object cxGridDBTableView4RATEADO: TcxGridDBColumn
          DataBinding.FieldName = 'RATEADO'
          Visible = False
        end
        object cxGridDBTableView4EXISTEPLACA: TcxGridDBColumn
          DataBinding.FieldName = 'EXISTEPLACA'
          Visible = False
        end
      end
      object cxGridLevel4: TcxGridLevel
        GridView = cxGridDBTableView4
      end
    end
    object pRateio: TJvCaptionPanel
      Left = 152
      Top = 98
      Width = 737
      Height = 357
      Buttons = []
      Caption = 'Rateio de Objetos'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = False
      TabOrder = 2
      Visible = False
      object Panel1: TPanel
        Left = 1
        Top = 26
        Width = 721
        Height = 258
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object cxGrid1: TcxGrid
          Left = 0
          Top = 43
          Width = 721
          Height = 215
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxGridDBTableView1: TcxGridDBTableView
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
            DataController.DataSource = dtsRateio
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Kind = skCount
              end
              item
                Kind = skSum
              end
              item
                Kind = skSum
                Column = cxGridDBTableView1VALORTOTAL
              end>
            DataController.Summary.SummaryGroups = <>
            DateTimeHandling.IgnoreTimeForFiltering = True
            DateTimeHandling.DateFormat = 'DD/MM/YYYY'
            DateTimeHandling.Grouping = dtgByDate
            DateTimeHandling.HourFormat = 'HH:NN:SS'
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.InvertSelect = False
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object cxGridDBTableView1DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAO'
              Width = 194
            end
            object cxGridDBTableView1PREFIXO: TcxGridDBColumn
              DataBinding.FieldName = 'PREFIXO'
              Width = 106
            end
            object cxGridDBTableView1PLACA: TcxGridDBColumn
              DataBinding.FieldName = 'PLACA'
              Width = 85
            end
            object cxGridDBTableView1QUANTIDADE: TcxGridDBColumn
              DataBinding.FieldName = 'QUANTIDADE'
              Width = 80
            end
            object cxGridDBTableView1VALORTOTAL: TcxGridDBColumn
              DataBinding.FieldName = 'VALORTOTAL'
              Width = 80
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxGridDBTableView1
          end
        end
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 721
          Height = 43
          Align = alTop
          TabOrder = 1
          object Label4: TLabel
            Left = 354
            Top = 2
            Width = 60
            Height = 13
            Caption = 'Valor Cart'#227'o'
          end
          object Label6: TLabel
            Left = 439
            Top = 2
            Width = 71
            Height = 13
            Caption = 'Valor Restante'
          end
          object btInserir: TJvXPButton
            Left = 7
            Top = 8
            Width = 22
            Height = 22
            Hint = 'CRMi|Inserir Item'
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
            OnClick = btInserirClick
          end
          object btEditar: TJvXPButton
            Left = 35
            Top = 8
            Width = 22
            Height = 22
            Hint = 'CRMi|Editar Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 1
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF4000000206348524D00007A25000080830000F9
              FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
              7300000B0C00000B0C013F4022C8000001A0494441545847C5D2B16A5A511CC7
              F194746F87DEBAA8E8031807A7BC426E8B8383431C2C38483088AFD03181AC3E
              400D66CBAB94DBFB14DAA943B859FCE77BC2B920F2D35C359C0A1FBC7EE5F03B
              822766F65FC918928C21C918928C21C918928CC79A4C269FF0417DB749C66330
              1C21C1B4C825643CD4783CFE82DF306F8A9D9790F150A3D1E8122BD89A29B65E
              42C67D0D87C30863FF7C8D156CCD8FCD3339198B1A0C069F112181E1C6F72BAC
              7C9BE174F36C4EC6A2FAFD7E84047F7107C3EB2578BFC22F6C1D77642CA2D7EB
              4548B044136D9877ABCE2832BEA5DBED4648B0441317C860DE0376FEF29C8CBB
              743A9D087FB0441331329837C747755691719B76BBFD15299668224606F3E628
              3CEEC8A8C4715C428A05CEE05E19CC9B63AF7147C64DAD56AB84140B34102383
              7973EC3DEEC8B8AE5EAF9790628106BE218379F728F4875364CCD56AB553A478
              4203DFF10CF3EE71F0B82363AE5AAD9EC3F0841B3CFBCFCE0C478D3B32E62A95
              CA4F9830C3D1E38E8C3946D405DE6DDC91715DB95CFEE73D6280771B77640C49
              C690640C49C690640C49C690640CC74E5E00167D0673DB624922000000004945
              4E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btEditarClick
          end
          object btExcluir: TJvXPButton
            Left = 63
            Top = 8
            Width = 22
            Height = 22
            Hint = 'CRMi|Excluir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 2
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
          object btSair: TJvXPButton
            Left = 625
            Top = 5
            Width = 85
            Height = 32
            Hint = 'CRMi|OK|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = '         OK   '
            TabOrder = 3
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C00000131494441545847C5D13D4AC45014C5F1310C825BC8476F65E1022C
              D2A60892224DC008294208C4308DC89436B380E9C5C2CA4E700BEEC1CA527001
              96D7238C701D4E92078E778A5F917FDE0B07321391BDA2D1128D9668B444A325
              1A5DF47D7F024FCA393B378546175DD7C520CA829D9B42A38BB66D6310C57640
              5DD73188623BA0AAAA1844F9FF0165597A70BC7101A2ACE0E7DD21BBCFD038A6
              288A25C888351CB0BB0C8D53F23C5F8110F7E0B13B4368749165D91A44798439
              3B3B864617699A7A700702CFE0FCDF351A5D25493287251CB1F72E68B444A325
              1A2DD168E9D743144597F061E06668400362E0960E08C3B00131C0070441D080
              C01BBC289FF0DD776572C0D5567FDDF45D991CF000A5F20EDB1FF90B3EC0F7FD
              06C4C0E08053B836704607EC038D9668B444A31D997D01F336207B3CF1A84300
              00000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btSairClick
          end
          object DBEdit1: TDBEdit
            Left = 354
            Top = 16
            Width = 79
            Height = 21
            CharCase = ecUpperCase
            Color = clWhite
            DataField = 'VALOR'
            DataSource = dtsDados
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ReadOnly = True
            TabOrder = 4
          end
          object edtRestante: TEdit
            Left = 439
            Top = 16
            Width = 82
            Height = 21
            ReadOnly = True
            TabOrder = 5
          end
        end
      end
      object pRateioInserir: TPanel
        Left = 1
        Top = 284
        Width = 721
        Height = 58
        Align = alBottom
        TabOrder = 1
        Visible = False
        object Label8: TLabel
          Left = 15
          Top = 6
          Width = 33
          Height = 13
          Caption = 'Objeto'
        end
        object Label2: TLabel
          Left = 354
          Top = 6
          Width = 56
          Height = 13
          Caption = 'Quantidade'
        end
        object Label3: TLabel
          Left = 439
          Top = 6
          Width = 24
          Height = 13
          Caption = 'Valor'
        end
        object dbedt_IDCRMOBJETO: TDBEdit
          Left = 15
          Top = 25
          Width = 79
          Height = 21
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'IDCRMOBJETO'
          DataSource = dtsRateio
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnExit = dbedt_IDCRMOBJETOExit
        end
        object dbedtObjetoOBJETO_DESCRICAO: TDBEdit
          Left = 100
          Top = 25
          Width = 248
          Height = 21
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'DESCRICAO'
          DataSource = dtsRateio
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnExit = dbedt_IDCRMOBJETOExit
        end
        object btnConfirmar: TJvXPButton
          Left = 525
          Top = 18
          Width = 94
          Height = 31
          Hint = 'CRMi|Confirmar Opera'#231#227'o|0'
          CustomHint = dmPrincipal.BalloonHint1
          Caption = 'Confirmar'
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
          OnClick = btnConfirmarClick
        end
        object btnCancelar: TJvXPButton
          Left = 625
          Top = 18
          Width = 90
          Height = 31
          Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
          CustomHint = dmPrincipal.BalloonHint1
          Caption = 'Cancelar '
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
          OnClick = btnCancelarClick
        end
        object DBEdit_Qtde: TDBEdit
          Left = 354
          Top = 25
          Width = 79
          Height = 21
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'QUANTIDADE'
          DataSource = dtsRateio
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
        end
        object DBEdit_valor: TDBEdit
          Left = 439
          Top = 25
          Width = 79
          Height = 21
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'VALORTOTAL'
          DataSource = dtsRateio
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 5
        end
      end
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 1000
    Top = 232
  end
  object cdsDados: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 1000
    Top = 112
    object cdsDadosDATATRANSACAO: TStringField
      DisplayLabel = 'Data Transa'#231#227'o'
      FieldName = 'DATATRANSACAO'
      Size = 60
    end
    object cdsDadosKMATUAL: TIntegerField
      DisplayLabel = 'Km Atual'
      FieldName = 'KMATUAL'
    end
    object cdsDadosQTDE: TFloatField
      DisplayLabel = 'Qtde.'
      FieldName = 'QTDE'
      DisplayFormat = '##,###,###0.00'
    end
    object cdsDadosPLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      Size = 10
    end
    object cdsDadosVALOR: TFloatField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      DisplayFormat = '##,###,###0.00'
    end
    object cdsDadosCOMBUSTIVEL: TStringField
      DisplayLabel = 'Combust'#237'vel'
      FieldName = 'COMBUSTIVEL'
      Size = 60
    end
    object cdsDadosVALORUNIT: TFloatField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'VALORUNIT'
      DisplayFormat = '##,###,###0.00'
    end
    object cdsDadosNUMNOTA: TIntegerField
      DisplayLabel = 'N'#250'mero da Nota'
      FieldName = 'NUMNOTA'
    end
    object cdsDadosCARTAORESERVA: TIntegerField
      FieldName = 'CARTAORESERVA'
    end
    object cdsDadosID: TIntegerField
      FieldName = 'ID'
    end
    object cdsDadosRATEADO: TIntegerField
      FieldName = 'RATEADO'
    end
    object cdsDadosEXISTEPLACA: TIntegerField
      FieldName = 'EXISTEPLACA'
    end
  end
  object dtsDados: TDataSource
    DataSet = cdsDados
    Left = 1000
    Top = 168
  end
  object cdsRateio: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    AfterInsert = cdsRateioAfterInsert
    Left = 944
    Top = 112
    object cdsRateioIDCRMOBJETO: TIntegerField
      FieldName = 'IDCRMOBJETO'
    end
    object cdsRateioQUANTIDADE: TFloatField
      DisplayLabel = 'Qtde.'
      FieldName = 'QUANTIDADE'
      DisplayFormat = '##,###,###0.00'
    end
    object cdsRateioVALORTOTAL: TFloatField
      DisplayLabel = 'Valor'
      FieldName = 'VALORTOTAL'
      DisplayFormat = '##,###,###0.00'
    end
    object cdsRateioDESCRICAO: TStringField
      DisplayLabel = 'Objeto'
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object cdsRateioPREFIXO: TStringField
      DisplayLabel = 'Prefixo'
      FieldName = 'PREFIXO'
      Size = 60
    end
    object cdsRateioPLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      Size = 10
    end
    object cdsRateioID: TIntegerField
      FieldName = 'ID'
    end
  end
  object dtsRateio: TDataSource
    DataSet = cdsRateio
    Left = 945
    Top = 166
  end
  object sqlImportacao: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 'SELECT * FROM CRMIMPORTACAO'#13#10'WHERE CODCOLIGADA =:CODCOLIGADA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftFMTBcd
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 152
    object sqlImportacaoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlImportacaoIDCRMIMPORTACAO: TFMTBCDField
      FieldName = 'IDCRMIMPORTACAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlImportacaoDATAIMPORTACAO: TSQLTimeStampField
      FieldName = 'DATAIMPORTACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlImportacaoUSUARIOIMPORTACAO: TWideStringField
      FieldName = 'USUARIOIMPORTACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
  end
  object dspImportacao: TDataSetProvider
    DataSet = sqlImportacao
    UpdateMode = upWhereKeyOnly
    Left = 48
    Top = 216
  end
  object cdsImportacao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspImportacao'
    AfterInsert = cdsImportacaoAfterInsert
    Left = 48
    Top = 280
    object cdsImportacaoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsImportacaoIDCRMIMPORTACAO: TFMTBCDField
      FieldName = 'IDCRMIMPORTACAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsImportacaoDATAIMPORTACAO: TSQLTimeStampField
      FieldName = 'DATAIMPORTACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsImportacaoUSUARIOIMPORTACAO: TWideStringField
      FieldName = 'USUARIOIMPORTACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
  end
  object dtsImportacao: TDataSource
    DataSet = cdsImportacao
    Left = 48
    Top = 344
  end
end
