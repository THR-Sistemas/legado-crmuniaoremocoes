object frmControlePneuKM: TfrmControlePneuKM
  Left = 0
  Top = 0
  Caption = 'Controle de Pneu'
  ClientHeight = 195
  ClientWidth = 580
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object pFundo: TPanel
    Left = 0
    Top = 0
    Width = 580
    Height = 133
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Align = alClient
    TabOrder = 0
    object pnlTopo: TPanel
      Left = 1
      Top = 1
      Width = 578
      Height = 131
      Align = alClient
      TabOrder = 0
      object Label2: TLabel
        Left = 16
        Top = 23
        Width = 261
        Height = 18
        Caption = 'Informe o hor'#237'metro atual do objeto ...:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 16
        Top = 78
        Width = 202
        Height = 18
        Caption = #218'ltimo hor'#237'metro do Objeto ...:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblHorimetro: TLabel
        Left = 244
        Top = 73
        Width = 13
        Height = 24
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -20
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object edtHorimetroAtual: TDBEdit
        Left = 299
        Top = 21
        Width = 121
        Height = 25
        DataField = 'KM'
        DataSource = dtsDados
        TabOrder = 0
      end
      object dtDataProcesso: TJvDBDateTimePicker
        Left = 427
        Top = 21
        Width = 134
        Height = 25
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Date = 0.462887060188222700
        Time = 0.462887060188222700
        TabOrder = 1
        DropDownDate = 42593.000000000000000000
        NullText = ' '
        DataField = 'DATA'
        DataSource = dtsDados
      end
    end
  end
  object pMenu: TPanel
    Left = 0
    Top = 133
    Width = 580
    Height = 62
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Align = alBottom
    TabOrder = 1
    object btnCancelar: TJvXPButton
      Left = 194
      Top = 8
      Width = 122
      Height = 40
      Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      CustomHint = dmPrincipal.BalloonHint1
      Caption = '  Cancelar '
      TabOrder = 0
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
    object btnConfirmar: TJvXPButton
      Left = 324
      Top = 8
      Width = 123
      Height = 40
      Hint = 'CRMi|Confirmar Opera'#231#227'o|0'
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Confirmar'
      TabOrder = 1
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
    object btnZerarHorimetro: TJvXPButton
      Left = 17
      Top = 8
      Width = 152
      Height = 40
      Hint = 'CRMi|Zerar Horimetro|0'
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Zerar Hor'#237'metro'
      TabOrder = 2
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
        0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C0000028B49444154384F95935F48537114C77F0A23A32448834A92496924
        ADC28AB2E59F4DBD2562924110544FD18B600F82E0432F093DCD8704037DD087
        40F2217A110CB38D8D99909252F9EF3AB7E9969BA638B62B736BEEDB39774B36
        EDA5872FF7DEDF399FEF3DE7FC7E3FF1E279DB5E49A40ED218299014BFF31AC7
        D2F2533FB42453CFEB4EDFA8CD12F32E2F613B1C56C5EFBCD6D3D5E9E39C646E
        9A012FBCB1594694482482783088B0C582B5A626AC363763CB6AC54E28048E71
        0EE726995D031307E2D12894DE5E784B4BE1D6EBE12C2F87A3B2120B4623E4EA
        6A6CF4F7837392265C896A207169ECAEF4F5C143A0ABAC0C8E8A0AC849705E92
        305F5B0BB9AE0E1B036FD54ABA13ED486CD0C1FDC5A9442F812E021D06430A78
        1B727D1D1C8DF558BCDF00E783BBD8D952D49930CB06633CA430F5E926D05155
        0599C0397A4E5F2DC1F48522FC28C8C14C512EE6CEE562E1462114BB591D2CB3
        6C10E049AFB6B4C059530399C0A9BC3C4C6469307958E07BAEC0CC498139AD80
        7C9A7446C0F3D0A0EE0EB3BB06FED656CCEA7498D068309E29307988E06302B3
        F9020B8502CEF302AE4B19709764C2FFD49866A0B6101C1AC28410F842FA9A45
        700EC1A7041C6705DC047AAE1FC4CF8A1CAC188F236C1B4C6BA163D46A8EC536
        37314E30FF7D2A5B60FA44A25CD7C50C78F5D9F0DFD2E257830EEBF72E23AE04
        61B7997787287577BD52B771A5BD9D5A10F8763451FA62B1C0F2B503F04BF904
        5E41E0B184C8E0C0BE6D6499ACE661251ED986EF65BB3AB8F902EA5B27E0BD79
        046BF5C5083CAA4274E83D10FB0DABE563DA4162A947D9FA69583DCAB1C02642
        1FDEC1F7C480F5677710F93C8238ED3DC76C0978DF51FE6B62E276EC3413EFD2
        DECB648E25CBFEE7654AD57F5CE736F107953D738139EB6F8F0000000049454E
        44AE426082}
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnZerarHorimetroClick
    end
  end
  object cdsDados: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 392
    Top = 48
    object cdsDadosKM: TFloatField
      FieldName = 'KM'
    end
    object cdsDadosDATA: TDateTimeField
      FieldName = 'DATA'
    end
  end
  object dtsDados: TDataSource
    DataSet = cdsDados
    Left = 312
    Top = 56
  end
end
