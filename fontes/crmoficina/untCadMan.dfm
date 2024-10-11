inherited frmCadMan: TfrmCadMan
  Caption = 'CRMi - Cadastro de Man'
  ClientHeight = 498
  ClientWidth = 959
  ExplicitWidth = 965
  ExplicitHeight = 527
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 479
    Width = 959
    ExplicitTop = 479
    ExplicitWidth = 959
  end
  inherited pnlBotoes: TPanel
    Height = 479
    ExplicitHeight = 479
    inherited PageControl1: TPageControl
      Height = 450
      ActivePage = tbs1
      ExplicitHeight = 450
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 422
        inherited Panel1: TPanel
          Height = 422
          ExplicitHeight = 422
          inherited btnAdicionar: TJvXPButton
            Top = 20
            ExplicitTop = 20
          end
          inherited btnEditar: TJvXPButton
            Top = 61
            ExplicitTop = 61
          end
          inherited btnExcluir: TJvXPButton
            Top = 102
            ExplicitTop = 102
          end
          inherited btnAtualizar: TJvXPButton
            Top = 143
            ExplicitTop = 143
          end
          inherited btSair: TJvXPButton
            Top = 184
            ExplicitTop = 184
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 422
        inherited Panel2: TPanel
          Height = 422
          ExplicitHeight = 422
          inherited btnConfirmar: TJvXPButton
            Top = 20
            ExplicitTop = 20
          end
          inherited btnCancelar: TJvXPButton
            Top = 56
            ExplicitTop = 56
          end
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 450
      ExplicitTop = 450
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 843
    Height = 479
    ExplicitLeft = 118
    ExplicitTop = -3
    ExplicitWidth = 843
    ExplicitHeight = 479
    object Label6: TLabel
      Left = 14
      Top = 25
      Width = 61
      Height = 13
      Caption = 'Identificador'
    end
    object Label7: TLabel
      Left = 101
      Top = 25
      Width = 73
      Height = 13
      Caption = 'N'#186' do Contrato'
    end
    object dbID: TDBEdit
      Left = 14
      Top = 44
      Width = 81
      Height = 21
      Color = clSilver
      DataField = 'IDCRMMAN'
      DataSource = dmMan.dtsMan
      ParentShowHint = False
      ReadOnly = True
      ShowHint = True
      TabOrder = 0
    end
    object dbDESCRICAO: TDBEdit
      Left = 101
      Top = 44
      Width = 81
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'NUMCONTRATO'
      DataSource = dmMan.dtsMan
      TabOrder = 1
    end
    object GroupBox1: TGroupBox
      Left = 14
      Top = 79
      Width = 227
      Height = 77
      Caption = ' Primeiro Periodo '
      TabOrder = 2
      object Label5: TLabel
        Left = 10
        Top = 29
        Width = 53
        Height = 13
        Caption = 'Data Inicial'
      end
      object Label3: TLabel
        Left = 112
        Top = 29
        Width = 48
        Height = 13
        Caption = 'Data Final'
      end
      object dtDataEncerramento: TJvDBDateTimePicker
        Left = 10
        Top = 44
        Width = 96
        Height = 21
        Date = 0.462887060188222700
        Time = 0.462887060188222700
        ParentShowHint = False
        ShowHint = False
        TabOrder = 0
        NullText = ' '
        ShowToday = False
        ShowTodayCircle = False
        DataField = 'DATAINICIALPRIMEIRO'
        DataSource = dmMan.dtsMan
      end
      object JvDBDateTimePicker1: TJvDBDateTimePicker
        Left = 112
        Top = 44
        Width = 96
        Height = 21
        Date = 0.462887060188222700
        Time = 0.462887060188222700
        ParentShowHint = False
        ShowHint = False
        TabOrder = 1
        NullText = ' '
        ShowToday = False
        ShowTodayCircle = False
        DataField = 'DATAFINALPRIMEIRO'
        DataSource = dmMan.dtsMan
      end
    end
    object GroupBox2: TGroupBox
      Left = 270
      Top = 79
      Width = 235
      Height = 77
      Caption = ' Segundo Periodo '
      TabOrder = 3
      object Label4: TLabel
        Left = 18
        Top = 29
        Width = 53
        Height = 13
        Caption = 'Data Inicial'
      end
      object Label8: TLabel
        Left = 120
        Top = 29
        Width = 48
        Height = 13
        Caption = 'Data Final'
      end
      object JvDBDateTimePicker2: TJvDBDateTimePicker
        Left = 18
        Top = 44
        Width = 96
        Height = 21
        Date = 0.462887060188222700
        Time = 0.462887060188222700
        ParentShowHint = False
        ShowHint = False
        TabOrder = 0
        NullText = ' '
        ShowToday = False
        ShowTodayCircle = False
        DataField = 'DATAINICIALSEGUNDO'
        DataSource = dmMan.dtsMan
      end
      object JvDBDateTimePicker3: TJvDBDateTimePicker
        Left = 120
        Top = 48
        Width = 96
        Height = 21
        Date = 0.462887060188222700
        Time = 0.462887060188222700
        ParentShowHint = False
        ShowHint = False
        TabOrder = 1
        NullText = ' '
        ShowToday = False
        ShowTodayCircle = False
        DataField = 'DATAFINALSEGUNDO'
        DataSource = dmMan.dtsMan
      end
    end
    object btInserir: TJvXPButton
      Left = 17
      Top = 168
      Width = 24
      Height = 24
      Hint = 'CRMi|Inserir Item'
      CustomHint = dmPrincipal.BalloonHint1
      TabOrder = 4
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
      Left = 47
      Top = 168
      Width = 24
      Height = 24
      Hint = 'CRMi|Editar Item'
      CustomHint = dmPrincipal.BalloonHint1
      TabOrder = 5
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
      Left = 77
      Top = 168
      Width = 24
      Height = 24
      Hint = 'CRMi|Excluir Item'
      CustomHint = dmPrincipal.BalloonHint1
      TabOrder = 6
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
    object cxGrid1: TcxGrid
      Left = 14
      Top = 198
      Width = 822
      Height = 277
      Anchors = [akLeft, akTop, akRight, akBottom]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      object cxGrid1DBTableView1: TcxGridDBTableView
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
        DataController.DataSource = dmMan.dtsManObjeto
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
        object cxGrid1DBTableView1Column2: TcxGridDBColumn
          DataBinding.FieldName = 'PLACA'
          Width = 86
        end
        object cxGrid1DBTableView1Column4: TcxGridDBColumn
          DataBinding.FieldName = 'CODCCUSTO'
          Width = 98
        end
        object cxGrid1DBTableView1Column5: TcxGridDBColumn
          DataBinding.FieldName = 'CODFILIAL'
          Width = 47
        end
        object cxGrid1DBTableView1Column1: TcxGridDBColumn
          DataBinding.FieldName = 'PREFIXO'
          Width = 107
        end
        object cxGrid1DBTableView1KMPRIMEIRO: TcxGridDBColumn
          DataBinding.FieldName = 'KMPRIMEIRO'
        end
        object cxGrid1DBTableView1KMSEGUNDO: TcxGridDBColumn
          DataBinding.FieldName = 'KMSEGUNDO'
        end
        object cxGrid1DBTableView1KMDIFERENCA: TcxGridDBColumn
          DataBinding.FieldName = 'KMDIFERENCA'
        end
        object cxGrid1DBTableView1Column3: TcxGridDBColumn
          DataBinding.FieldName = 'COEFICIENTE'
          Width = 65
        end
        object cxGrid1DBTableView1VALORCOEFICIENTE: TcxGridDBColumn
          DataBinding.FieldName = 'VALORCOEFICIENTE'
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
    object btnCalcular: TJvXPButton
      Left = 349
      Top = 168
      Width = 115
      Height = 24
      Hint = 'CRMi|Calcular'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'CALCULAR'
      TabOrder = 8
      AutoGray = False
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000B18F0BFC6105000006
        1E494441545847ED966B50D4E71587FD9EA1C3B433E94CA633E183D134B18895
        9868A751909BDC151421A2881221882C771008BBC86DB92DF73B2C7207A90B0A
        11026105821905DCB08249E4B22292544DB3B1B1B44E1B9FBEBBDD7632936ADA
        4ABFB43E33BFD99DDD79DFF33BE73DE7FDFFD73CE319FF53705BA912424823A4
        100A10B230FDFDDFE5C18D0AE9435D357F59ACE5DBA53A8389EF4A2F64302715
        DA615AB27A6807643B6E8C64B07049CED2955CBEB8AAE04B6D115F5F2F4518E3
        4FF355FCF9660DDFDEAAE3D192526D5AB63A7456049BF73746E887DAA219E98C
        E3A3AE938CF724F3719F94E9C1543E1D4E677E2C8BC5CB397C3E99AF17A656E7
        483E5DBA6321CDCC51E6257AEBEAB20FD2907F9896A2A39C293F86AAFA1D7A94
        61F4354A186C8D62F84C2C63AA04267A9325A6E54FC7C8158D342C32869FBFBA
        C1A8ADD62FE3616F49E4513B14C9DE14CB7CA848F7A346EE4F7D5E00CD854728
        92EDD74DDCB8F574D97FFEBBFB16AA9E3E8D578815559F6C437E710B81D9EBF1
        91BCC6AF1DAD8D6636FDD28A2D9BD6E1E9B09188405BD2A2DC91495CF9B1F973
        64E617724F7F5F535D77FADFAFC4F5D9851D19F21CFD5BD12F203BF353D2BB7E
        86FC8205B91FBC8462F4158A2F6F24B56703076516F8C75B63BF678BD1909DFD
        4E5C5D1DE9578F72E7EE3D9A5B3BA8AC511AA4306DFDC3B47674067C74F90AC9
        B2044253B7135BB199905233C22BCC88AAFE11F14A73929B7E82ACFD79D2542F
        90D5FB2239036B49EF59C7D15827BEFA6605CD949692F22AA16A4A2BAA29ABAC
        C1B4FD93A96B680A18191DA566E21E6963F751CD3EA465E82A9DE7DEA3A02191
        E08C3789AAB1E6A0C28C23456604979811566EC6F142335423F97CFDFB07749F
        7F0F45511905C56514969493AB28A2B8AC52670AF1784EA56706CC2FE8508ECD
        B336A59FB5A96A5E2F1CC7B9FE3306752B5C98FD06F5E2431ACF0DD037D84B5E
        7D0241E9DB8928B7E1EADC25BEF8ED1D2AABEBC811676F089A57504C9824025B
        BB9DF8F9FB4B4D61FE3995B5CA80F189093ADADB989B9D65667A9A868171DEED
        9A62F2E697C49D9D128686FE6128E8DC322513F799B9B1C0E0909A29ED3532E4
        B96466E709E5732A438E8FAF2F363B6DF0D8ED898F9FEFE36FC4CEEEDE80B9F9
        05AACA45C9F273999EBEC6FBFD7DD45455724DABE5426F2FA323C3E4755E24E4
        F418AF670DB0396B08EDD2573C7AF488AE733DC8D2B2484D978BC0D9C4C627E2
        E4E28CBD93035E7BBDF57E070E789A427D9F24695A40F7F91EB453531417E4D3
        DADC48496101B5D5554C8A8A549495D0D1D6CAF2F232EAA10FA8142647868779
        F0E00FACACAC502A1A2D599AC6BBB274525233083A16828D9D2DCE6E2EECF5D9
        A7F2F33F606E0AF57DE48A52ABDFA8BAC99567D0505F2736BEC8C71A0D1F8A26
        5C5CBC257ECF243B339DAB9313DCBD7B975A5191F7FBFB45E03F323B374F6171
        390949524E26CB884D48668FB7B728B92DEEBB3DF4A2E44F9EFD948C1C2B316E
        FA22451E75D5155CFA7094CE8E36E2A323B8343646E369A53153C3F7D6E626A3
        91F3DDDDC6D9BE7D7B99A4945344C72511139FC43B61121C9C1C8DDAEDB547BD
        DFCFF7C9376074A2CC5C515CA6E9529DC5D7DB83EB33D38C0EAB898938C145B5
        9A28C971126222696F6D26252981E6A60674BA9BDCBCB5C482F88C4F4C411215
        4744743C018141C6AC5DDC5CF1DAB7F7C99DFE774EC424A92462714B5B072D4D
        8DA2D9CA397AC88F6E95CA5881EC8C5318D04E69901C0FA6BEAE86994F3EC3D0
        A8D171891C0F8F12E3158DA79797F1BCDD3CDD35DEFBF65A99B6FF61DE3E11C3
        06CBADBCBC6E23B6B6BB8817E777B6EB3C6A43F6E1A14842C513AEB383D8C813
        C60ACCCE2DA0BD3663CC3A38349CC0A010EC1CEC71D8E56818B17F2DEBEF1212
        9920B17EC351F3DA3617B6FCCA553C50B6B37E9D25B6364E4633CDADEDA2EC8D
        249F8C1523799DCBE3934845871F793B947DBE078CB3EDECEAA213E7FD746F3B
        96BF78C34204176676690C460C86AC36BDC9FA972CB1B171A4A8B4920B034334
        B5B47328F098182D77E3ADE6E2EEAAD8E3EDF5F8F1FA4F309AD96C23B1DEFA37
        33DBB6BB702C3C86DAD3CDBC7530503499BBA1CBF56E1EEE8FBF54560B8319AF
        FD8725613149BAC3E2BC7DFC0EE99DDD5C95A2D95637EB67FC1FB266CD5F0116
        7B35FFFBFBDAEE0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCalcularClick
    end
    object btnImportar: TJvXPButton
      Left = 107
      Top = 168
      Width = 115
      Height = 24
      Hint = 'CRMi|Importar'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'IMPORTAR'
      TabOrder = 9
      AutoGray = False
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
      OnClick = btnImportarClick
    end
    object btnLimpar: TJvXPButton
      Left = 228
      Top = 168
      Width = 115
      Height = 24
      Hint = 'CRMi|Limpar'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'LIMPAR'
      TabOrder = 10
      AutoGray = False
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
      OnClick = btnLimparClick
    end
    object btnExportar: TJvXPButton
      Left = 470
      Top = 168
      Width = 115
      Height = 24
      Hint = 'CRMi|Exportar'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'EXPORTAR'
      TabOrder = 11
      AutoGray = False
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000016
        000000160806000000C4B46C3B0000000467414D410000B18F0BFC6105000004
        3749444154484BB5945D4C9B5518C7D1289D06628410114513E3858981610809
        84840BBC193A2E487409F746A2172623CCA8B8CC81A41A8D66317C2C0B6D8CDB
        BAE260D99AAE938642BFA0B494165A68FBF683D216086DB1B440B11FF4EF73DE
        CE106451E2C793FC72CEC99BF33BCF7BCE734EC1FF1982BABABAD327A1B1B1B1
        E4E19C13C5D38585856FE472391C1C1C80B57FC0C68C959515D86CB6B45028FC
        B6A9A9E9C4725E7C7090C5FE7E12997406994C06E9741AA9540AC964121CE782
        D56A452C164B0D0C0C089BDF6C7EE1E1DCBF0C5E9CCD66118F6F231A8D626B6B
        0B3B3B3BB4D03EDF52B6181B1B83DD6ECFCD1A8DB1EECFBBBFAEAFAF7F99E63E
        96573C3A7871269B41241AC1EAEA2A028100DF8F4422E0DC1C345A0D46474731
        3131018D469393C964B1AEAEAE1FAAAAAA4ED3FC27F39AE3C18BD3E914C29130
        82C100BFA74EA7133333D3989E9E86DBEDC6C6C606F6F6F6F83F08058339AD56
        BBDEDBDBFB4D6B6BEB6BE428CCAB8E062F667B195A0BC1E3F1C0E158C6D4D414
        542A152D14846F3504A3C506CEE7C792CB8359EAFB03C10CC771CB4343439DD5
        D5D56C5B1ECFEB0EE3141327120978BD5EFE90589672B91C2E970BDED520D486
        79589739387C01581C5E4CD258A935643D2BABBB168B65BCB3B3F32DF23C95D7
        1D868089B7633112E7B39D9C5441A95422120E436BB4C0BCC4810B45E0084561
        F56D426F5F81543195524CEA76D7D7D602FDFDFD9F90A72CAF3B0C5EBCB51525
        A903068301232323BC9CEDA76E6E0133760F8CEE0D28AC7E48A63988D58EDC67
        83B7F784FDA228FD695222910C92E725E24895F0E27078930ECC8185052B5F01
        AA091512F104947A23A46A2B441A17BEFF6509DF3D60D870BE7F74F7F2956B9B
        F1EDF86FD77FBA3E4C9E5788E3E2F5F5355849AA56AB2191DC84542A45301084
        5CA5C7A783A3B824D5A167CC88BE3B667C75D7848BD7EEEC4B65CA6D3A978DBE
        2FFB84E47974C6544294ED028C2623140F1410894430CF996177BA71E5C63D5C
        14CBF185640A976E4EA2E747FA3E369EB5DA1CA9F171E5627B7BFB7BE429258E
        8BFD7E3FE6E7CDD0E974FC45108BC53C8B8B8BB039DCB83B3183C19F15181A51
        40A131C1EEE020BB27435B5BDB427171F147E4799E382EF6F958A959F872630B
        B0AAB87A7588CFDC3063A08AF151954410DE0CC3E3F6E4489AA2CBB153595989
        9292120F793E208E3C50BC3848D77869C94EEF818D6FD9224C2E168B400F0F86
        8787F97DBF754B0211F53FBE70212C100866CBCBCB63353535282D2D65F2F3C4
        33BC958217BB9CCE5DCA34393767DA359BE792269331A5D7EB12F7EFCB833D3D
        972D1D1DEF1BCE9D7B77FAECD9B7F594A9A6A5E5CC08CDED26A4151515BFD6D6
        D6B2CCBD34FE902822F2626A5BFE053728F3ED8686061415150568FC2A512020
        9E609DBF0976307F86BD6CCF116788DB656565714A7291FAAF13BC98F14F8325
        C5AE7333D141BC43B00AF94F82C99F255E24E80F0A4EFD0E211813E872C5E36C
        0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExportarClick
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 723
    Top = 48
  end
end
