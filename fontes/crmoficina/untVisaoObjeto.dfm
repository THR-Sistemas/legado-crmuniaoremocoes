inherited frmVisaoObjeto: TfrmVisaoObjeto
  Caption = 'CRMi - Vis'#227'o de Objeto'
  ClientHeight = 421
  ClientWidth = 781
  ExplicitWidth = 797
  ExplicitHeight = 460
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 398
    Width = 781
    ExplicitTop = 375
    ExplicitWidth = 781
  end
  inherited pnlBotoes: TPanel
    Height = 398
    ExplicitHeight = 375
    inherited pnlMovimento: TPanel
      Top = 369
      ExplicitTop = 346
    end
    inherited Panel1: TPanel
      Top = 340
      ExplicitTop = 317
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 340
      ExplicitHeight = 317
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 289
        inherited Panel2: TPanel
          Height = 312
          ExplicitHeight = 289
          inherited btnFiltrar: TJvXPButton
            Top = 285
            ExplicitTop = 285
          end
          object btnTransferir: TJvXPButton
            Left = 6
            Top = 230
            Width = 94
            Height = 36
            Hint = 'CRMi|Transferir Objeto|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Transferir Objeto'
            TabOrder = 6
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF40000000467414D410000B18F0BFC6105000000
              097048597300000B1300000B1301009A9C18000001A1494441545847ED953F4B
              C35014C52382E22282080E85B6690B218B0AFE019DDAAFA25F43FC002E7E0207
              413771D2ADE856D0455C0A2AE2E2501C8A6067FD5DBD4F9E26695F9B08823970
              F0E5DE7BEE398497EAE5C8F1E71104C16CB95C3EF77DFFA152A9D4B59C847166
              4F98EBC24EB55ADDD4FA681073165DC337658F200D6D4750ABD516AD59615B5B
              C323C6DC303104F5657B96B771AFADE1D0C7DC30364426011CCC0D2321520728
              140A53085DCC0D7B98ACAA3C7D00166CD80B5C886657E5E903F0D94CB2A4652D
              B961C9B3F52C6C9A33BD9752A9B4A0F26CEE0021A611EFC343CE73FC7D340B85
              D49630DAE67C2A862AFB4026017E8245DF02C8B7AEAD08F200FF3300B575D8C4
              7C07C3157B5602148BC579CEC7F40FE482ABCC1D88130388218B5F4D8FF3853D
              0B3BB06D9EE9B7C2309C50B91B102606E079CFEEB990D05FBF9C4E40941880F3
              1AB59EDD1FC0CB4CDF8080D7DAA0EE12E28AFB30A3327720EC1B40E010623473
              01E28101047D428C6E2EE0D2DCD90BF994426D451013229DB980255B2C7E2288
              FC573CA234F6D989073375780BCF529BE7C8F1FBF0BC77B3767A864D8D12E700
              00000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnFiltrarClick
          end
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 665
    Height = 398
    ExplicitWidth = 665
    ExplicitHeight = 375
    inherited cxGrid1: TcxGrid
      Width = 665
      Height = 367
      ExplicitWidth = 665
      ExplicitHeight = 344
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmObjeto.dtsObjeto
        object cxGrid1DBTableView1IDCRMOBJETO: TcxGridDBColumn
          DataBinding.FieldName = 'IDCRMOBJETO'
          Width = 92
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
        end
        object cxGrid1DBTableView1ATIVO: TcxGridDBColumn
          DataBinding.FieldName = 'ATIVO'
          Width = 40
        end
        object cxGrid1DBTableView1NUMEROFROTA: TcxGridDBColumn
          DataBinding.FieldName = 'NUMEROFROTA'
        end
        object cxGrid1DBTableView1PREFIXO: TcxGridDBColumn
          DataBinding.FieldName = 'PREFIXO'
        end
        object cxGrid1DBTableView1PLACA: TcxGridDBColumn
          DataBinding.FieldName = 'PLACA'
        end
        object cxGrid1DBTableView1ANOFABRICACAO: TcxGridDBColumn
          DataBinding.FieldName = 'ANOFABRICACAO'
          Width = 53
        end
        object cxGrid1DBTableView1ANOMODELO: TcxGridDBColumn
          DataBinding.FieldName = 'ANOMODELO'
          Width = 66
        end
        object cxGrid1DBTableView1DATACOMPRA: TcxGridDBColumn
          DataBinding.FieldName = 'DATACOMPRA'
          Width = 96
        end
        object cxGrid1DBTableView1DATAVENDA: TcxGridDBColumn
          DataBinding.FieldName = 'DATAVENDA'
          Width = 88
        end
        object cxGrid1DBTableView1VALORCOMPRA: TcxGridDBColumn
          DataBinding.FieldName = 'VALORCOMPRA'
          Width = 82
        end
        object cxGrid1DBTableView1VALORVENDA: TcxGridDBColumn
          DataBinding.FieldName = 'VALORVENDA'
          Width = 82
        end
        object cxGrid1DBTableView1KMINICIAL: TcxGridDBColumn
          DataBinding.FieldName = 'KMINICIAL'
          Width = 103
        end
        object cxGrid1DBTableView1MEDIDAPNEU: TcxGridDBColumn
          DataBinding.FieldName = 'MEDIDAPNEU'
          Width = 79
        end
        object cxGrid1DBTableView1TIPOCARROCERIA: TcxGridDBColumn
          DataBinding.FieldName = 'TIPOCARROCERIA'
        end
        object cxGrid1DBTableView1POTENCIAMOTOR: TcxGridDBColumn
          DataBinding.FieldName = 'POTENCIAMOTOR'
          Width = 93
        end
        object cxGrid1DBTableView1MARCAMOTOR: TcxGridDBColumn
          DataBinding.FieldName = 'MARCAMOTOR'
        end
        object cxGrid1DBTableView1MODELOMOTOR: TcxGridDBColumn
          DataBinding.FieldName = 'MODELOMOTOR'
        end
        object cxGrid1DBTableView1RENAVAM: TcxGridDBColumn
          DataBinding.FieldName = 'RENAVAM'
        end
        object cxGrid1DBTableView1CHASSI: TcxGridDBColumn
          DataBinding.FieldName = 'CHASSI'
        end
        object cxGrid1DBTableView1MEDIACONSUMO: TcxGridDBColumn
          DataBinding.FieldName = 'MEDIACONSUMO'
          Width = 87
        end
        object cxGrid1DBTableView1CHAPA: TcxGridDBColumn
          DataBinding.FieldName = 'CHAPA'
        end
        object cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn
          DataBinding.FieldName = 'CODFILIAL'
          Width = 57
        end
      end
    end
    inherited Panel3: TPanel
      Width = 665
      ExplicitWidth = 665
      inherited edtPesquisa: TEdit
        CharCase = ecUpperCase
      end
    end
  end
end
