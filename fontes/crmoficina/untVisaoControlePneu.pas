unit untVisaoControlePneu;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, Data.DB, cxDBData,
  Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, DBCLient,
  Data.FMTBcd, Data.SqlExpr, Vcl.ImgList, Vcl.Menus, Vcl.Buttons, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxNavigator;

type
  TfrmVisaoControlePneu = class(TForm)
    StatusBar1: TStatusBar;
    pnlBotoes: TPanel;
    pnlMovimento: TPanel;
    JvLabel2: TJvLabel;
    btnPrimeiro: TJvXPButton;
    btnAnterior: TJvXPButton;
    btnProximo: TJvXPButton;
    btnUltimo: TJvXPButton;
    Panel1: TPanel;
    JvLabel1: TJvLabel;
    btnSalvarGrid: TJvXPButton;
    btnCarregarGrid: TJvXPButton;
    btnGridPadrao: TJvXPButton;
    btnColunas: TJvXPButton;
    pnlTrabalho: TPanel;
    Panel3: TPanel;
    edtPesquisa: TEdit;
    cbPesquisa: TComboBox;
    btnLocalizar: TJvXPButton;
    cbFiltro: TCheckBox;
    Panel2: TPanel;
    Label1: TLabel;
    btnAtualizar: TJvXPButton;
    btnFiltrar: TJvXPButton;
    JvXPButton1: TJvXPButton;
    Panel6: TPanel;
    ScrollBox1: TScrollBox;
    Panel4: TPanel;
    imgSucata: TImage;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    TabSheet2: TTabSheet;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    lbEstoque: TLabel;
    imgRecapagem: TImage;
    lbRecapagem: TLabel;
    imgBorracharia: TImage;
    lbBorracharia: TLabel;
    imgEstoque: TImage;
    lbSucata: TLabel;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    lbAvisoModelo: TLabel;
    TabSheet3: TTabSheet;
    ImgTag1: TImage;
    ImgTag2: TImage;
    ImgTag3: TImage;
    ImgTag4: TImage;
    ImgTag5: TImage;
    ImgTag6: TImage;
    ImgTag7: TImage;
    ImgTag8: TImage;
    ImgTag9: TImage;
    ImgTag10: TImage;
    ImgTag11: TImage;
    ImgTag12: TImage;
    ImgTag13: TImage;
    ImgFrente: TImage;
    imgTraseira: TImage;
    imgEixo: TImage;
    btInsereEixo: TJvXPButton;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column3: TcxGridDBColumn;
    cxGridDBTableView1Column4: TcxGridDBColumn;
    cxGridDBTableView1Column5: TcxGridDBColumn;
    cxGridDBTableView1Column6: TcxGridDBColumn;
    cxGridDBTableView1Column7: TcxGridDBColumn;
    cxGridDBTableView1Column8: TcxGridDBColumn;
    cxGridDBTableView1Column9: TcxGridDBColumn;
    cxGridDBTableView1Column10: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cxGrid1DBTableView1Column8: TcxGridDBColumn;
    cxGrid1DBTableView1Column9: TcxGridDBColumn;
    cxGrid1DBTableView1Column10: TcxGridDBColumn;
    Panel5: TPanel;
    lbObjeto: TLabel;
    Panel7: TPanel;
    cbEstoque: TCheckBox;
    cbRecapagem: TCheckBox;
    cbBorracharia: TCheckBox;
    cbSucata: TCheckBox;
    cbOperacao: TCheckBox;
    PopupMenu1: TPopupMenu;
    LocalizarObjeto1: TMenuItem;
    ImageList1: TImageList;
    SpeedButton1: TSpeedButton;
    cxGrid1DBTableView1Column13: TcxGridDBColumn;
    cxGrid1DBTableView1Column11: TcxGridDBColumn;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure btnColunasClick(Sender: TObject);
    procedure btnSalvarGridClick(Sender: TObject);
    procedure btnCarregarGridClick(Sender: TObject);
    procedure btnGridPadraoClick(Sender: TObject);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure btnLocalizarClick(Sender: TObject);
    procedure cbFiltroClick(Sender: TObject);
    procedure cxGrid1DBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure btInsereEixoClick(Sender: TObject);
    procedure CarregaLayout;
    function RetornaIdEixo: Integer;
    procedure LimpaLayout;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure CriaPneus(Tag : Integer; AncoragemLeft: Integer; AncoragemTop: Integer);
    procedure imgEstoqueDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure imgEstoqueDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure imgRecapagemDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure imgBorrachariaDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure imgSucataDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure imgRecapagemDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure imgBorrachariaDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure imgSucataDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure ShapePneuDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure ShapePneuDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure ShapePneuStartDrag(Sender: TObject; var DragObject: TDragObject);
    procedure AtualizaPneus;
    procedure AtualizaObjetos;
    procedure cbEstoqueClick(Sender: TObject);
    procedure cbRecapagemClick(Sender: TObject);
    procedure cbBorrachariaClick(Sender: TObject);
    procedure cbSucataClick(Sender: TObject);
    procedure cbOperacaoClick(Sender: TObject);
    procedure LocalizarObjeto1Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure edtPesquisaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    { Private declarations }
    TagEixo, LeftAncoragem, PosicaoPneu, LocalizandoPosicao : Integer;
    QtdEixosAtribuidos : Array of TImage;
    PneusCriados: Array [1..50] of TShape;
    TagsEixosAtribuidos : Array of Integer;
    FrenteCriada, CarregaLayoutVazio  : Boolean;

    procedure pRegistros;
    procedure pFiltrar;
    procedure CarregaFiltros;
    function fNumeroRecapagensMaximo : boolean;
  public
    { Public declarations }
    cdsPad: TClientDataSet;
    SQLPad: TSQLDataSet;
    FiltroPadrao, Tabela, NomeForm: String;
    ScriptPad, ScriptFiltro :String;
    IdPneu : Integer;
    dataTroca : TDateTime;
    controleKM : Boolean;

  end;

var
  frmVisaoControlePneu: TfrmVisaoControlePneu;

implementation

{$R *.dfm}

uses udmControlePneu, untFiltro, untFuncoes, untColunasGrid, untDadosRecapagem,
  untSelecionaFiltro, udmFiltros, udmPrincipal, udmDadosRecapagem, untVisaoControlePneuDados,
  untControlePneuKM;

procedure TfrmVisaoControlePneu.AtualizaObjetos;
var Registro: TBookMark;
begin
  with dmControlePneu do
  begin
    Registro := cdsObjeto.GetBookmark;

    cdsObjeto.Close;
    sqlObjeto.Params[0].AsInteger := fGetColigada;
    cdsObjeto.Open;

    try
      cdsObjeto.GotoBookmark(Registro);
    except
    end;
  end;
end;

procedure TfrmVisaoControlePneu.AtualizaPneus;

  function FiltroPneu : String;
  begin
    if (not cbEstoque.Checked) and (not cbRecapagem.Checked) and (not cbBorracharia.Checked) and
       (not cbSucata.Checked) and (not cbOperacao.Checked) then
      Exit;

    Result := ' AND (';

    if cbEstoque.Checked then
      Result := Result + '(A.STATUS = ''E'') OR';

    if cbRecapagem.Checked then
      Result := Result + '(A.STATUS = ''R'') OR';

    if cbBorracharia.Checked then
      Result := Result + '(A.STATUS = ''B'') OR';

    if cbSucata.Checked then
      Result := Result + '(A.STATUS = ''S'') OR';

    if cbOperacao.Checked then
      Result := Result + '(A.STATUS = ''O'') OR';

    Result := Copy(Result, 1, Length(Result) - 2);
    Result := Result + ')';
  end;

