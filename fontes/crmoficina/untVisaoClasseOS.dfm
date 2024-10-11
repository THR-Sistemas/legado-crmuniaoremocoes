inherited frmVisaoClasseOS: TfrmVisaoClasseOS
  Caption = 'Vis'#227'o de Classe de O.S.'
  ExplicitWidth = 320
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlTrabalho: TPanel
    inherited cxGrid1: TcxGrid
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmClasseOS.dtsClasseOS
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
          Width = 60
        end
        object cxGrid1DBTableView1IDCRMCLASSEOS: TcxGridDBColumn
          DataBinding.FieldName = 'IDCRMCLASSEOS'
          Width = 93
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
        end
        object cxGrid1DBTableView1TIPOCLASSE: TcxGridDBColumn
          DataBinding.FieldName = 'TIPOCLASSE'
          Width = 42
        end
      end
    end
  end
end
