inherited frmCadPlanoManutencao: TfrmCadPlanoManutencao
  Caption = 'CRMi - Cadastro de Plano de Manuten'#231#227'o'
  ClientHeight = 370
  ClientWidth = 647
  ExplicitWidth = 653
  ExplicitHeight = 399
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 351
    Width = 647
    ExplicitTop = 351
    ExplicitWidth = 647
  end
  inherited pnlBotoes: TPanel
    Height = 351
    ExplicitHeight = 351
    inherited PageControl1: TPageControl
      Height = 322
      ActivePage = tbs1
      ExplicitHeight = 322
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 294
        inherited Panel1: TPanel
          Height = 294
          ExplicitHeight = 294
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
        ExplicitHeight = 294
        inherited Panel2: TPanel
          Height = 294
          ExplicitHeight = 294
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
      Top = 322
      ExplicitTop = 322
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 531
    Height = 351
    ExplicitWidth = 531
    ExplicitHeight = 351
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 531
      Height = 351
      Align = alClient
      TabOrder = 0
      OnChange = PageControl2Change
      object TTabSheet
        Caption = 'Identifica'#231#227'o [F4]'
        object Label6: TLabel
          Left = 14
          Top = 19
          Width = 33
          Height = 13
          Caption = 'C'#243'digo'
        end
        object Label7: TLabel
          Left = 14
          Top = 73
          Width = 46
          Height = 13
          Caption = 'Descri'#231#227'o'
        end
        object Label9: TLabel
          Left = 14
          Top = 121
          Width = 56
          Height = 13
          Caption = 'Tipo Objeto'
        end
        object Label3: TLabel
          Left = 235
          Top = 121
          Width = 70
          Height = 13
          Caption = 'Modelo Objeto'
        end
        object Label4: TLabel
          Left = 14
          Top = 265
          Width = 58
          Height = 13
          Caption = 'Observa'#231#227'o'
        end
        object Label5: TLabel
          Left = 14
          Top = 169
          Width = 27
          Height = 13
          Caption = 'Limite'
        end
        object Label8: TLabel
          Left = 94
          Top = 169
          Width = 49
          Height = 13
          Caption = 'Toler'#226'ncia'
        end
        object Label12: TLabel
          Left = 14
          Top = 218
          Width = 20
          Height = 13
          Caption = 'Filial'
        end
        object Label10: TLabel
          Left = 174
          Top = 169
          Width = 39
          Height = 13
          Caption = 'Unidade'
        end
        object dbID: TDBEdit
          Left = 14
          Top = 33
          Width = 81
          Height = 21
          TabStop = False
          Color = clSilver
          DataField = 'IDCRMPLANOMANUTENCAO'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          Enabled = False
          ReadOnly = True
          TabOrder = 0
        end
        object dbDESCRICAO: TDBEdit
          Left = 14
          Top = 88
          Width = 401
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAO'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          TabOrder = 1
        end
        object dbcAtivo: TDBCheckBox
          Left = 421
          Top = 90
          Width = 46
          Height = 17
          Caption = 'Ativo'
          DataField = 'ATIVO'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          TabOrder = 2
          ValueChecked = 'S'
          ValueUnchecked = 'N'
        end
        object lcbTipoObjeto: TDBLookupComboBox
          Left = 14
          Top = 135
          Width = 215
          Height = 21
          Color = clInfoBk
          DataField = 'IDCRMTIPOOBJETO'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          KeyField = 'IDCRMTIPOOBJETO'
          ListField = 'DESCRICAO'
          ListSource = dmPlanoManutencao.dtsTipoObjeto
          TabOrder = 3
        end
        object lcbModeloObjeto: TDBLookupComboBox
          Left = 235
          Top = 135
          Width = 228
          Height = 21
          Color = clInfoBk
          DataField = 'IDCRMMODELOOBJETO'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          KeyField = 'IDCRMMODELOOBJETO'
          ListField = 'DESCRICAO'
          ListSource = dmPlanoManutencao.dtsModeloObjeto
          TabOrder = 4
        end
        object dbObservacao: TDBEdit
          Left = 14
          Top = 280
          Width = 449
          Height = 21
          CharCase = ecUpperCase
          DataField = 'OBSERVACAO'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          TabOrder = 10
        end
        object dbLimite: TDBEdit
          Left = 14
          Top = 184
          Width = 74
          Height = 21
          CharCase = ecUpperCase
          DataField = 'LIMITEPLANO'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          TabOrder = 5
        end
        object dbTolerancia: TDBEdit
          Left = 94
          Top = 184
          Width = 74
          Height = 21
          CharCase = ecUpperCase
          DataField = 'TOLERANCIA'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          TabOrder = 6
        end
        object lcbFilial: TDBLookupComboBox
          Left = 14
          Top = 232
          Width = 449
          Height = 21
          Color = clInfoBk
          DataField = 'CODFILIAL'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          KeyField = 'CODFILIAL'
          ListField = 'NOMEFANTASIA'
          ListSource = dmPlanoManutencao.dtsFilial
          TabOrder = 9
        end
        object dbedt_codund: TDBEdit
          Left = 174
          Top = 184
          Width = 78
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'CODUND'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 7
          OnExit = dbedt_codundExit
        end
        object dbedtcodund_DESCRICAO: TDBEdit
          Left = 255
          Top = 184
          Width = 208
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAOUNIDADE'
          DataSource = dmPlanoManutencao.dtsPlanoManutencao
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 8
          OnExit = dbedt_codundExit
        end
      end
      object TabSheet2: TTabSheet
        Caption = 'Itens [F5]'
        ImageIndex = 1
        DesignSize = (
          523
          323)
        object btInserir: TJvXPButton
          Left = 7
          Top = 7
          Width = 24
          Height = 24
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
          Left = 37
          Top = 7
          Width = 24
          Height = 24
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
          Left = 67
          Top = 7
          Width = 24
          Height = 24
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
          Left = 3
          Top = 37
          Width = 515
          Height = 281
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
            DataController.DataSource = dmPlanoManutencao.dtsPlanoProduto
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
            object cxGrid1DBTableView1TIPOPRD: TcxGridDBColumn
              DataBinding.FieldName = 'TIPOPRD'
              Width = 74
            end
            object cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn
              DataBinding.FieldName = 'CODIGOPRD'
              Width = 95
            end
            object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAO'
              Width = 341
            end
            object cxGrid1DBTableView1CODUND: TcxGridDBColumn
              DataBinding.FieldName = 'CODUND'
              Width = 58
            end
            object cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn
              DataBinding.FieldName = 'QUANTIDADE'
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
      end
    end
  end
end