var Registro: TBookMark;
begin
  with dmControlePneu do
  begin
    Registro := cdsPneu.GetBookmark;

    cdsPneu.Close;
    sqlPneu.CommandText := sqlPadraoPneu;
    sqlPneu.CommandText := sqlPneu.CommandText + FiltroPneu;
    sqlPneu.Params[0].AsInteger := fGetColigada;
    cdsPneu.Open;

    try
      cdsPneu.GotoBookmark(Registro);
    except
    end;
  end;
end;

procedure TfrmVisaoControlePneu.btInsereEixoClick(Sender: TObject);
var ImgDinamica : TImage;
    ShapePneu : TShape;
begin
(*  else if not CarregandoLayout then
    dmEixo.cdsEixo.Edit;
 *)
  if FrenteCriada then
  begin
    Application.MessageBox('Layout finalizado!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if Length(QtdEixosAtribuidos) = 0 then
  begin
    {Cria a Traseira}
    SetLength(QtdEixosAtribuidos, Length(QtdEixosAtribuidos) + 1);
    SetLength(TagsEixosAtribuidos, Length(TagsEixosAtribuidos) + 1);

    ImgDinamica := TImage.Create(Self);
    ImgDinamica.Parent := ScrollBox1;
    ImgDinamica.Width := 40;
    ImgDinamica.Height := 137;
    ImgDinamica.Left := LeftAncoragem;
    ImgDinamica.Top := 25;
    ImgDinamica.Tag := -1;
    ImgDinamica.Visible := True;
    ImgDinamica.Picture.Bitmap.Assign(imgTraseira.Picture.Bitmap);

    QtdEixosAtribuidos[Length(QtdEixosAtribuidos) - 1] := ImgDinamica;
    TagsEixosAtribuidos[Length(TagsEixosAtribuidos) - 1] := 0;

    LeftAncoragem := LeftAncoragem + 40;
  end;

  SetLength(QtdEixosAtribuidos, Length(QtdEixosAtribuidos) + 1);
  SetLength(TagsEixosAtribuidos, Length(TagsEixosAtribuidos) + 1);

  ImgDinamica := TImage.Create(Self);
  ImgDinamica.Parent := ScrollBox1;
  ImgDinamica.Width := 59;
  ImgDinamica.Height := 137;
  ImgDinamica.Left := LeftAncoragem;
  ImgDinamica.Top := 25;
  ImgDinamica.Tag := -1;
  ImgDinamica.Visible := True;

  case TagEixo of
    1 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag1.Picture.Bitmap);
        CriaPneus(1, ImgDinamica.Left, ImgDinamica.Top);
      end;
    2 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag2.Picture.Bitmap);
        CriaPneus(2, ImgDinamica.Left, ImgDinamica.Top);
      end;
    3 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag3.Picture.Bitmap);
        CriaPneus(3, ImgDinamica.Left, ImgDinamica.Top);
      end;
    4 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag4.Picture.Bitmap);
        CriaPneus(4, ImgDinamica.Left, ImgDinamica.Top);
      end;
    5 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag5.Picture.Bitmap);
        CriaPneus(5, ImgDinamica.Left, ImgDinamica.Top);
      end;
    6 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag6.Picture.Bitmap);
        CriaPneus(6, ImgDinamica.Left, ImgDinamica.Top);
      end;
    7 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag7.Picture.Bitmap);
        CriaPneus(7, ImgDinamica.Left, ImgDinamica.Top);
      end;
    8 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag8.Picture.Bitmap);
        CriaPneus(8, ImgDinamica.Left, ImgDinamica.Top);
      end;
    9 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag9.Picture.Bitmap);
        CriaPneus(9, ImgDinamica.Left, ImgDinamica.Top);
      end;
    10 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag10.Picture.Bitmap);
      end;
    11 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag11.Picture.Bitmap);
      end;
    12 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag12.Picture.Bitmap);
      end;
    13 :
      begin
        ImgDinamica.Picture.Bitmap.Assign(ImgTag13.Picture.Bitmap);
      end;
  end;

  QtdEixosAtribuidos[Length(QtdEixosAtribuidos) - 1] := ImgDinamica;
  TagsEixosAtribuidos[Length(TagsEixosAtribuidos) - 1] := TagEixo;

  LeftAncoragem := LeftAncoragem + 59;

  if (TagEixo = 7) or (TagEixo = 8) then
  begin
    {Cria a Frente}
    SetLength(QtdEixosAtribuidos, Length(QtdEixosAtribuidos) + 1);
    SetLength(TagsEixosAtribuidos, Length(TagsEixosAtribuidos) + 1);

    ImgDinamica := TImage.Create(Self);
    ImgDinamica.Parent := ScrollBox1;
    ImgDinamica.Width := 40;
    ImgDinamica.Height := 137;
    ImgDinamica.Left := LeftAncoragem;
    ImgDinamica.Top := 25;
    ImgDinamica.Tag := -1;
    ImgDinamica.Visible := True;
    ImgDinamica.Picture.Bitmap.Assign(ImgFrente.Picture.Bitmap);

    QtdEixosAtribuidos[Length(QtdEixosAtribuidos) - 1] := ImgDinamica;
    TagsEixosAtribuidos[Length(TagsEixosAtribuidos) - 1] := 100;

    LeftAncoragem := LeftAncoragem + 40;
    FrenteCriada := True;
  end;
end;

