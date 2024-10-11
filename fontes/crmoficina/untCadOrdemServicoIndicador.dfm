object frmCadOrdemServicoIndicador: TfrmCadOrdemServicoIndicador
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Cadastro de Indicador de Ordem de Servi'#231'o'
  ClientHeight = 162
  ClientWidth = 525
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
  PixelsPerInch = 96
  TextHeight = 13
  object pnlTrabalho: TPanel
    Left = 101
    Top = 0
    Width = 424
    Height = 162
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object Label32: TLabel
      Left = 3
      Top = 17
      Width = 103
      Height = 13
      Caption = 'Plano de Manuten'#231#227'o'
    end
    object Label1: TLabel
      Left = 342
      Top = 17
      Width = 39
      Height = 13
      Caption = 'Unidade'
    end
    object Label3: TLabel
      Left = 230
      Top = 65
      Width = 103
      Height = 13
      Caption = 'Posi'#231#227'o de Toler'#226'ncia'
    end
    object Label5: TLabel
      Left = 3
      Top = 65
      Width = 64
      Height = 13
      Caption = 'Posi'#231#227'o Atual'
    end
    object Label2: TLabel
      Left = 116
      Top = 65
      Width = 66
      Height = 13
      Caption = 'Posi'#231#227'o Limite'
    end
    object dbedt_DESCRICAOPLANO: TDBEdit
      Left = 3
      Top = 31
      Width = 331
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'DESCRICAOPLANO'
      DataSource = dmOrdemServico.dtsOSIndicador
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbedt_CODUND: TDBEdit
      Left = 342
      Top = 31
      Width = 60
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'CODUND'
      DataSource = dmOrdemServico.dtsOSIndicador
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object dbedt_POSICAOLIMITE: TDBEdit
      Left = 116
      Top = 79
      Width = 104
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'POSICAOLIMITE'
      DataSource = dmOrdemServico.dtsOSIndicador
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object db_POSICAOTOLERANCIA: TDBEdit
      Left = 230
      Top = 79
      Width = 104
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'POSICAOTOLERANCIA'
      DataSource = dmOrdemServico.dtsOSIndicador
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object dbedt_POSICAOATUAL: TDBEdit
      Left = 3
      Top = 79
      Width = 104
      Height = 21
      Color = clInfoBk
      DataField = 'POSICAOATUAL'
      DataSource = dmOrdemServico.dtsOSIndicador
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 101
    Height = 162
    Align = alLeft
    BevelOuter = bvNone
    ParentBackground = False
    ParentColor = True
    TabOrder = 1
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
        653C000001E5494441545847ED97B16AC2501486AD742AA5F44007D128BAF802
        429EA1604B0A0E2E0E0E727110C4EECE42DB25756B873C428742974ED2B173E9
        13F42D0AA77FC3112EE6DE5EAF36B8387CE42439E7CFE74D08B1C0CC855DB2D3
        8BFFFEF0BD40660526934911940C1CAFFBAC60F648E60F5C332601C2301B98BA
        C296E731AB647E8EED9F121981F1784C800D5805D0ABC0B3D094FD65C61CFB56
        898CC0683422C006AC02E88DB5FE10B55A999F63DF289111180E8704D8805500
        BDB1D61FA25686F97B1CCB48640406830101366015406FACF587A89525A3B9FA
        1C6504FAFD3E01366015406FACF587A89525C32DD0EBF508B001AB007A63AD3F
        44AD2C196E816EB74B800D5805D07B09664280ADB264B8053A9D0E013630C3B1
        B335B9B664B805A22822C039E11668B7DB043827DC02AD568B000B2FEBBE7E6D
        7DC849B43CB740A3D120C0422A80FA0E3C7AF220B38996E716A8D7EB04584805
        503F81374F16329B68796E815AAD468085AD6F0172122DCF2D50AD5609B0900A
        A05E804F4F3E6436D1F236169822E4D6939B8D04822020C042BA02A84FC0A92F
        329B6879EE15A8542A04584805507F69C796E75CDB6F994DB4D98D05CE1172E5
        49F41F02EFB8E8C596BC7AAD40B95C26C039E1BE05B870119472E2D0F945B4ED
        BBDF777EFFD76CE72BF003237404768ADC14AC0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnConfirmarClick
    end
    object btnCancelar: TJvXPButton
      Left = 4
      Top = 53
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
        653C00000193494441545847EDD5B14B02511CC07103A1B9554F51A8A1A6C086
        C606697130B84108870B8E878320D216B4B4F537545B5B43A3635043104D41BC
        36FF015DACFDD757B8C6F3DDCF2748E2F0E159F7BBBBAF2FED7222925BA6A5DE
        7CFAC6D701FF6F07FAFD7E1E0738459C38633DC296F603ADDA81E4269655524C
        F8FD8526227340AFD7DBC304235CA28EFDC4216B847708CEB346640EE876BBD7
        18633BEDE21CCB6380E1C2033A9DCE236E5D1766E618824DD76CA6FF03711CDF
        C1E21BA3E4F5F4E734438E09BEF0899D592133FF0451148590C433EB83C22439
        EF8975232D626640BBDDBEC20B04F52C5BFA37C3BCC51837D89D2B607A52ABD5
        3210A80298B7F870453BBF0561181A085401CC5BF807349B4D03812A80790BFF
        8046A361205005306FE11F50ABD50C04AA00E62DFC03AAD5AA814015C0BC857F
        40A5523110A80298B7F00F2897CB06025500F316FE01A552C940A00A60DE6205
        0282203010A87680790BFF1D28168B06025500F316AB15F0C63B1A28FC2C6407
        0A85C2095EE774EFFD34745DC0F7B8F371EC7B03D7F9EB805F606AE282A44DC5
        1D0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelarClick
    end
  end
end
