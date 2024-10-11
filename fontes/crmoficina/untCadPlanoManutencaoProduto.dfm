object frmCadPlanoManutencaoProduto: TfrmCadPlanoManutencaoProduto
  Left = 0
  Top = 0
  AutoSize = True
  BorderIcons = [biSystemMenu]
  Caption = 'Cadastro de Item de Plano de Manuten'#231#227'o'
  ClientHeight = 216
  ClientWidth = 540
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
  object pnlTrabalho: TPanel
    Left = 101
    Top = 0
    Width = 439
    Height = 216
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object Label6: TLabel
      Left = 14
      Top = 14
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object Label32: TLabel
      Left = 14
      Top = 62
      Width = 22
      Height = 13
      Caption = 'Item'
    end
    object Label1: TLabel
      Left = 14
      Top = 110
      Width = 39
      Height = 13
      Caption = 'Unidade'
    end
    object Label3: TLabel
      Left = 279
      Top = 110
      Width = 56
      Height = 13
      Caption = 'Quantidade'
    end
    object Label5: TLabel
      Left = 14
      Top = 158
      Width = 63
      Height = 13
      Caption = 'LocalEstoque'
    end
    object dbID: TDBEdit
      Left = 14
      Top = 28
      Width = 81
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'IDCRMPLANOMANUTENCAOPRODUTO'
      DataSource = dmPlanoManutencao.dtsPlanoProduto
      Enabled = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbedt_CODIGOPRD: TDBEdit
      Left = 14
      Top = 76
      Width = 78
      Height = 21
      Color = clInfoBk
      DataField = 'CODIGOPRD'
      DataSource = dmPlanoManutencao.dtsPlanoProduto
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
      Left = 95
      Top = 76
      Width = 325
      Height = 21
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmPlanoManutencao.dtsPlanoProduto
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
      Left = 14
      Top = 124
      Width = 78
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'CODUND'
      DataSource = dmPlanoManutencao.dtsPlanoProduto
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnExit = dbedt_codundExit
    end
    object dbedtcodund_descricao: TDBEdit
      Left = 95
      Top = 124
      Width = 178
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAOUND'
      DataSource = dmPlanoManutencao.dtsPlanoProduto
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnExit = dbedt_codundExit
    end
    object dbQtd: TDBEdit
      Left = 279
      Top = 124
      Width = 78
      Height = 21
      Color = clInfoBk
      DataField = 'QUANTIDADE'
      DataSource = dmPlanoManutencao.dtsPlanoProduto
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object dbedt_CODLOC: TDBEdit
      Left = 14
      Top = 172
      Width = 78
      Height = 21
      Color = clInfoBk
      DataField = 'CODLOC'
      DataSource = dmPlanoManutencao.dtsPlanoProduto
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnExit = dbedt_CODLOCExit
    end
    object dbedtLOCALESTOQUE_NOME: TDBEdit
      Left = 95
      Top = 172
      Width = 325
      Height = 21
      Color = clInfoBk
      DataField = 'NOMELOCALESTOQUE'
      DataSource = dmPlanoManutencao.dtsPlanoProduto
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      OnExit = dbedt_CODLOCExit
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 101
    Height = 216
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
end