procedure TfrmVisaoControlePneu.btnAnteriorClick(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    cxGrid1DBTableView1.DataController.DataSet.Prior
  else
    cxGridDBTableView1.DataController.DataSet.Prior;

  pRegistros;
end;

procedure TfrmVisaoControlePneu.btnAtualizarClick(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    AtualizaPneus
  else
    AtualizaObjetos;

  pRegistros;
end;

procedure TfrmVisaoControlePneu.btnCarregarGridClick(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    CarregarGrid(cxGrid1DBTableView1,self.Name)
  else
    CarregarGrid(cxGridDBTableView1,self.Name);
end;

procedure TfrmVisaoControlePneu.btnColunasClick(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
  begin
    Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
    frmColunasGrid.grid := cxGrid1DBTableView1;
  end
  else
  begin
    Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
    frmColunasGrid.grid := cxGridDBTableView1;
  end;

  frmColunasGrid.ShowModal;
end;

procedure TfrmVisaoControlePneu.btnGridPadraoClick(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    CarregarGridPadrao(cxGrid1DBTableView1)
  else
    CarregarGridPadrao(cxGridDBTableView1);
end;

procedure TfrmVisaoControlePneu.btnLocalizarClick(Sender: TObject);
var
 i :integer;
begin
//  inherited;
  try
    If (cbPesquisa.Text <> '') and (edtPesquisa.Text <> '') then
    begin
      cdsPad.Close;
      cdspad.Filtered := false;
      FiltroPadrao := '';

      if pgcPrincipal.ActivePageIndex = 0 then
      begin
        cdsPad := dmControlePneu.cdsPneu;
        sqlPad := dmControlePneu.sqlPneu;
        Tabela := 'CRMPNEU';
      end
      else
      begin
        cdsPad := dmControlePneu.cdsObjeto;
        sqlPad := dmControlePneu.sqlObjeto;
        Tabela := 'CRMOBJETO';
      end;
      cdsPad.Open;

      screen.Cursor := crHourGlass;
     { if not cdsPad.IsEmpty then
        cxGrid1DBTableView1.Controller.FocusedRecord.Selected := false;}

     //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to cdsPad.FieldCount -1 do
      begin
        If cdsPad.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (cdsPad.Fields[I].DataType = ftinteger)  or
             (cdsPad.Fields[I].DataType = ftsmallint) or
             (cdsPad.Fields[I].DataType = ftTimeStamp)or
             (cdsPad.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            if cbFiltro.Checked then
            begin
              if FiltroPadrao = '' then
                cdspad.Filter := FiltroPadrao + cdsPad.Fields[I].FieldName + ' = '+ QuotedStr(edtPesquisa.Text)
              else
                cdspad.Filter := FiltroPadrao + ' AND ' + cdsPad.Fields[I].FieldName + ' = ' + QuotedStr(edtPesquisa.Text);

              cdspad.Filtered := True;
              btnAtualizarClick(sender);
            end
            else
            begin
              cdsPad.Locate(cdsPad.Fields[I].FieldName,edtPesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
              if not cdsPad.IsEmpty then
              begin
                cxGrid1DBTableView1.Controller.FocusedRecord.Selected := true;
                cxGrid1.SetFocus;
              end;
            end;
          end
          else
          begin
            if cbFiltro.Checked then
            begin
              if FiltroPadrao = '' then
                cdspad.Filter := FiltroPadrao + UPPERCASE( cdsPad.Fields[I].FieldName + ' like ('+ QuotedStr (edtPesquisa.Text) + ')')
              else
                cdspad.Filter := FiltroPadrao + ' AND ' + UPPERCASE( cdsPad.Fields[I].FieldName + ' like ('+ QuotedStr (edtPesquisa.Text) + ')');

              cdspad.Filtered := True;
              btnAtualizarClick(sender);
            end
            else
            begin
              cdsPad.Locate(cdsPad.Fields[I].FieldName,edtPesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
              if not cdsPad.IsEmpty then
              begin
                cxGrid1DBTableView1.Controller.FocusedRecord.Selected := true;
                cxGrid1.SetFocus;
              end;
            end;
          end;
        end;
      end;
      screen.Cursor := crDefault;
    end
    else
      if cbFiltro.Checked then
      begin
        cdspad.Filter := FiltroPadrao;
        cdspad.Filtered := True;
        btnAtualizarClick(sender);
      end;
  Except
     Application.MessageBox('Valor informado é incompatível com o tipo do Campo.','CRM',mb_ok + MB_ICONERROR);
     screen.Cursor := crDefault;
  end;
end;

procedure TfrmVisaoControlePneu.btnPrimeiroClick(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    cxGrid1DBTableView1.DataController.DataSet.First
  else
    cxGridDBTableView1.DataController.DataSet.First;

  pRegistros;
end;

procedure TfrmVisaoControlePneu.btnProximoClick(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    cxGrid1DBTableView1.DataController.DataSet.Next
  else
    cxGridDBTableView1.DataController.DataSet.Next;

  pRegistros;
end;

procedure TfrmVisaoControlePneu.btnSalvarGridClick(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    SalvarGrid(cxGrid1DBTableView1,self.Name)
  else
    SalvarGrid(cxGridDBTableView1,self.Name);
end;

procedure TfrmVisaoControlePneu.btnUltimoClick(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    cxGrid1DBTableView1.DataController.DataSet.Last
  else
    cxGridDBTableView1.DataController.DataSet.Last;

  pRegistros;
end;

procedure TfrmVisaoControlePneu.CarregaFiltros;
var
  i: Integer;
begin
  cbPesquisa.Items.Clear;

  for i := 0 to Pred(cdsPad.FieldCount) do
  begin
    if cdsPad.Fields[i].Tag = 1 then
    begin
      cbPesquisa.Items.Add(cdsPad.Fields[I].DisplayLabel);
      cbPesquisa.Text := cdsPad.Fields[I].DisplayLabel;
    end;
  end;

  if edtPesquisa.CanFocus then
    edtPesquisa.SetFocus;

  cbPesquisa.ItemIndex := 6;
  FiltroPadrao := cdsPad.Filter;
end;

procedure TfrmVisaoControlePneu.CarregaLayout;
begin
  with dmPrincipal do
  begin
    PosicaoPneu := 1;

    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT * FROM CRMEIXOITEM WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
                           '    AND TAG NOT IN (0, 100) ' +
                           '    AND IDCRMEIXO = ' + IntToStr(RetornaIdEixo) + ' ORDER BY IDCRMEIXOITEM ';
    sqlAux1.Open;

    lbAvisoModelo.Visible := sqlAux1.IsEmpty;

    LimpaLayout;

    TagEixo := 1;

    LeftAncoragem := 10;

    SetLength(QtdEixosAtribuidos, 0);
    SetLength(TagsEixosAtribuidos, 0);

    FrenteCriada := False;

    while not sqlAux1.Eof do
    begin
      TagEixo := sqlAux1.FieldByName('TAG').AsInteger;
      btInsereEixoClick(Nil);
      sqlAux1.Next;
    end;
  end;

  TagEixo := 1;
end;

procedure TfrmVisaoControlePneu.cbBorrachariaClick(Sender: TObject);
begin
  AtualizaPneus;
end;

procedure TfrmVisaoControlePneu.cbEstoqueClick(Sender: TObject);
begin
  AtualizaPneus;
end;

procedure TfrmVisaoControlePneu.cbFiltroClick(Sender: TObject);
begin
  if not cbFiltro.Checked then
  begin
    cdspad.Filter := FiltroPadrao;
    cdspad.Filtered := True;
  end;
end;

procedure TfrmVisaoControlePneu.cbOperacaoClick(Sender: TObject);
begin
  AtualizaPneus;
end;

procedure TfrmVisaoControlePneu.cbRecapagemClick(Sender: TObject);
begin
  AtualizaPneus;
end;

procedure TfrmVisaoControlePneu.cbSucataClick(Sender: TObject);
begin
  AtualizaPneus;
end;

procedure TfrmVisaoControlePneu.CriaPneus(Tag: Integer; AncoragemLeft: Integer; AncoragemTop: Integer);
var
  ShapePneu: TShape;
  Qtd : Integer;

  procedure ChecaPneu;
     function RetornaInfoPneu(IdPneu: Integer): String;
     begin
       with dmControlePneu do
       begin
         sqlAux2.Close;
         sqlAux2.CommandText := ' SELECT A.*, ' +
                                '        B.NOMEFANTASIA NOMEFORNECEDOR, ' +
                                '        C.DESCRICAO DESCRICAOMARCA, ' +
                                '        D.DESCRICAO DESCRICAOTIPO, ' +
                                '        E.DESCRICAO DESCRICAODIMENSAO, ' +
                                '        F.DESCRICAO DESCRICAODESENHO, ' +
                                '        G.DESCRICAO DESCRICAOAVARIA ' +
                                '   FROM CRMPNEU A LEFT OUTER JOIN FCFO B ON ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) AND A.CODCFO = B.CODCFO ' +
                                '        LEFT OUTER JOIN CRMAVARIAPNEU G ON ((A.CODCOLIGADA = G.CODCOLIGADA) OR (G.CODCOLIGADA = 0)) AND A.IDCRMTIPOAVARIA = G.IDCRMAVARIAPNEU, ' +
                                '        CRMMARCAPNEU C, ' +
                                '        CRMTIPOPNEU D, ' +
                                '        CRMDIMENSAOPNEU E, ' +
                                '        CRMDESENHOPNEU F ' +
                                '  WHERE ((A.CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (A.CODCOLIGADA = 0)) ' +
                                '    AND ((A.CODCOLIGADA = C.CODCOLIGADA) OR (C.CODCOLIGADA = 0)) ' +
                                '    AND A.IDCRMMARCAPNEU = C.IDCRMMARCAPNEU ' +
                                '    AND ((A.CODCOLIGADA = D.CODCOLIGADA) OR (D.CODCOLIGADA = 0)) ' +
                                '    AND A.IDCRMTIPO = D.IDCRMTIPOPNEU ' +
                                '    AND ((A.CODCOLIGADA = E.CODCOLIGADA) OR (E.CODCOLIGADA = 0)) ' +
                                '    AND A.IDCRMDIMENSAO = E.IDCRMDIMENSAOPNEU ' +
                                '    AND ((A.CODCOLIGADA = F.CODCOLIGADA) OR (F.CODCOLIGADA = 0)) ' +
                                '    AND A.IDCRMDESENHO = F.IDCRMDESENHOPNEU ' +
                                '    AND A.IDCRMPNEU = ' + IntToStr(IdPneu);
         sqlAux2.Open;

         sqlAux3.Close;
         sqlAux3.CommandText := ' SELECT NVL(SUM(KM),0) KM    '+
                                ' FROM CRMPNEUINDICADOR '+
                                ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                                ' AND IDCRMPNEU ='+ IntToStr(IdPneu);
         sqlAux3.Open;

         with sqlAux2 do
         begin
           Result := FieldByName('DESCRICAOMARCA').AsString + ' - ' + FieldByName('DESCRICAOTIPO').AsString + ' - ' + FieldByName('DESCRICAODIMENSAO').AsString + #13 +
                     'Código - ' + FieldByName('IDCRMPNEU').AsString + '   Nº Fogo - ' + FieldByName('NUMEROFOGO').AsString + '   Série - ' + FieldByName('SERIE').AsString + #13 +
                     'Indicador Acumulado - ' + IntToStr(sqlAux3.FieldByName('KM').AsInteger) + '   Nº Vidas - ' + IntToStr(FieldByName('NUMEROVIDAS').AsInteger);
         end;

       end;
     end;

  begin
    with dmControlePneu do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT * FROM CRMPNEU ' +
                             ' WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
                             '   AND NVL(STATUS, ''N'') <> ''S'' ' +
                             '   AND POSICAOOBJETO = ' + IntToStr(PosicaoPneu) +
                             '   AND IDCRMOBJETO = ' + IntToStr(dmControlePneu.cdsObjetoIDCRMOBJETO.AsInteger) ;
      sqlAux1.Open;

      if not sqlAux1.IsEmpty then
      begin
        ShapePneu.Brush.Color := clBlack;
        ShapePneu.Hint := RetornaInfoPneu(sqlAux1.FieldByName('IDCRMPNEU').AsInteger);
      end
      else
        ShapePneu.Brush.Color := clWhite;
    end;
  end;
begin
  if Tag in [1, 2, 3] then
  begin
    for Qtd := 1 to 4 do
    begin
      ShapePneu := TShape.Create(Self);
      ShapePneu.Parent := ScrollBox1;
      ShapePneu.Width := 54;
      ShapePneu.Height := 16;
      ShapePneu.Left := AncoragemLeft + 2;

      case Qtd of
        1 : ShapePneu.Top := AncoragemTop + 5;
        2 : ShapePneu.Top := AncoragemTop + 22;
        3 : ShapePneu.Top := AncoragemTop + 99;
        4 : ShapePneu.Top := AncoragemTop + 116;
      end;

      ShapePneu.Brush.Color := clWhite;
      ShapePneu.Pen.Style := psSolid;
      ShapePneu.Pen.Color := $004F4F4F;
      ShapePneu.Visible := True;
      ShapePneu.Cursor := crHandPoint;
      ShapePneu.ShowHint := True;
      ShapePneu.Hint := 'Nenhum Pneu Atribuído';
      ShapePneu.Tag := PosicaoPneu;

      if LocalizandoPosicao = PosicaoPneu then
      begin
        ShapePneu.Pen.Color := clLime;
        ShapePneu.Pen.Width := 2;
      end;

      PneusCriados[PosicaoPneu] := ShapePneu;

      ShapePneu.DragMode := dmAutomatic;
      ShapePneu.OnDragOver := ShapePneuDragOver;
      ShapePneu.OnDragDrop:= ShapePneuDragDrop;
      ShapePneu.OnStartDrag := ShapePneuStartDrag;

      ShapePneu.BringToFront;

      ChecaPneu;
      Inc(PosicaoPneu);
    end;
  end
  else if Tag in [4, 5, 6, 7, 8] then
  begin
    for Qtd := 1 to 2 do
    begin
      ShapePneu := TShape.Create(Self);
      ShapePneu.Parent := ScrollBox1;
      ShapePneu.Width := 54;
      ShapePneu.Height := 16;
      ShapePneu.Left := AncoragemLeft + 2;

      case Qtd of
        1 : ShapePneu.Top := AncoragemTop + 5;
        2 : ShapePneu.Top := AncoragemTop + 116;
      end;

      ShapePneu.Brush.Color := clWhite;
      ShapePneu.Pen.Style := psSolid;
      ShapePneu.Pen.Color := $004F4F4F;
      ShapePneu.Visible := True;
      ShapePneu.Cursor := crHandPoint;
      ShapePneu.ShowHint := True;
      ShapePneu.Hint := 'Nenhum Pneu Atribuído';
      ShapePneu.Tag := PosicaoPneu;

      if LocalizandoPosicao = PosicaoPneu then
      begin
        ShapePneu.Pen.Color := clLime;
        ShapePneu.Pen.Width := 2;
      end;

      PneusCriados[PosicaoPneu] := ShapePneu;

      ShapePneu.DragMode := dmAutomatic;
      ShapePneu.OnDragOver := ShapePneuDragOver;
      ShapePneu.OnDragDrop:= ShapePneuDragDrop;
      ShapePneu.OnStartDrag := ShapePneuStartDrag;

      ShapePneu.BringToFront;

      ChecaPneu;
      Inc(PosicaoPneu);
    end;
  end
  else if Tag in [9] then
  begin
    for Qtd := 1 to 2 do
    begin
      ShapePneu := TShape.Create(Self);
      ShapePneu.Shape := stCircle;
      ShapePneu.Parent := ScrollBox1;
      ShapePneu.Width := 81;
      ShapePneu.Height := 47;
      ShapePneu.Left := AncoragemLeft - 12;

      case Qtd of
        1 : ShapePneu.Top := AncoragemTop + 12;
        2 : ShapePneu.Top := AncoragemTop + 78;
      end;

      ShapePneu.Brush.Color := clWhite;
      ShapePneu.Pen.Style := psSolid;
      ShapePneu.Pen.Color := $004F4F4F;
      ShapePneu.Visible := True;
      ShapePneu.Cursor := crHandPoint;
      ShapePneu.ShowHint := True;
      ShapePneu.Hint := 'Nenhum Pneu Atribuído';
      ShapePneu.Tag := PosicaoPneu;

      if LocalizandoPosicao = PosicaoPneu then
      begin
        ShapePneu.Pen.Color := clLime;
        ShapePneu.Pen.Width := 2;
      end;

      PneusCriados[PosicaoPneu] := ShapePneu;

      ShapePneu.DragMode := dmAutomatic;
      ShapePneu.OnDragOver := ShapePneuDragOver;
      ShapePneu.OnDragDrop:= ShapePneuDragDrop;
      ShapePneu.OnStartDrag := ShapePneuStartDrag;

      ShapePneu.BringToFront;

      ChecaPneu;
      Inc(PosicaoPneu);
    end;
  end;
end;

procedure TfrmVisaoControlePneu.cxGrid1DBTableView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  if dmControlePneu.cdsPneu.Active then
    IdPneu := dmControlePneu.cdsPneuIDCRMPNEU.AsInteger
  else
    IdPneu := -1;

  pRegistros;
end;

procedure TfrmVisaoControlePneu.edtPesquisaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    btnLocalizarClick(Nil);
end;

function TfrmVisaoControlePneu.fNumeroRecapagensMaximo: boolean;
var
  qryAux : TSQLQuery;
  maximoRecapagem : integer;
begin
  result := false;

  CriaQuery(qryAux);
  qryAux.CommandText := ' SELECT DIASRECAPAGEM FROM CRMPARAMETROS '+
                        ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada);
  qryAux.Open;
  if not qryAux.IsEmpty then
  begin
    if qryAux.FieldByName('DIASRECAPAGEM').AsInteger > 0 then
    begin
      maximoRecapagem := qryAux.FieldByName('DIASRECAPAGEM').AsInteger;

      qryAux.Close;
      qryAux.CommandText := ' SELECT COUNT(IDCRMPNEUHISTORICO) TOTAL '+
                            ' FROM CRMPNEUHISTORICO                  '+
                            ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                            ' AND IDCRMPNEU ='+ IntToStr(IdPneu) +
                            ' AND STATUSNOVO = ''R'' ';
      qryAux.Open;
      if not qryAux.IsEmpty then
      begin
        if qryAux.FieldByName('TOTAL').AsInteger >= maximoRecapagem then
          result := true;
      end;
    end;
  end;

  qryAux.Free;
end;

procedure TfrmVisaoControlePneu.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  TagEixo := 1;
  LeftAncoragem := 10;

  SetLength(QtdEixosAtribuidos, 0);
  SetLength(TagsEixosAtribuidos, 0);

  FrenteCriada := False;

  cdsPad := dmControlePneu.cdsPneu;

  frmVisaoControlePneu := Nil;
  FreeAndNil(dmControlePneu);
  Action := caFree;
end;

procedure TfrmVisaoControlePneu.FormCreate(Sender: TObject);
begin
  Application.CreateForm(TdmControlePneu, dmControlePneu);

  CarregaLayoutVazio := False;
  LocalizandoPosicao := 0;

  TabSheet3.TabVisible := False;
  pgcPrincipal.ActivePageIndex := 0;

  cdsPad := dmControlePneu.cdsPneu;
  sqlPad := dmControlePneu.sqlPneu;
  Tabela := 'CRMPNEU';
end;

procedure TfrmVisaoControlePneu.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    pgcPrincipal.ActivePageIndex := 0
  else if Key = VK_F3 then
    pgcPrincipal.ActivePageIndex := 1;

    pgcPrincipalChange(Nil);
end;

procedure TfrmVisaoControlePneu.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #27 then
    frmVisaoControlePneu.Close;
end;

procedure TfrmVisaoControlePneu.FormShow(Sender: TObject);
var i : Integer;
begin
  btnCarregarGridClick(Nil);

//  pgcPrincipalChange(Nil);

  CarregaFiltros;

  controleKM := false;
end;

procedure TfrmVisaoControlePneu.imgBorrachariaDragDrop(Sender, Source: TObject;
  X, Y: Integer);
var
  PosicaoAntiga : String;
  qAux : TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.Close;
  qAux.CommandText := ' SELECT CODCOLIGADA, IDCRMPNEU, STATUS,     '+
                      '       CASE NVL(STATUS, '''')               '+
                      '         WHEN ''E'' THEN ''ESTOQUE''        '+
                      '         WHEN ''S'' THEN ''SUCATA''         '+
                      '         WHEN ''R'' THEN ''RECAPAGEM''      '+
                      '         WHEN ''B'' THEN ''BORRACHARIA''    '+
                      '         WHEN ''O'' THEN ''EM OPERAÇÃO''    '+
                      '         ELSE ''NÃO DEFINIDO''              '+
                      '       END AS DESCRICAOSTATUS               '+
                      ' FROM CRMPNEU                               '+
                      ' WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
                      ' AND IDCRMPNEU ='+ intToStr(idPneu) ;
  qAux.Open;

  if qAux.FieldByName('STATUS').AsString = 'B'  then
  begin
    Application.MessageBox('Pneu já em borracharia!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if qAux.FieldByName('STATUS').AsString = 'S'  then
  begin
    Application.MessageBox('Pneu em sucata, não pode ser enviado para borracharia!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if qAux.FieldByName('STATUS').AsString = 'R'  then
  begin
    Application.MessageBox('Pneu em recapagem, não pode ser enviado para borracharia!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if Application.MessageBox('Confirma o envio deste Pneu para a borracharia?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    controleKM := true;
    if dmControlePneu.CampoInfoPneu('STATUS', IdPneu) = 'O' then
    begin
     controleKM := false;
     { Application.CreateForm(TfrmVisaoControlePneuDados, frmVisaoControlePneuDados);
      frmVisaoControlePneuDados.cdsDados.Append;
      frmVisaoControlePneuDados.ShowModal;  }
      Application.CreateForm(TfrmControlePneuKM, frmControlePneuKM);
      frmControlePneuKM.IdPneu := IdPneu;
      frmControlePneuKM.idObjeto := dmControlePneu.cdsObjetoIDCRMOBJETO.AsInteger;
      frmControlePneuKM.ShowModal;
    end;

    if (controleKM) then
    begin
      PosicaoAntiga := dmControlePneu.CampoInfoPneu('POSICAOOBJETO', IdPneu);

      if PosicaoAntiga = '' then
        PosicaoAntiga := '0';

      with dmControlePneu do
      begin
        if CampoInfoPneu('STATUS', IdPneu) = 'O' then
          AlimentaHistoricoPneu(IdPneu,
                                CampoInfoPneu('STATUS', IdPneu),
                                cdsObjetoPREFIXO.AsString + ' / ' + cdsObjetoDESCRICAO.AsString + ' / ' + cdsObjetoPLACA.AsString,
                                'B', 'BORRACHARIA',
                                StrToInt(CampoInfoPneu('KMACUMULADA', IdPneu)),
                                StrToInt(PosicaoAntiga),
                                0,
                                cdsObjetoIDCRMOBJETO.AsInteger,
                                0,
                                DataTroca)
        else
          AlimentaHistoricoPneu(IdPneu, CampoInfoPneu('STATUS', IdPneu), qAux.FieldByName('DESCRICAOSTATUS').AsString, 'B', 'BORRACHARIA', StrToInt(CampoInfoPneu('KMACUMULADA', IdPneu)), 0, 0, 0, 0, now);
      end;

      pExec('UPDATE CRMPNEU SET STATUS = ''B'', IDCRMOBJETO = NULL , POSICAOOBJETO = NULL WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMPNEU = ' + IntToStr(IdPneu));

      AtualizaPneus;

      CarregaLayout;

      qAux.Free;

      Application.MessageBox('Processo de envio para borracharia finalizado!', 'CRMi', MB_ICONINFORMATION);
    end;
  end;
end;

procedure TfrmVisaoControlePneu.imgBorrachariaDragOver(Sender, Source: TObject;
  X, Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := True;
end;

procedure TfrmVisaoControlePneu.imgEstoqueDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var SQL : String;
    PosicaoAntiga : String;
    qAux : TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.Close;
  qAux.CommandText := ' SELECT CODCOLIGADA, IDCRMPNEU, STATUS,     '+
                      '       CASE NVL(STATUS, '''')               '+
                      '         WHEN ''E'' THEN ''ESTOQUE''        '+
                      '         WHEN ''S'' THEN ''SUCATA''         '+
                      '         WHEN ''R'' THEN ''RECAPAGEM''      '+
                      '         WHEN ''B'' THEN ''BORRACHARIA''    '+
                      '         WHEN ''O'' THEN ''EM OPERAÇÃO''    '+
                      '         ELSE ''NÃO DEFINIDO''              '+
                      '       END AS DESCRICAOSTATUS               '+
                      ' FROM CRMPNEU                               '+
                      ' WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
                      ' AND IDCRMPNEU ='+ intToStr(idPneu) ;
  qAux.Open;

 // dmControlePneu.cdsPneu.Locate('IDCRMPNEU', idPneu,[loCaseInsensitive, loPartialKey]);
  if not qAux.IsEmpty then
  begin
    //if dmControlePneu.cdsPneuSTATUS.AsString = 'E'  then
    if qAux.FieldByName('STATUS').AsString = 'E'  then
    begin
      Application.MessageBox('Pneu já em estoque!', 'CRMi', MB_ICONWARNING);
      Exit;
    end;

    if Application.MessageBox('Confirma o envio deste Pneu para o estoque?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin

      controleKM := true;

      if(qAux.FieldByName('STATUS').AsString = 'O') then
      begin
        controleKM := false;
        Application.CreateForm(TfrmControlePneuKM, frmControlePneuKM);
        frmControlePneuKM.IdPneu := IdPneu;
        frmControlePneuKM.idObjeto := dmControlePneu.cdsObjetoIDCRMOBJETO.AsInteger;
        frmControlePneuKM.ShowModal;
      end;

      if (controleKM) then
      begin
        PosicaoAntiga := dmControlePneu.CampoInfoPneu('POSICAOOBJETO', IdPneu);

        if PosicaoAntiga = '' then
          PosicaoAntiga := '0';

        SQL := 'UPDATE CRMPNEU SET STATUS = ''E'', IDCRMOBJETO = NULL , POSICAOOBJETO = NULL ';

        if qAux.FieldByName('STATUS').AsString = 'R' then
          SQL := SQL + ', NUMEROVIDAS = (NVL(NUMEROVIDAS, 0) + 1) ';

        SQL := SQL + ' WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMPNEU = ' + IntToStr(IdPneu);

        with dmControlePneu do
        begin
          if CampoInfoPneu('STATUS', IdPneu) = 'O' then
            AlimentaHistoricoPneu(IdPneu, CampoInfoPneu('STATUS', IdPneu), cdsObjetoPREFIXO.AsString + ' / ' + cdsObjetoDESCRICAO.AsString + ' / ' + cdsObjetoPLACA.AsString, 'E', 'ESTOQUE', StrToInt(CampoInfoPneu('KMACUMULADA', IdPneu)), StrToInt(PosicaoAntiga), 0, cdsObjetoIDCRMOBJETO.AsInteger, 0, DataTroca)
          else
            AlimentaHistoricoPneu(IdPneu, CampoInfoPneu('STATUS', IdPneu), qAux.FieldByName('DESCRICAOSTATUS').AsString, 'E', 'ESTOQUE', StrToInt(CampoInfoPneu('KMACUMULADA', IdPneu)), 0, 0, 0, 0, now);
        end;

        pExec(SQL);

        AtualizaPneus;

        CarregaLayout;

        qAux.Free;

        Application.MessageBox('Processo de envio para estoque finalizado!', 'CRMi', MB_ICONINFORMATION);
      end;
    end;
  end
  else
    Application.MessageBox('Pneu não localizado!', 'CRMi', MB_ICONWARNING);
end;

procedure TfrmVisaoControlePneu.imgEstoqueDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := True;
end;

procedure TfrmVisaoControlePneu.imgRecapagemDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var PosicaoAntiga : String;
    NumeroVidasAtual, IndicadorAtual, idTipoRecapagem : Integer;
    qAux : TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.Close;
  qAux.CommandText := ' SELECT CODCOLIGADA, IDCRMPNEU, STATUS,     '+
                      '       CASE NVL(STATUS, '''')               '+
                      '         WHEN ''E'' THEN ''ESTOQUE''        '+
                      '         WHEN ''S'' THEN ''SUCATA''         '+
                      '         WHEN ''R'' THEN ''RECAPAGEM''      '+
                      '         WHEN ''B'' THEN ''BORRACHARIA''    '+
                      '         WHEN ''O'' THEN ''EM OPERAÇÃO''    '+
                      '         ELSE ''NÃO DEFINIDO''              '+
                      '       END AS DESCRICAOSTATUS               '+
                      ' FROM CRMPNEU                               '+
                      ' WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
                      ' AND IDCRMPNEU ='+ intToStr(idPneu) ;
  qAux.Open;

//  dmControlePneu.cdsPneu.Locate('IDCRMPNEU', idPneu, [loCaseInsensitive, loPartialKey]);

  if qAux.FieldByName('STATUS').AsString = 'R'  then
  begin
    Application.MessageBox('Pneu já em recapagem!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if qAux.FieldByName('STATUS').AsString = 'S'  then
  begin
    Application.MessageBox('Pneu em sucata, não pode ser enviado para recapagem!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  //VERIFICAMOS O NÚMERO MÁXIMO DE RECAPAGENS PERMITIDA DE ACORDO COM PARAMETRO GERAL.
  if fNumeroRecapagensMaximo then
  begin
    Application.MessageBox('Pneu atingiu o número máximo de recapagens!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;


  if Application.MessageBox('Este processo encerra o ciclo de vida' + #13 +
                            'do Pneu, confirma o envio para recapagem?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    {DADOS DA RECAPAGEM  - CL 2016}
    Application.CreateForm(TfrmDadosRecapagem, frmDadosRecapagem);
    frmDadosRecapagem.ShowModal;
    if dmDadosRecapagem.cdsDadosIDTIPORECAPAGEM.AsInteger > 0 then
     idTipoRecapagem := dmDadosRecapagem.cdsDadosIDTIPORECAPAGEM.AsInteger
    else
    begin
      Application.MessageBox('Tipo de Recapagem não localizado!', 'CRMi', MB_ICONWARNING);
      Exit;
    end;
    FreeAndNil(dmDadosRecapagem);

    controleKM := true;

    if dmControlePneu.CampoInfoPneu('STATUS', IdPneu) = 'O' then
    begin
     controleKM := false;
     { Application.CreateForm(TfrmVisaoControlePneuDados, frmVisaoControlePneuDados);
      frmVisaoControlePneuDados.cdsDados.Append;
      frmVisaoControlePneuDados.ShowModal;}

      Application.CreateForm(TfrmControlePneuKM, frmControlePneuKM);
      frmControlePneuKM.IdPneu := IdPneu;
      frmControlePneuKM.idObjeto := dmControlePneu.cdsObjetoIDCRMOBJETO.AsInteger;
      frmControlePneuKM.ShowModal;
    end;

    if (controleKM) then
    begin
      PosicaoAntiga := dmControlePneu.CampoInfoPneu('POSICAOOBJETO', IdPneu);

      try
        NumeroVidasAtual := StrToInt(SQLExecuteRetornoString('SELECT NUMEROVIDAS FROM CRMPNEU WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDCRMPNEU = ' + IntToStr(IdPneu), 'NUMEROVIDAS'));
      except
        NumeroVidasAtual := -1;
      end;

      try
        IndicadorAtual := StrToInt(SQLExecuteRetornoString('SELECT KMACUMULADA FROM CRMPNEU WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDCRMPNEU = ' + IntToStr(IdPneu), 'KMACUMULADA'));
      except
        IndicadorAtual := -1;
      end;

      if PosicaoAntiga = '' then
        PosicaoAntiga := '0';

      with dmControlePneu do
      begin
        if CampoInfoPneu('STATUS', IdPneu) = 'O' then
        begin
          AlimentaHistoricoPneu(IdPneu,
                                CampoInfoPneu('STATUS', IdPneu),
                                cdsObjetoPREFIXO.AsString + ' / ' + cdsObjetoDESCRICAO.AsString + ' / ' + cdsObjetoPLACA.AsString,
                                'R',
                                'RECAPAGEM',
                                StrToInt(CampoInfoPneu('KMACUMULADA', IdPneu)),
                                StrToInt(PosicaoAntiga),
                                0,
                                cdsObjetoIDCRMOBJETO.AsInteger,
                                0,
                                DataTroca,
                                idTipoRecapagem);

          AlimentaHistoricoVidaPneu(IdPneu, NumeroVidasAtual, IndicadorAtual, cdsObjetoCODUNDPNEU.AsString, fGetNomeUsuario,
                                  DataTroca, idTipoRecapagem);

        end
        else
        begin
          if CampoInfoPneu('STATUS', IdPneu) = 'E' then
            DataTroca := now;

          AlimentaHistoricoPneu(IdPneu, CampoInfoPneu('STATUS', IdPneu), qAux.FieldByName('DESCRICAOSTATUS').AsString, 'R',
                                'RECAPAGEM', StrToInt(CampoInfoPneu('KMACUMULADA', IdPneu)), 0, 0, 0, 0, now, idTipoRecapagem);


          AlimentaHistoricoVidaPneu(IdPneu, NumeroVidasAtual, IndicadorAtual, cdsObjetoCODUNDPNEU.AsString, fGetNomeUsuario,
                                  Now, idTipoRecapagem);
        end;

      end;

      pExec('UPDATE CRMPNEU SET STATUS = ''R'', KMACUMULADA = 0, NUMEROVIDAS = NUMEROVIDAS + 1, IDCRMOBJETO = NULL , POSICAOOBJETO = NULL WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMPNEU = ' + IntToStr(IdPneu));

      AtualizaPneus;

      CarregaLayout;

      qAux.Free;

      Application.MessageBox('Processo de envio para recapagem finalizado!', 'CRMi', MB_ICONINFORMATION);
    end;
  end;
end;

procedure TfrmVisaoControlePneu.imgRecapagemDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := True;
end;

procedure TfrmVisaoControlePneu.imgSucataDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  PosicaoAntiga : String;
  qAux : TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.Close;
  qAux.CommandText := ' SELECT CODCOLIGADA, IDCRMPNEU, STATUS,     '+
                      '       CASE NVL(STATUS, '''')               '+
                      '         WHEN ''E'' THEN ''ESTOQUE''        '+
                      '         WHEN ''S'' THEN ''SUCATA''         '+
                      '         WHEN ''R'' THEN ''RECAPAGEM''      '+
                      '         WHEN ''B'' THEN ''BORRACHARIA''    '+
                      '         WHEN ''O'' THEN ''EM OPERAÇÃO''    '+
                      '         ELSE ''NÃO DEFINIDO''              '+
                      '       END AS DESCRICAOSTATUS               '+
                      ' FROM CRMPNEU                               '+
                      ' WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
                      ' AND IDCRMPNEU ='+ intToStr(idPneu) ;
  qAux.Open;

  //dmControlePneu.cdsPneu.Locate('IDCRMPNEU', idPneu, [loCaseInsensitive, loPartialKey]);
  if qAux.FieldByName('STATUS').AsString = 'S'  then
  begin
    Application.MessageBox('Pneu já em sucata!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if Application.MessageBox('Confirma o envio deste Pneu para a sucata?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    controleKM := true;
    if dmControlePneu.CampoInfoPneu('STATUS', IdPneu) = 'O' then
    begin
      controleKM := false;
     { Application.CreateForm(TfrmVisaoControlePneuDados, frmVisaoControlePneuDados);
      frmVisaoControlePneuDados.cdsDados.Append;
      frmVisaoControlePneuDados.ShowModal;}
      Application.CreateForm(TfrmControlePneuKM, frmControlePneuKM);
      frmControlePneuKM.IdPneu := IdPneu;
      frmControlePneuKM.idObjeto := dmControlePneu.cdsObjetoIDCRMOBJETO.AsInteger;
      frmControlePneuKM.ShowModal;
    end;

    if (controleKM) then
    begin
      PosicaoAntiga := dmControlePneu.CampoInfoPneu('POSICAOOBJETO', IdPneu);

      if PosicaoAntiga = '' then
        PosicaoAntiga := '0';

      with dmControlePneu do
      begin
        if CampoInfoPneu('STATUS', IdPneu) = 'O' then
          AlimentaHistoricoPneu(IdPneu,
                                CampoInfoPneu('STATUS', IdPneu),
                                cdsObjetoPREFIXO.AsString + ' / ' + cdsObjetoDESCRICAO.AsString + ' / ' + cdsObjetoPLACA.AsString,
                                'S',
                                'SUCATA',
                                StrToInt(CampoInfoPneu('KMACUMULADA', IdPneu)),
                                StrToInt(PosicaoAntiga),
                                0,
                                cdsObjetoIDCRMOBJETO.AsInteger,
                                0,
                                DataTroca)
        else
          AlimentaHistoricoPneu(IdPneu,
                                CampoInfoPneu('STATUS', IdPneu),
                                qAux.FieldByName('DESCRICAOSTATUS').AsString,
                                'S',
                                'SUCATA',
                                StrToInt(CampoInfoPneu('KMACUMULADA', IdPneu)),
                                0,
                                0,
                                0,
                                0,
                                now);
      end;

      pExec('UPDATE CRMPNEU SET STATUS = ''S'', IDCRMOBJETO = NULL , POSICAOOBJETO = NULL WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMPNEU = ' + IntToStr(IdPneu));

      AtualizaPneus;

      CarregaLayout;

      qAux.Free;

      Application.MessageBox('Processo de envio para sucata finalizado!', 'CRMi', MB_ICONINFORMATION);
    end;
  end;
end;

procedure TfrmVisaoControlePneu.imgSucataDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := True;
end;

procedure TfrmVisaoControlePneu.JvXPButton1Click(Sender: TObject);
begin
  frmVisaoControlePneu.Close;
end;

procedure TfrmVisaoControlePneu.LimpaLayout;
var i : Integer;
begin
  for i := 0 to High(QtdEixosAtribuidos) do
    QtdEixosAtribuidos[i].Destroy;

  for i := 1 to 50 do
    if PneusCriados[i] <> Nil then
    begin
      PneusCriados[i].Destroy;
      PneusCriados[i] := Nil;
    end;
end;

procedure TfrmVisaoControlePneu.LocalizarObjeto1Click(Sender: TObject);
begin
  if dmControlePneu.cdsPneu.IsEmpty  then
    Exit;

  with dmControlePneu do
  begin
    if cdsPneuIDCRMOBJETO.AsInteger = 0 then
    begin
      if cdsPneuSTATUS.AsString = 'E' then
        Application.MessageBox('Pneu em estoque!', 'CRMi', MB_ICONINFORMATION)
      else if cdsPneuSTATUS.AsString = 'R' then
        Application.MessageBox('Pneu em recapagem!', 'CRMi', MB_ICONINFORMATION)
      else if cdsPneuSTATUS.AsString = 'B' then
        Application.MessageBox('Pneu em borracharia!', 'CRMi', MB_ICONINFORMATION)
      else if cdsPneuSTATUS.AsString = 'S' then
        Application.MessageBox('Pneu em sucata!', 'CRMi', MB_ICONINFORMATION);

      Exit;
    end;

    AtualizaObjetos;

    if (cdsObjeto.Locate('IDCRMOBJETO', cdsPneuIDCRMOBJETO.AsInteger, [])) then
    begin
      LocalizandoPosicao := cdsPneuPOSICAOOBJETO.AsInteger;
      CarregaLayout;
      LocalizandoPosicao := 0;

      Application.MessageBox('Objeto localizado com sucesso!', 'CRMi', MB_ICONINFORMATION);
    end
    else
    begin
      CarregaLayoutVazio := True;
      CarregaLayout;
      CarregaLayoutVazio := False;

      Application.MessageBox('Objeto não localizado!', 'CRMi', MB_ICONWARNING);
    end;
  end;
end;

procedure TfrmVisaoControlePneu.pFiltrar;
begin
    if frmSelecionaFiltro = nil then
      Application.CreateForm(TfrmSelecionaFiltro,frmSelecionaFiltro);
    NomeForm :=  TForm(Self).Name;
    frmSelecionaFiltro.cdsPad := cdsPad;
    frmSelecionaFiltro.Tabela := Tabela;
    frmSelecionaFiltro.SQLPad := SQLPad;
    frmSelecionaFiltro.ScriptPad := ScriptPad;
    dmFiltros.cdsFiltro.Close;
    dmFiltros.sqlFiltro.Params[0].Value := fGetColigada;
    dmFiltros.sqlFiltro.Params[1].Value := NomeForm;
    dmFiltros.sqlFiltro.Params[2].Value := fGetUsuario;
    dmFiltros.cdsFiltro.Open;
    if not dmFiltros.cdsFiltro.IsEmpty then
      dmFiltros.cdsFiltro.Locate('ID',dmFiltros.cdsFiltroULTIMOID.AsInteger,[]);
    dmFiltros.NomeForm := NomeForm;
    frmSelecionaFiltro.ShowModal;
    if dmFiltros.Fechou then
    begin
      FreeAndNil(dmFiltros);
      PostMessage(TForm(Self).Handle, WM_CLOSE, 0, 0);
      Abort;
    end;
    ScriptFiltro := SQLPad.CommandText;
    FreeAndNil(dmFiltros);
    btnAtualizarClick(nil);
end;

procedure TfrmVisaoControlePneu.pgcPrincipalChange(Sender: TObject);
begin
  if not (Sender = pgcPrincipal) then
    exit;

  if pgcPrincipal.ActivePageIndex = 0 then
  begin
    cdsPad := dmControlePneu.cdsPneu;
    sqlPad := dmControlePneu.sqlPneu;
    Tabela := 'CRMPNEU';
  end
  else
  begin
    cdsPad := dmControlePneu.cdsObjeto;
    sqlPad := dmControlePneu.sqlObjeto;
    Tabela := 'CRMOBJETO';
  end;

  CarregaFiltros;

  pRegistros;
end;

procedure TfrmVisaoControlePneu.pRegistros;
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    StatusBar1.Panels.Items[0].Text := 'Registros: '+
                                       IntToStr(cxGrid1DBTableView1.DataController.DataSet.RecNo)+'/'+
                                       IntToStr(cxGrid1DBTableView1.DataController.DataSet.RecordCount)
  else
    StatusBar1.Panels.Items[0].Text := 'Registros: '+
                                       IntToStr(cxGridDBTableView1.DataController.DataSet.RecNo)+'/'+
                                       IntToStr(cxGridDBTableView1.DataController.DataSet.RecordCount)
end;

function TfrmVisaoControlePneu.RetornaIdEixo: Integer;
begin
  with dmPrincipal do
  begin
    sqlAux2.Close;
    sqlAux2.CommandText := ' SELECT * FROM CRMEIXO ' +
                           ' WHERE IDCRMEIXO IN (SELECT B.IDCRMEIXO FROM CRMOBJETO A, CRMMODELOOBJETO B ' +
                           '                                       WHERE ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) ' +
                           '                                         AND A.IDCRMMODELOOBJETO = B.IDCRMMODELOOBJETO ';

    if CarregaLayoutVazio then
      sqlAux2.CommandText := sqlAux2.CommandText + ' AND IDCRMOBJETO = -1 '
    else if (pgcPrincipal.ActivePageIndex = 0) and (dmControlePneu.cdsPneuIDCRMOBJETO.AsInteger <> 0) then
      sqlAux2.CommandText := sqlAux2.CommandText + ' AND IDCRMOBJETO = ' + IntToStr(dmControlePneu.cdsPneuIDCRMOBJETO.AsInteger) + ' AND A.CODCOLIGADA = ' + IntToStr(dmControlePneu.cdsPneuCODCOLIGADA.AsInteger) +')'
    else
      sqlAux2.CommandText := sqlAux2.CommandText + ' AND IDCRMOBJETO = ' + IntToStr(dmControlePneu.cdsObjetoIDCRMOBJETO.AsInteger) + ' AND A.CODCOLIGADA = ' + IntToStr(dmControlePneu.cdsObjetoCODCOLIGADA.AsInteger) +')';

    sqlAux2.Open;


    Result := sqlAux2.FieldByName('IDCRMEIXO').AsInteger;
  end;
end;

procedure TfrmVisaoControlePneu.ShapePneuDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  PosicaoAntiga : String;
  estepeAtivo : integer;
  sqlAux : TsqlQuery;
begin
  if IdPneu = 0 then
    IdPneu := dmControlePneu.cdsPneuIDCRMPNEU.AsInteger;

  if ((Sender as TShape).Brush.Color <> clWhite) and (IdPneu = dmControlePneu.cdsPneuIDCRMPNEU.AsInteger) and (dmControlePneu.cdsPneuSTATUS.AsString = 'O') then
  begin
    Application.MessageBox('Atenção, pneu já em operação!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if (Sender as TShape).Brush.Color <> clWhite then
  begin
    Application.MessageBox('Atenção, já existe pneu atribuído nesta posição!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if (dmControlePneu.CampoInfoPneu('STATUS', IdPneu) <> 'E') and (dmControlePneu.CampoInfoPneu('STATUS', IdPneu) <> 'O') then
  begin
    Application.MessageBox('Atenção, somente pneus em estoque ou em operação podem ser atribuídos!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if Application.MessageBox(PChar('Confirma a atribuição do pneu na posição ' + IntToStr((Sender as TShape).Tag) + '?'), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    PosicaoAntiga := dmControlePneu.CampoInfoPneu('POSICAOOBJETO', IdPneu);

    if PosicaoAntiga = '' then
      PosicaoAntiga := '0';

    Application.CreateForm(TfrmControlePneuKM, frmControlePneuKM);
    frmControlePneuKM.IdPneu := IdPneu;
    frmControlePneuKM.idObjeto := dmControlePneu.cdsObjetoIDCRMOBJETO.AsInteger;
    frmControlePneuKM.ShowModal;

    if (controleKM) then
    begin
      with dmControlePneu do
      begin
        if CampoInfoPneu('STATUS', IdPneu) = 'O' then
          AlimentaHistoricoPneu(IdPneu, CampoInfoPneu('STATUS', IdPneu), cdsObjetoPREFIXO.AsString + ' / ' + cdsObjetoDESCRICAO.AsString + ' / ' + cdsObjetoPLACA.AsString, 'O', cdsObjetoPREFIXO.AsString + ' / ' + cdsObjetoDESCRICAO.AsString + ' / ' + cdsObjetoPLACA.AsString, StrToInt(CampoInfoPneu('KMACUMULADA', IdPneu)), StrToInt(PosicaoAntiga), (Sender as TShape).Tag, cdsObjetoIDCRMOBJETO.AsInteger, cdsObjetoIDCRMOBJETO.AsInteger, dataTroca)
        else
          AlimentaHistoricoPneu(IdPneu, CampoInfoPneu('STATUS', IdPneu), cdsPneuDESCRICAOSTATUS.AsString, 'O', cdsObjetoPREFIXO.AsString + ' / ' + cdsObjetoDESCRICAO.AsString + ' / ' + cdsObjetoPLACA.AsString, StrToInt(CampoInfoPneu('KMACUMULADA', IdPneu)), 0, (Sender as TShape).Tag, 0, cdsObjetoIDCRMOBJETO.AsInteger, dataTroca);
      end;
 
      pExec('UPDATE CRMPNEU SET STATUS = ''O'', IDCRMOBJETO = ' + IntToStr(dmControlePneu.cdsObjetoIDCRMOBJETO.AsInteger) +
                 ', POSICAOOBJETO = ' + IntToStr((Sender as TShape).Tag) +
                 ' WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMPNEU = ' + IntToStr(IdPneu));

      //ATUALIZA STATUS DE ESTEPE
      if (Sender as TShape).Shape = stCircle then
        estepeAtivo := 1
      else
        estepeAtivo := 0;

      pExec(' UPDATE CRMPNEU SET ESTEPEATIVO = '+ IntToStr(estepeAtivo) +
            ' WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) '+
            ' AND IDCRMPNEU = ' + IntToStr(IdPneu));

      AtualizaPneus;

      CarregaLayout;

      Application.MessageBox('Processo de atribuição finalizado!', 'CRMi', MB_ICONINFORMATION);
    end;
  end;
end;

procedure TfrmVisaoControlePneu.ShapePneuDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := True;
end;

procedure TfrmVisaoControlePneu.ShapePneuStartDrag(Sender: TObject;
  var DragObject: TDragObject);
begin
  with dmControlePneu do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT IDCRMPNEU FROM CRMPNEU WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0))' +
                           '   AND IDCRMOBJETO = ' + IntToStr(cdsObjetoIDCRMOBJETO.AsInteger) + ' AND POSICAOOBJETO = ' + IntToStr((Sender as TShape).Tag);
    sqlAux1.Open;

    IdPneu := sqlAux1.FieldByName('IDCRMPNEU').AsInteger
  end;
end;

procedure TfrmVisaoControlePneu.SpeedButton1Click(Sender: TObject);
begin
  CarregaLayout;
end;

end.
