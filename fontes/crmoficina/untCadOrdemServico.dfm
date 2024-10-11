inherited frmCadOrdemServico: TfrmCadOrdemServico
  BorderIcons = [biSystemMenu, biMinimize, biMaximize]
  Caption = 'CRMi - Cadastro de Ordem de Servi'#231'o'
  ClientHeight = 388
  ClientWidth = 877
  ExplicitWidth = 883
  ExplicitHeight = 417
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 369
    Width = 877
    ExplicitTop = 369
    ExplicitWidth = 877
  end
  inherited pnlBotoes: TPanel
    Height = 369
    ExplicitHeight = 369
    inherited PageControl1: TPageControl
      Height = 340
      ActivePage = tbs1
      ExplicitHeight = 340
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 312
        inherited Panel1: TPanel
          Height = 312
          ExplicitHeight = 312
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
        ExplicitHeight = 312
        inherited Panel2: TPanel
          Height = 312
          ExplicitHeight = 312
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
      Top = 340
      ExplicitTop = 340
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 761
    Height = 369
    ExplicitWidth = 761
    ExplicitHeight = 369
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 761
      Height = 369
      ActivePage = TabSheet1
      Align = alClient
      TabOrder = 0
      OnChange = PageControl2Change
      object TabSheet1: TTabSheet
        Caption = 'Identifica'#231#227'o [F4]'
        object Label6: TLabel
          Left = 14
          Top = 19
          Width = 33
          Height = 13
          Caption = 'C'#243'digo'
        end
        object Label4: TLabel
          Left = 209
          Top = 19
          Width = 47
          Height = 13
          Caption = 'N'#186' Ordem'
        end
        object Label17: TLabel
          Left = 636
          Top = 19
          Width = 69
          Height = 13
          Caption = 'Data Abertura'
        end
        object Label3: TLabel
          Left = 14
          Top = 67
          Width = 89
          Height = 13
          Caption = 'Data Programa'#231#227'o'
        end
        object Label5: TLabel
          Left = 122
          Top = 67
          Width = 93
          Height = 13
          Caption = 'Data Encerramento'
        end
        object Label32: TLabel
          Left = 327
          Top = 67
          Width = 55
          Height = 13
          Caption = 'Fornecedor'
        end
        object Label7: TLabel
          Left = 14
          Top = 115
          Width = 61
          Height = 13
          Caption = 'Respons'#225'vel'
        end
        object Label8: TLabel
          Left = 383
          Top = 115
          Width = 33
          Height = 13
          Caption = 'Objeto'
        end
        object Label10: TLabel
          Left = 331
          Top = 163
          Width = 79
          Height = 13
          Caption = 'Centro de Custo'
        end
        object Label12: TLabel
          Left = 14
          Top = 163
          Width = 20
          Height = 13
          Caption = 'Filial'
        end
        object Label15: TLabel
          Left = 101
          Top = 19
          Width = 31
          Height = 13
          Caption = 'Status'
        end
        object Label16: TLabel
          Left = 14
          Top = 253
          Width = 39
          Height = 13
          Caption = 'Assunto'
        end
        object Label9: TLabel
          Left = 462
          Top = 20
          Width = 31
          Height = 13
          Caption = 'Classe'
        end
        object Label14: TLabel
          Left = 14
          Top = 204
          Width = 25
          Height = 13
          Caption = 'Placa'
        end
        object Label13: TLabel
          Left = 225
          Top = 67
          Width = 64
          Height = 13
          Caption = 'Data Entrega'
        end
        object Label19: TLabel
          Left = 109
          Top = 207
          Width = 78
          Height = 13
          Caption = 'Plano Financeiro'
        end
        object dbID: TDBEdit
          Left = 14
          Top = 33
          Width = 81
          Height = 21
          TabStop = False
          Color = clSilver
          DataField = 'IDCRMORDEMSERVICO'
          DataSource = dmOrdemServico.dtsOrdemServico
          Enabled = False
          ReadOnly = True
          TabOrder = 0
        end
        object dbNumeroOS: TDBEdit
          Left = 209
          Top = 33
          Width = 92
          Height = 21
          CharCase = ecUpperCase
          Color = clBtnFace
          DataField = 'NUMEROS'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 2
        end
        object dbrTipo: TDBRadioGroup
          Left = 307
          Top = 18
          Width = 149
          Height = 36
          Caption = 'Tipo'
          Columns = 2
          DataField = 'TIPO'
          DataSource = dmOrdemServico.dtsOrdemServico
          Items.Strings = (
            'Interno'
            'Externo')
          TabOrder = 3
          Values.Strings = (
            'I'
            'E')
          OnChange = dbrTipoChange
        end
        object dtDataAbertura: TJvDBDateTimePicker
          Left = 636
          Top = 33
          Width = 102
          Height = 21
          Date = 41666.462887060190000000
          Time = 41666.462887060190000000
          TabOrder = 5
          DropDownDate = 41666.000000000000000000
          NullText = ' '
          DataField = 'DATAABERTURA'
          DataSource = dmOrdemServico.dtsOrdemServico
        end
        object dtDataProgramacao: TJvDBDateTimePicker
          Left = 14
          Top = 81
          Width = 102
          Height = 21
          Date = 41666.462887060190000000
          Time = 41666.462887060190000000
          TabOrder = 6
          DropDownDate = 41666.000000000000000000
          NullText = ' '
          DataField = 'DATAPROGRAMACAO'
          DataSource = dmOrdemServico.dtsOrdemServico
        end
        object dbedt_CODCFO: TDBEdit
          Left = 327
          Top = 81
          Width = 77
          Height = 21
          DataField = 'CODCFO'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 9
          OnExit = dbedt_CODCFOExit
        end
        object dbedt_NOME: TDBEdit
          Left = 407
          Top = 81
          Width = 331
          Height = 21
          DataField = 'NOMECLIENTE'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 10
          OnExit = dbedt_CODCFOExit
        end
        object dbedt_IDCRMMAODEOBRA: TDBEdit
          Left = 14
          Top = 129
          Width = 79
          Height = 21
          DataField = 'IDCRMMAODEOBRA'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 11
          OnExit = dbedt_IDCRMMAODEOBRAExit
        end
        object dbedtMAODEOBRA_NOME: TDBEdit
          Left = 95
          Top = 129
          Width = 282
          Height = 21
          DataField = 'NOMEMAODEOBRA'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 12
          OnExit = dbedt_IDCRMMAODEOBRAExit
        end
        object dbedt_IDCRMOBJETO: TDBEdit
          Left = 383
          Top = 129
          Width = 79
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'IDCRMOBJETO'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 13
          OnExit = dbedt_IDCRMOBJETOExit
        end
        object dbedtObjetoOBJETO_DESCRICAO: TDBEdit
          Left = 464
          Top = 129
          Width = 248
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAOOBJETO'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 14
          OnExit = dbedt_IDCRMOBJETOExit
        end
        object dbedt_CODCCUSTO: TDBEdit
          Left = 331
          Top = 177
          Width = 101
          Height = 21
          Color = clInfoBk
          DataField = 'CODCCUSTO'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 17
          OnExit = dbedt_CODCCUSTOExit
        end
        object dbedtCENTRO_NOME: TDBEdit
          Left = 434
          Top = 177
          Width = 304
          Height = 21
          Color = clInfoBk
          DataField = 'NOMECENTROCUSTO'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 18
          OnExit = dbedt_CODCCUSTOExit
        end
        object lcbFilial: TDBLookupComboBox
          Left = 14
          Top = 177
          Width = 311
          Height = 21
          Color = clInfoBk
          DataField = 'CODFILIAL'
          DataSource = dmOrdemServico.dtsOrdemServico
          KeyField = 'CODFILIAL'
          ListField = 'NOMEFANTASIA'
          ListSource = dmOrdemServico.dtsFilial
          TabOrder = 16
        end
        object dbStatus: TDBEdit
          Left = 101
          Top = 33
          Width = 102
          Height = 21
          TabStop = False
          Color = clSilver
          DataField = 'DESCRICAOSTATUS'
          DataSource = dmOrdemServico.dtsOrdemServico
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 1
        end
        object DBMemoAssunto: TDBMemo
          Left = 14
          Top = 270
          Width = 724
          Height = 70
          DataField = 'ASSUNTO'
          DataSource = dmOrdemServico.dtsOrdemServico
          TabOrder = 19
        end
        object dtDataEncerramento: TJvDBDateTimePicker
          Left = 122
          Top = 81
          Width = 96
          Height = 21
          Date = 41666.462887060190000000
          Time = 41666.462887060190000000
          ParentShowHint = False
          ShowHint = False
          TabOrder = 7
          DropDownDate = 41666.000000000000000000
          NullText = ' '
          ShowToday = False
          ShowTodayCircle = False
          DataField = 'DATAENCERRAMENTO'
          DataSource = dmOrdemServico.dtsOrdemServico
          ReadOnly = True
        end
        object btn_IDCRMOBJETO: TJvXPButton
          Left = 714
          Top = 128
          Width = 24
          Height = 22
          Hint = 'CRMi|Pesquisa de Objetos'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 15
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
          Visible = False
          OnClick = btn_IDCRMOBJETOClick
        end
        object dbedt_NUMEROFROTA: TDBEdit
          Left = 633
          Top = 129
          Width = 79
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NUMEROFROTA'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 20
          Visible = False
          OnExit = dbedt_IDCRMOBJETOExit
        end
        object lcbClasse: TDBLookupComboBox
          Left = 462
          Top = 34
          Width = 168
          Height = 21
          Color = clInfoBk
          DataField = 'IDCRMCLASSEOS'
          DataSource = dmOrdemServico.dtsOrdemServico
          KeyField = 'IDCRMCLASSEOS'
          ListField = 'DESCRICAO'
          ListSource = dmOrdemServico.dtsClasseOS
          TabOrder = 4
        end
        object dbedt_PLACA: TDBEdit
          Left = 14
          Top = 221
          Width = 89
          Height = 21
          DataField = 'PLACA'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 21
        end
        object JvDBDateTimePicker1: TJvDBDateTimePicker
          Left = 225
          Top = 81
          Width = 96
          Height = 21
          Date = 41666.462887060190000000
          Time = 41666.462887060190000000
          ParentShowHint = False
          ShowHint = False
          TabOrder = 8
          DropDownDate = 42103.000000000000000000
          NullText = ' '
          ShowToday = False
          ShowTodayCircle = False
          DataField = 'DATAENTREGA'
          DataSource = dmOrdemServico.dtsOrdemServico
        end
        object dbedt_CODTB1FLX: TDBEdit
          Left = 109
          Top = 221
          Width = 79
          Height = 21
          DataField = 'CODTB1FLX'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 22
          OnExit = dbedt_CODTB1FLXExit
        end
        object dbedtCODTB1FLX_DESCRICAO: TDBEdit
          Left = 190
          Top = 221
          Width = 282
          Height = 21
          DataField = 'PLANOFINANCEIRO'
          DataSource = dmOrdemServico.dtsOrdemServico
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 23
          OnExit = dbedt_CODTB1FLXExit
        end
      end
      object TabSheet5: TTabSheet
        Caption = 'Indicadores [F5]'
        ImageIndex = 4
        DesignSize = (
          753
          341)
        object cxGrid4: TcxGrid
          Left = 7
          Top = 33
          Width = 738
          Height = 302
          Anchors = [akLeft, akTop, akRight, akBottom]
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxGridDBTableView3: TcxGridDBTableView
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
            OnCellDblClick = cxGridDBTableView3CellDblClick
            DataController.DataSource = dmOrdemServico.dtsOSIndicador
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
            OptionsData.Inserting = False
            OptionsSelection.InvertSelect = False
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.Indicator = True
            object cxGridDBTableView3IDCRMPLANOMANUTENCAO: TcxGridDBColumn
              Caption = 'C'#243'digo'
              DataBinding.FieldName = 'IDCRMPLANOMANUTENCAO'
              Width = 44
            end
            object cxGridDBTableView3DESCRICAOPLANO: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAOPLANO'
              Options.Editing = False
            end
            object cxGridDBTableView3CODUND: TcxGridDBColumn
              DataBinding.FieldName = 'CODUND'
              Options.Editing = False
              Width = 47
            end
            object cxGridDBTableView3POSICAOATUAL: TcxGridDBColumn
              DataBinding.FieldName = 'POSICAOATUAL'
              Options.Editing = False
            end
            object cxGridDBTableView3POSICAOLIMITE: TcxGridDBColumn
              DataBinding.FieldName = 'POSICAOLIMITE'
              Options.Editing = False
            end
            object cxGridDBTableView3POSICAOTOLERANCIA: TcxGridDBColumn
              DataBinding.FieldName = 'POSICAOTOLERANCIA'
              Options.Editing = False
              Width = 121
            end
          end
          object cxGridLevel3: TcxGridLevel
            GridView = cxGridDBTableView3
          end
        end
        object btEditarIndicador: TJvXPButton
          Left = 7
          Top = 5
          Width = 22
          Height = 22
          Hint = 'CRMi|Editar Indicador'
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
          OnClick = btEditarIndicadorClick
        end
      end
      object TabSheet3: TTabSheet
        Caption = 'Problemas [F6]'
        ImageIndex = 2
        DesignSize = (
          753
          341)
        object btInserir: TJvXPButton
          Left = 7
          Top = 5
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
          Top = 5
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
          Top = 5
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
        object cxGrid1: TcxGrid
          Left = 7
          Top = 33
          Width = 738
          Height = 302
          Anchors = [akLeft, akTop, akRight, akBottom]
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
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
            OnCellDblClick = cxGrid1DBTableView1CellDblClick
            DataController.DataSource = dmOrdemServico.dtsOSProblema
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
            object cxGrid1DBTableView1Column1: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAO'
              Width = 674
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
      end
      object TabSheet4: TTabSheet
        Caption = 'Itens [F7]'
        ImageIndex = 3
        object Splitter1: TSplitter
          Left = 0
          Top = 182
          Width = 753
          Height = 3
          Cursor = crVSplit
          Align = alBottom
          ExplicitTop = 0
          ExplicitWidth = 246
        end
        object Panel3: TPanel
          Left = 0
          Top = 185
          Width = 753
          Height = 156
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 0
          DesignSize = (
            753
            156)
          object Label18: TLabel
            Left = 91
            Top = 10
            Width = 133
            Height = 13
            Caption = 'Apontamentos dos Servi'#231'os'
          end
          object btInserirApontamento1: TJvXPButton
            Left = 7
            Top = 6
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
            OnClick = btInserirApontamento1Click
          end
          object btEditarApontamento: TJvXPButton
            Left = 35
            Top = 6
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
            OnClick = btEditarApontamentoClick
          end
          object btExcluirApontamento: TJvXPButton
            Left = 63
            Top = 6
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
            OnClick = btExcluirApontamentoClick
          end
          object cxGrid3: TcxGrid
            Left = 7
            Top = 34
            Width = 738
            Height = 116
            Anchors = [akLeft, akTop, akRight, akBottom]
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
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
              OnCellDblClick = cxGridDBTableView2CellDblClick
              DataController.DataSource = dmOrdemServico.dsApontamento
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
              object cxGridDBTableView2NOMEMAODEOBRA: TcxGridDBColumn
                DataBinding.FieldName = 'NOMEMAODEOBRA'
                Width = 273
              end
              object cxGridDBTableView2QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'QUANTIDADE'
                Width = 73
              end
              object cxGridDBTableView2DATA: TcxGridDBColumn
                DataBinding.FieldName = 'DATA'
                Width = 80
              end
              object cxGridDBTableView2Column1: TcxGridDBColumn
                DataBinding.FieldName = 'HORA'
                Width = 80
              end
              object cxGridDBTableView2Column2: TcxGridDBColumn
                DataBinding.FieldName = 'DATAFIM'
                Width = 80
              end
              object cxGridDBTableView2Column3: TcxGridDBColumn
                DataBinding.FieldName = 'HORAFIM'
                Width = 80
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxGridDBTableView2
            end
          end
        end
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 753
          Height = 182
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 1
          DesignSize = (
            753
            182)
          object Bevel1: TBevel
            Left = 259
            Top = 16
            Width = 16
            Height = 22
            Shape = bsLeftLine
          end
          object Bevel3: TBevel
            Left = 379
            Top = 16
            Width = 16
            Height = 22
            Shape = bsLeftLine
          end
          object btInserirProduto: TJvXPButton
            Left = 7
            Top = 16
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
            OnClick = btInserirProdutoClick
          end
          object btEditarProduto: TJvXPButton
            Left = 35
            Top = 16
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
            OnClick = btEditarProdutoClick
          end
          object btExcluirProduto: TJvXPButton
            Left = 63
            Top = 16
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
            OnClick = btExcluirProdutoClick
          end
          object cxGrid2: TcxGrid
            Left = 2
            Top = 44
            Width = 738
            Height = 132
            Anchors = [akLeft, akTop, akRight, akBottom]
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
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
              OnCanSelectRecord = cxGridDBTableView1CanSelectRecord
              OnCellDblClick = cxGridDBTableView1CellDblClick
              DataController.DataSource = dmOrdemServico.dtsOSProduto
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
              object cxGridDBTableView1Column6: TcxGridDBColumn
                DataBinding.FieldName = 'DESCRICAOSTATUS'
                Width = 77
              end
              object cxGridDBTableView1Column8: TcxGridDBColumn
                DataBinding.FieldName = 'STATUSFINANCEIRO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'LAN'#199'ADO'
                    Value = 'S'
                  end
                  item
                    Description = 'N'#195'O LAN'#199'ADO'
                    Value = 'F'
                  end>
                Width = 123
              end
              object cxGridDBTableView1Column5: TcxGridDBColumn
                DataBinding.FieldName = 'TIPOPRD'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = ImageList1
                Properties.Items = <
                  item
                    Description = 'Servi'#231'o'
                    ImageIndex = 1
                    Value = 'S'
                  end
                  item
                    Description = 'Produto'
                    ImageIndex = 0
                    Value = 'P'
                  end>
                Properties.ShowDescriptions = False
                Width = 68
              end
              object cxGridDBTableView1Column1: TcxGridDBColumn
                DataBinding.FieldName = 'CODIGOPRD'
                Width = 117
              end
              object cxGridDBTableView1Column4: TcxGridDBColumn
                DataBinding.FieldName = 'DESCRICAOPRODUTO'
                Width = 416
              end
              object cxGridDBTableView1Column2: TcxGridDBColumn
                DataBinding.FieldName = 'DESCRICAOUNIDADE'
                Width = 84
              end
              object cxGridDBTableView1Column3: TcxGridDBColumn
                DataBinding.FieldName = 'QUANTIDADE'
                Width = 78
              end
              object cxGridDBTableView1Column7: TcxGridDBColumn
                DataBinding.FieldName = 'DESCRICAOPLANOMANUTENCAO'
                Width = 265
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
          object btProcessar: TJvXPButton
            Left = 91
            Top = 16
            Width = 72
            Height = 22
            Hint = 'Processar Ordem de Servi'#231'o'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Processar'
            TabOrder = 4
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
            OnClick = btProcessarClick
          end
          object btCancelar: TJvXPButton
            Left = 169
            Top = 16
            Width = 72
            Height = 22
            Hint = 'Cancelar Ordem de Servi'#231'o'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Cancelar'
            TabOrder = 5
            Glyph.Data = {
              07544269746D617036030000424D360300000000000036000000280000001000
              000010000000010018000000000000030000C40E0000C40E0000000000000000
              0000FFFFFFFFFFFF121212020202020202020202020202020202020202020202
              020202020202020202121212FFFFFFFFFFFFFFFFFFFFFFFF0505050505050505
              05050505050505050505050505050505050505050505050505050505FFFFFFFF
              FFFFFFFFFFFFFFFF080808080808080808838383171717080808080808171717
              838383080808080808080808FFFFFFFFFFFFFFFFFFFFFFFF0B0B0B0B0B0B8585
              85FFFFFFD2D2D21A1A1A1A1A1AD2D2D2FFFFFF8585850B0B0B0B0B0BFFFFFFFF
              FFFFFFFFFFFFFFFF0E0E0E0E0E0E1D1D1DD3D3D3FFFFFFD3D3D3D3D3D3FFFFFF
              D3D3D31D1D1D0E0E0E0E0E0EFFFFFFFFFFFFFFFFFFFFFFFF1212121212121212
              12212121D3D3D3FFFFFFFFFFFFD3D3D3212121121212121212121212FFFFFFFF
              FFFFFFFFFFFFFFFF151515151515151515242424D4D4D4FFFFFFFFFFFFD4D4D4
              242424151515151515151515FFFFFFFFFFFFFFFFFFFFFFFF1818181818182626
              26D4D4D4FFFFFFD5D5D5D5D5D5FFFFFFD4D4D4262626181818181818FFFFFFFF
              FFFFFFFFFFFFFFFF1B1B1B1B1B1B8D8D8DFFFFFFD5D5D5292929292929D5D5D5
              FFFFFF8D8D8D1B1B1B1B1B1BFFFFFFFFFFFFFFFFFFFFFFFF1E1E1E1E1E1E1E1E
              1E8F8F8F2C2C2C1E1E1E1E1E1E2C2C2C8F8F8F1E1E1E1E1E1E1E1E1EFFFFFFFF
              FFFFFFFFFFFFFFFF212121212121212121212121212121212121212121212121
              212121212121212121212121FFFFFFFFFFFFFFFFFFFFFFFF2525252525252525
              25252525252525252525252525252525252525252525252525252525FFFFFFFF
              FFFFFFFFFFFFFFFF282828282828282828282828282828282828282828282828
              282828282828282828787878FFFFFFFFFFFFFFFFFFFFFFFF2B2B2B2B2B2B2B2B
              2B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2B7B7B7BFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFF2E2E2E2E2E2E2E2E2E2E2E2E2E2E2E2E2E2E2E2E2E2E2E2E
              2E2E2E7D7D7DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3E3E3E3131313131
              313131313131313131313131313131317F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF}
            ParentShowHint = False
            ShowHint = True
            OnClick = btCancelarClick
          end
          object pFinanceiro: TPanel
            Left = 268
            Top = 4
            Width = 105
            Height = 40
            BevelOuter = bvNone
            TabOrder = 6
            object Label11: TLabel
              Left = 28
              Top = -3
              Width = 49
              Height = 13
              Caption = 'Financeiro'
            end
            object btGerarFinanceiro: TJvXPButton
              Left = 9
              Top = 12
              Width = 40
              Height = 22
              Hint = 'CRMi|Gerar Financeiro'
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
              OnClick = btGerarFinanceiroClick
            end
            object btEstornarPagamentos: TJvXPButton
              Left = 55
              Top = 12
              Width = 40
              Height = 22
              Hint = 'CRMi|Estornar Financeiro'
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
              OnClick = btEstornarPagamentosClick
            end
          end
          object btVisualizarFinanceiro: TJvXPButton
            Left = 390
            Top = 16
            Width = 40
            Height = 22
            Hint = 'CRMi|Visualizar Pagamentos'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 7
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              3949444154384F630082FD40FC1F8AF78204A0806871180786618068710C0128
              205AFC3012E72048000A48151F40301A0B83018CEC58603808008C2E86956B8E
              4E390000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btVisualizarFinanceiroClick
          end
        end
      end
      object TabSheet2: TTabSheet
        Caption = 'Dados Complementares [F8]'
        ImageIndex = 1
        DesignSize = (
          753
          341)
        object Label33: TLabel
          Left = 17
          Top = 19
          Width = 83
          Height = 13
          Caption = 'Usu'#225'rio Cadastro'
        end
        object Label34: TLabel
          Left = 215
          Top = 19
          Width = 70
          Height = 13
          Caption = 'Data Cadastro'
        end
        object Label35: TLabel
          Left = 381
          Top = 19
          Width = 85
          Height = 13
          Caption = 'Usu'#225'rio Altera'#231#227'o'
        end
        object Label36: TLabel
          Left = 579
          Top = 19
          Width = 72
          Height = 13
          Caption = 'Data Altera'#231#227'o'
        end
        object Label38: TLabel
          Left = 17
          Top = 67
          Width = 58
          Height = 13
          Caption = 'Observa'#231#227'o'
        end
        object DBEdit21: TDBEdit
          Left = 17
          Top = 33
          Width = 192
          Height = 21
          CharCase = ecUpperCase
          Color = clBtnFace
          DataField = 'USUARIOCRIACAO'
          DataSource = dmOrdemServico.dtsOrdemServico
          ReadOnly = True
          TabOrder = 0
        end
        object DBEdit22: TDBEdit
          Left = 215
          Top = 33
          Width = 156
          Height = 21
          CharCase = ecUpperCase
          Color = clBtnFace
          DataField = 'DATACRIACAO'
          DataSource = dmOrdemServico.dtsOrdemServico
          ReadOnly = True
          TabOrder = 1
        end
        object DBEdit23: TDBEdit
          Left = 381
          Top = 33
          Width = 192
          Height = 21
          CharCase = ecUpperCase
          Color = clBtnFace
          DataField = 'USUARIOALTERACAO'
          DataSource = dmOrdemServico.dtsOrdemServico
          ReadOnly = True
          TabOrder = 2
        end
        object DBEdit24: TDBEdit
          Left = 579
          Top = 33
          Width = 156
          Height = 21
          CharCase = ecUpperCase
          Color = clBtnFace
          DataField = 'DATAALTERACAO'
          DataSource = dmOrdemServico.dtsOrdemServico
          ReadOnly = True
          TabOrder = 3
        end
        object dbmObs: TDBMemo
          Left = 17
          Top = 81
          Width = 718
          Height = 164
          Anchors = [akLeft, akTop, akRight, akBottom]
          DataField = 'OBSERVACAO'
          DataSource = dmOrdemServico.dtsOrdemServico
          TabOrder = 4
        end
      end
      object tsAnexo: TTabSheet
        Caption = 'Anexos [F9]'
        ImageIndex = 5
        OnShow = tsAnexoShow
        object cxGrid5: TcxGrid
          Left = 0
          Top = 30
          Width = 753
          Height = 311
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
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
            DataController.DataSource = dmOrdemServico.dtsAnexos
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
            object cxGridDBTableView4CODCOLIGADA: TcxGridDBColumn
              DataBinding.FieldName = 'CODCOLIGADA'
              Width = 75
            end
            object cxGridDBTableView4IDCRMORDEMSERVICO: TcxGridDBColumn
              DataBinding.FieldName = 'IDCRMORDEMSERVICO'
              Width = 103
            end
            object cxGridDBTableView4IDCRMANEXO: TcxGridDBColumn
              DataBinding.FieldName = 'IDCRMANEXO'
              Width = 64
            end
            object cxGridDBTableView4CAMINHO: TcxGridDBColumn
              DataBinding.FieldName = 'CAMINHO'
              Width = 138
            end
            object cxGridDBTableView4USUARIOANEXO: TcxGridDBColumn
              DataBinding.FieldName = 'USUARIOANEXO'
              Width = 134
            end
            object cxGridDBTableView4DATAANEXO: TcxGridDBColumn
              DataBinding.FieldName = 'DATAANEXO'
              Width = 143
            end
          end
          object cxGridLevel4: TcxGridLevel
            GridView = cxGridDBTableView4
          end
        end
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 753
          Height = 30
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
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
      end
    end
  end
  object ImageList1: TImageList
    Left = 808
    Top = 8
    Bitmap = {
      494C0101050008005C0110001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      0000000000000000000000000000000000000000000054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540049494900AAAAAA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF004B4B4B000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D0BDDC007A479E00682E9100682E9100713A9700B396
      C800FFFFFF00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00C6B0D600682E9100713A9700B396C800C6B0D600A07CBA00682E
      9100D9CBE300FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF007A479E00713A9700F6F2F800FFFFFF00FFFFFF00FFFFFF00ECE5
      F100F6F2F800FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00E3D8EA00682E9100AA89C100FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00D9CBE300682E9100BDA3CF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00D9CBE300682E9100C6B0D600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00E3D8EA00682E9100B396C800FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00713A97007A479E00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00B396C800682E9100A07CBA00ECE5F100FFFFFF00D9CBE3008455
      A500E3D8EA00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00AA89C100682E9100682E9100682E9100682E91007A47
      9E00ECE5F100FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00E3D8EA00C6B0D600B396C800D0BDDC00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FEFEFE00FDFDFD00F9F9F900555555000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009595950054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540054545400A0A0A0000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540049494900AAAAAA000000000054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540049494900AAAAAA000000000054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540049494900AAAAAA000000000054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540049494900AAAAAA0054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3004B4B4B0054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF004B4B4B0054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF004B4B4B0054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF004B4B4B0054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00E1EEE400FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B94BAE00B94BAE00F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00D2E5D6002C8641000F7527000F7527000F75270068A87700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF003F9AF7003F9AF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF004750500047505000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B94BAE00B94BAE00F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF0087BA93002C86410096C2A000C3DCC90059A06A000F75270077B18500FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF003F9AF7003F9AF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF004750500047505000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B94BAE00B94BAE00F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003B8E4F003B8E4F00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF003F9AF7003F9AF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF004750500047505000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B94BAE00B43DA800E0BBDC00EEE5ED00F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2E5D6001D7D34003B8E4F00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF003F9AF7003F9AF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF004750500047505000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B94BAE00A6149700A6149700A6149700AB219C00DBADD600F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F0F6F10087BA93001D7D34000F75270096C2A000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF003F9AF7003F9AF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF004750500029323200858A8A00858A8A00858A8A00C2C5C500FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B94BAE00B43DA800E0BBDC00DBADD600B43DA800A6149700E0BB
      DC00F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00B4D4BB001D7D34000F7527001D7D340096C2A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF003F9AF7003F9AF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF004750500019242400475050004750500047505000A3A7A700FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B94BAE00B94BAE00F3F3F300F3F3F300E9D7E700A6149700C875
      BF00F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00E1EEE4001D7D34001D7D340096C2A000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF003F9AF7003F9AF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF004750500047505000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B94BAE00B94BAE00F3F3F300F3F3F300EEE5ED00A6149700BE59
      B400F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00C3DCC9000F75270087BA9300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF003F9AF7003F9AF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF004750500047505000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B94BAE00B94BAE00F3F3F300EEE5ED00C367B900A6149700D191
      CB00F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00D2E5D6000F75270068A87700FFFFFF00FFFFFF00A5CBAE00E1EEE400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF003F9AF7003F9AF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF004750500047505000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B94BAE00A6149700A6149700A6149700A6149700B94BAE00EEE5
      ED00F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0068A877000F7527000F7527000F7527000F752700C3DCC900FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF003F9AF7003F9AF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00475050000B1616000B1616000B1616000B16160047505000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E5C9E200E0BBDC00E0BBDC00E0BBDC00E5C9E200F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B4D4BB0087BA930087BA9300D2E5D600FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00AFD5FC00AFD5FC00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D1D3D300C2C5C500C2C5C500C2C5C500C2C5C500D1D3D300FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005555550054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FEFEFE00FDFDFD00F9F9F9005555550054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FEFEFE00FDFDFD00F9F9F9005555550054545400FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FEFEFE00FDFDFD00F9F9F900555555009595950054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540054545400A0A0A0009595950054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540054545400A0A0A0009595950054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540054545400A0A0A0009595950054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540054545400A0A0A000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF0080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000080008000800080000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
  object OpenDialog1: TOpenDialog
    Left = 776
    Top = 104
  end
end
