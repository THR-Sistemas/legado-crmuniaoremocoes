inherited frmPesquisaObjeto: TfrmPesquisaObjeto
  Caption = 'Pesquisa de Objetos'
  ClientHeight = 389
  ClientWidth = 540
  FormStyle = fsNormal
  KeyPreview = True
  Visible = False
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  ExplicitWidth = 546
  ExplicitHeight = 418
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 370
    Width = 540
    ExplicitTop = 370
    ExplicitWidth = 540
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 540
    Height = 49
    Align = alTop
    TabOrder = 0
    TabStop = True
    object edtPesquisa: TEdit
      Left = 153
      Top = 15
      Width = 258
      Height = 21
      TabOrder = 1
      OnKeyDown = edtPesquisaKeyDown
    end
    object btnPesquisar: TJvXPButton
      Left = 417
      Top = 12
      Width = 93
      Height = 29
      Hint = 'CRMi|Pesquisar|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Pesquisar'
      TabOrder = 2
      TabStop = False
      Cancel = True
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C00000217494441545847C5D6BF6B535118C6F162DA1250C1D5FC2271D321
        4B26712822A89021606A839021D420412221AEFE0715C182B8172DBA39B4AE82
        546856F7B83908762945AF60F4F57BE5064EEE7D721B6A7B1D3E84FB9CE79CF3
        1212923933FBAF649824192649864992619C7EBF3F8F736AED286418C68597B0
        8E2146307CC30E1EE2ACDA370B198EF57ABD453CC30816E30B6EA9330E23435F
        B7DB4DE33D6C46BFD15367C591A1AFD3E96CC01C07788C155CC63DBC81DBF985
        9BEABC6964D86EB797608E014A53BACBD80F7ABE4F58545D4586AD56EB2D2CB0
        87F3AA37C6FAAAD3F7DD513D2512349BCD33F8010B3C0877147ABBCE9ED7AAA3
        448246A3518639CAE18E426FCDD9F35175944850AFD7AFC21CE97047A177D7D9
        F35975944850ABD5CA30C74CEF00BD3567CF4075944850AD564FC3830566FA0C
        D0DB75F6BC501D4586954A651B16D843ECB780F555A7EFABA99E22C352A9B404
        730C70614AF736F6839E6F8853AAABC8D0572C1637608E033CC10AAEE03EB6E0
        767CDF715D9DA9C8D0572814D278073B020F37D4B961321CCBE7F30B788A9FB0
        185FB18C574EE6E1D0216418C64117B18E2146185FB0833EFEFE1FE0751EE121
        627F9C64182797CBA530F50F48B0BE090B78983A840CFF55369B4D611316F020
        878804C7850BFD215E06038C87B816EE4D3C1C372E0C0FF121DC99783809994C
        2685E7F0F028BC3EF17092B87C41E5912069324C920C9324C3E4D8DC1F43DB91
        13CFE0915B0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPesquisarClick
    end
    object cbCampos: TcxComboBox
      Left = 8
      Top = 15
      Properties.ReadOnly = False
      TabOrder = 0
      Width = 139
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 335
    Width = 540
    Height = 35
    Align = alBottom
    TabOrder = 2
    object Label1: TLabel
      Left = 8
      Top = 10
      Width = 90
      Height = 13
      Caption = 'A% - Inicia com'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 110
      Top = 10
      Width = 106
      Height = 13
      Caption = '%A - Termina com'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 228
      Top = 10
      Width = 89
      Height = 13
      Caption = '%A% - Cont'#233'm'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object JvXPButton2: TJvXPButton
      Left = 450
      Top = 3
      Width = 83
      Height = 30
      Hint = 'CRMi|Cancelar|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Cancelar'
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
      OnClick = JvXPButton2Click
    end
    object btok: TJvXPButton
      Left = 363
      Top = 3
      Width = 83
      Height = 30
      Hint = 'CRMi|OK|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'OK'
      TabOrder = 0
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
      OnClick = btokClick
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 49
    Width = 540
    Height = 286
    Align = alClient
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnDblClick = cxGrid1DBTableView1DblClick
      OnKeyDown = cxGrid1DBTableView1KeyDown
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = dmObjeto.dtsPesquisaObjeto
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.DataRowSizing = True
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      object cxGrid1DBTableView1AIDCRMOBJETO: TcxGridDBColumn
        DataBinding.FieldName = 'A.IDCRMOBJETO'
        Width = 77
      end
      object cxGrid1DBTableView1ADESCRICAO: TcxGridDBColumn
        DataBinding.FieldName = 'A.DESCRICAO'
        Width = 289
      end
      object cxGrid1DBTableView1ANUMEROFROTA: TcxGridDBColumn
        DataBinding.FieldName = 'A.NUMEROFROTA'
      end
      object cxGrid1DBTableView1AIDCRMTIPOOBJETO: TcxGridDBColumn
        DataBinding.FieldName = 'A.IDCRMTIPOOBJETO'
        Width = 81
      end
      object cxGrid1DBTableView1BDESCRICAO: TcxGridDBColumn
        DataBinding.FieldName = 'B.DESCRICAO'
        Width = 191
      end
      object cxGrid1DBTableView1AIDCRMMODELOOBJETO: TcxGridDBColumn
        DataBinding.FieldName = 'A.IDCRMMODELOOBJETO'
        Width = 84
      end
      object cxGrid1DBTableView1CDESCRICAO: TcxGridDBColumn
        DataBinding.FieldName = 'C.DESCRICAO'
        Width = 198
      end
      object cxGrid1DBTableView1ACODFAB: TcxGridDBColumn
        DataBinding.FieldName = 'A.CODFAB'
      end
      object cxGrid1DBTableView1DNOME: TcxGridDBColumn
        DataBinding.FieldName = 'D.NOME'
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
end
