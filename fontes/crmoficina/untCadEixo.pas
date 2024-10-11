unit untCadEixo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, JvExComCtrls,
  JvDBTreeView,
  Grids, DBGrids, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinscxPCPainter, Vcl.Mask, Vcl.Imaging.jpeg,
  Vcl.ImgList, dxImageSlider, Vcl.Buttons, DateUtils, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxPCdxBarPopupMenu, cxPC, cxNavigator;

type
  TfrmCadEixo = class(TfrmBaseCad)
    cxPageControl1: TcxPageControl;
    cxDados: TcxTabSheet;
    cxPosicoes: TcxTabSheet;
    btAvancaModelo: TJvXPButton;
    btExcluiEixo: TJvXPButton;
    btInsereEixo: TJvXPButton;
    btRecuaModelo: TJvXPButton;
    dbDESCRICAO: TDBEdit;
    dbID: TDBEdit;
    imgEixo: TImage;
    ImgFrente: TImage;
    ImgTag1: TImage;
    ImgTag10: TImage;
    ImgTag11: TImage;
    ImgTag12: TImage;
    ImgTag13: TImage;
    ImgTag2: TImage;
    ImgTag3: TImage;
    ImgTag4: TImage;
    ImgTag5: TImage;
    ImgTag6: TImage;
    ImgTag7: TImage;
    ImgTag8: TImage;
    ImgTag9: TImage;
    imgTraseira: TImage;
    Label6: TLabel;
    Label7: TLabel;
    lbDetalheEixo: TLabel;
    ScrollBox1: TScrollBox;
    btInserir: TJvXPButton;
    btEditar: TJvXPButton;
    btExcluir: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1POSICAO: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEditarClick(Sender: TObject);
    procedure btRecuaModeloClick(Sender: TObject);
    procedure btAvancaModeloClick(Sender: TObject);
    procedure btInsereEixoClick(Sender: TObject);
    procedure btExcluiEixoClick(Sender: TObject);
    procedure CarregaLayout;
    procedure LimpaLayout;
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btInserirClick(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
    procedure cxPosicoesShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    TagEixo, LeftAncoragem : Integer;
    QtdEixosAtribuidos : Array of TImage;
    TagsEixosAtribuidos : Array of Integer;
    FrenteCriada, CarregandoLayout : Boolean;
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    // --
    Function fValidaCampos: boolean; override;
    Function pGravar: boolean; override;
    procedure pCancelar; override;
    procedure CarregaImagemEixo;
    procedure SalvaLayout;

  end;

var
  frmCadEixo: TfrmCadEixo;

implementation

{$R *.dfm}

uses untPrincipal, udmEixo, udmPrincipal, untFuncoes, untCadEixoPosicao;

{ TfrmCadEixo }

procedure TfrmCadEixo.btAvancaModeloClick(Sender: TObject);
begin
  if dmEixo.cdsEixo.State = dsInsert then
    if not fValidaCampos  then
      Exit
    else
      btnConfirmarClick(Nil);

  if TagEixo = 13 then
    Exit;

  TagEixo := TagEixo + 1;
  CarregaImagemEixo;
end;

procedure TfrmCadEixo.btRecuaModeloClick(Sender: TObject);
begin
  if TagEixo = 1 then
    Exit;

  TagEixo := TagEixo - 1;
  CarregaImagemEixo;
end;

procedure TfrmCadEixo.btInsereEixoClick(Sender: TObject);
var ImgDinamica : TImage;
begin
  if dmEixo.cdsEixo.State <> dsBrowse then
  begin
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Abort;
  end
  else if not CarregandoLayout then
    dmEixo.cdsEixo.Edit;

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
    1 : ImgDinamica.Picture.Bitmap.Assign(ImgTag1.Picture.Bitmap);
    2 : ImgDinamica.Picture.Bitmap.Assign(ImgTag2.Picture.Bitmap);
    3 : ImgDinamica.Picture.Bitmap.Assign(ImgTag3.Picture.Bitmap);
    4 : ImgDinamica.Picture.Bitmap.Assign(ImgTag4.Picture.Bitmap);
    5 : ImgDinamica.Picture.Bitmap.Assign(ImgTag5.Picture.Bitmap);
    6 : ImgDinamica.Picture.Bitmap.Assign(ImgTag6.Picture.Bitmap);
    7 : ImgDinamica.Picture.Bitmap.Assign(ImgTag7.Picture.Bitmap);
    8 : ImgDinamica.Picture.Bitmap.Assign(ImgTag8.Picture.Bitmap);
    9 : ImgDinamica.Picture.Bitmap.Assign(ImgTag9.Picture.Bitmap);
    10 : ImgDinamica.Picture.Bitmap.Assign(ImgTag10.Picture.Bitmap);
    11 : ImgDinamica.Picture.Bitmap.Assign(ImgTag11.Picture.Bitmap);
    12 : ImgDinamica.Picture.Bitmap.Assign(ImgTag12.Picture.Bitmap);
    13 : ImgDinamica.Picture.Bitmap.Assign(ImgTag13.Picture.Bitmap);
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

procedure TfrmCadEixo.btInserirClick(Sender: TObject);
begin
  inherited;

  dmEixo.cdsEixoPosicao.Insert;

  if frmCadEixoPosicao <> nil then
    frmCadEixoPosicao.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadEixoPosicao, frmCadEixoPosicao);
    frmCadEixoPosicao.ShowModal;
  end;
end;

procedure TfrmCadEixo.btnAdicionarClick(Sender: TObject);
begin
  inherited;

  CarregaLayout;

  if dbDESCRICAO.CanFocus then
    dbDESCRICAO.SetFocus;
end;

procedure TfrmCadEixo.btnAnteriorClick(Sender: TObject);
begin
  inherited;

  CarregaLayout;
end;

procedure TfrmCadEixo.btnEditarClick(Sender: TObject);
begin
  inherited;

  if dbDESCRICAO.CanFocus then
    dbDESCRICAO.SetFocus;

end;

procedure TfrmCadEixo.btnExcluirClick(Sender: TObject);
begin
  inherited;

  CarregaLayout;
end;

procedure TfrmCadEixo.btnPrimeiroClick(Sender: TObject);
begin
  inherited;

  CarregaLayout;
end;

procedure TfrmCadEixo.btnProximoClick(Sender: TObject);
begin
  inherited;

  CarregaLayout;
end;

procedure TfrmCadEixo.btnUltimoClick(Sender: TObject);
begin
  inherited;

  CarregaLayout;
end;

procedure TfrmCadEixo.CarregaImagemEixo;
var Image: TStream;
begin
  ImgTag1.Left := 14;
  ImgTag1.Top := 130;
  ImgTag1.Visible := False;

  ImgTag2.Left := 14;
  ImgTag2.Top := 130;
  ImgTag2.Visible := False;

  ImgTag3.Left := 14;
  ImgTag3.Top := 130;
  ImgTag3.Visible := False;

  ImgTag4.Left := 14;
  ImgTag4.Top := 130;
  ImgTag4.Visible := False;

  ImgTag5.Left := 14;
  ImgTag5.Top := 130;
  ImgTag5.Visible := False;

  ImgTag6.Left := 14;
  ImgTag6.Top := 130;
  ImgTag6.Visible := False;

  ImgTag7.Left := 14;
  ImgTag7.Top := 130;
  ImgTag7.Visible := False;

  ImgTag8.Left := 14;
  ImgTag8.Top := 130;
  ImgTag8.Visible := False;

  ImgTag9.Left := 14;
  ImgTag9.Top := 130;
  ImgTag9.Visible := False;

  ImgTag10.Left := 14;
  ImgTag10.Top := 130;
  ImgTag10.Visible := False;

  ImgTag11.Left := 14;
  ImgTag11.Top := 130;
  ImgTag11.Visible := False;

  ImgTag12.Left := 14;
  ImgTag12.Top := 130;
  ImgTag12.Visible := False;

  ImgTag13.Left := 14;
  ImgTag13.Top := 130;
  ImgTag13.Visible := False;

  case TagEixo of
    1 :
      begin
        ImgTag1.Visible := True;
        lbDetalheEixo.Caption := '4 Pneus Livre';
      end;
    2 :
      begin
        ImgTag2.Visible := True;
        lbDetalheEixo.Caption := '4 Pneus Tração';
      end;
    3 :
      begin
        ImgTag3.Visible := True;
        lbDetalheEixo.Caption := '4 Pneus Suspenso';
      end;
    4 :
      begin
        ImgTag4.Visible := True;
        lbDetalheEixo.Caption := '2 Pneus Livre';
      end;
    5 :
      begin
        ImgTag5.Visible := True;
        lbDetalheEixo.Caption := '2 Pneus Tração';
      end;
    6 :
      begin
        ImgTag6.Visible := True;
        lbDetalheEixo.Caption := '2 Pneus Suspenso';
      end;
    7 :
      begin
        ImgTag7.Visible := True;
        lbDetalheEixo.Caption := '2 Pneus Direcional';
      end;
    8 :
      begin
        ImgTag8.Visible := True;
        lbDetalheEixo.Caption := '2 Pneus Direc/Tração';
      end;
    9 :
      begin
          ImgTag9.Visible := True;
          lbDetalheEixo.Caption := 'Estepe';
      end;
    10 :
      begin
        ImgTag10.Visible := True;
        lbDetalheEixo.Caption := '5ª Roda';
      end;
    11 :
      begin
        ImgTag11.Visible := True;
        lbDetalheEixo.Caption := 'Engate';
      end;
    12 :
      begin
        ImgTag12.Visible := True;
        lbDetalheEixo.Caption := 'Chassis';
      end;
    13 :
      begin
        ImgTag13.Visible := True;
        lbDetalheEixo.Caption := 'Articulação';
      end;
  end;

  imgEixo.Refresh;
  Application.ProcessMessages;
end;

procedure TfrmCadEixo.CarregaLayout;
begin
  CarregandoLayout := True;

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT * FROM CRMEIXOITEM WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
                           '    AND TAG NOT IN (0, 100) ' +
                           '    AND IDCRMEIXO = ' + IntToStr(dmEixo.cdsEixoIDCRMEIXO.AsInteger) + ' ORDER BY IDCRMEIXOITEM ';
    sqlAux1.Open;

    LimpaLayout;

    TagEixo := 1;
    CarregaImagemEixo;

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
  CarregaImagemEixo;
  CarregandoLayout := False;
end;

procedure TfrmCadEixo.cxPosicoesShow(Sender: TObject);
begin
  inherited;
  with dmEixo do
  begin
    cdsEixoPosicao.Close;
    sqlEixoPosicao.Params[0].AsInteger := cdsEixoCODCOLIGADA.AsInteger;
    sqlEixoPosicao.Params[1].AsInteger := cdsEixoIDCRMEIXO.AsInteger;
    cdsEixoPosicao.Open;
  end;
end;

procedure TfrmCadEixo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  frmCadEixo := nil;
end;

procedure TfrmCadEixo.FormCreate(Sender: TObject);
begin
  inherited;

  CarregandoLayout := False;

  TagEixo := 1;
  LeftAncoragem := 10;

  SetLength(QtdEixosAtribuidos, 0);
  SetLength(TagsEixosAtribuidos, 0);

  FrenteCriada := False;

  cdsPad := dmEixo.cdsEixo;
end;

procedure TfrmCadEixo.FormShow(Sender: TObject);
begin
  inherited;

  pRegistros;

  CarregaImagemEixo;
  CarregaLayout;

  if dbDESCRICAO.CanFocus then
    dbDESCRICAO.SetFocus;

end;

function TfrmCadEixo.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if Trim(dbDESCRICAO.Text) = '' then
    Erro := Erro + 'Descrição' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadEixo.LimpaLayout;
var i : Integer;
begin
  for i := 0 to High(QtdEixosAtribuidos) do
    QtdEixosAtribuidos[i].Destroy;
end;

procedure TfrmCadEixo.btEditarClick(Sender: TObject);
begin
  inherited;

  if (dmEixo.cdsEixoPosicao.IsEmpty) then
    Exit;

  if not (dmEixo.cdsEixoPosicao.State in [dsInsert, dsEdit]) then
    dmEixo.cdsEixoPosicao.Edit;

  if frmCadEixoPosicao <> nil then
    frmCadEixoPosicao.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadEixoPosicao, frmCadEixoPosicao);
    frmCadEixoPosicao.ShowModal;
  end;

  if dmEixo.cdsEixoPosicao.State <> dsBrowse then
    dmEixo.cdsEixoPosicao.Cancel;

end;

procedure TfrmCadEixo.btExcluiEixoClick(Sender: TObject);
begin
  if Length(QtdEixosAtribuidos) = 0 then
    Exit;

  if (not CarregandoLayout) and (dmEixo.cdsEixo.State = dsBrowse) then
    dmEixo.cdsEixo.Edit;

  if FrenteCriada then
  begin
    QtdEixosAtribuidos[Length(QtdEixosAtribuidos) - 1].Destroy;

    SetLength(QtdEixosAtribuidos, Length(QtdEixosAtribuidos) - 1);
    SetLength(TagsEixosAtribuidos, Length(TagsEixosAtribuidos) - 1);

    LeftAncoragem := LeftAncoragem - 40;
    FrenteCriada := False;
  end;

  QtdEixosAtribuidos[Length(QtdEixosAtribuidos) - 1].Destroy;

  SetLength(QtdEixosAtribuidos, Length(QtdEixosAtribuidos) - 1);
  SetLength(TagsEixosAtribuidos, Length(TagsEixosAtribuidos) - 1);

  LeftAncoragem := LeftAncoragem - 59;

  if Length(QtdEixosAtribuidos) = 1 then
  begin
    QtdEixosAtribuidos[Length(QtdEixosAtribuidos) - 1].Destroy;

    SetLength(QtdEixosAtribuidos, Length(QtdEixosAtribuidos) - 1);
    SetLength(TagsEixosAtribuidos, Length(TagsEixosAtribuidos) - 1);

    LeftAncoragem := LeftAncoragem - 59;
  end;
end;

procedure TfrmCadEixo.btExcluirClick(Sender: TObject);
var
  txt :string;
begin
  inherited;


  if (dmEixo.cdsEixoPosicao.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmEixo.cdsEixoPosicao do
  begin
    try
      txt := ' DELETE FROM CRMEIXOPOSICAO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMEIXO = ' + dmEixo.cdsEixoPosicaoIDCRMEIXO.AsString;
      pExec(txt);

      dmEixo.dtsEixoDataChange(Nil, Nil);
    except
    end;
  end;

end;

procedure TfrmCadEixo.pCancelar;
begin
  inherited;

  with dmEixo.cdsEixo do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadEixo.pEditar;
begin
  inherited;

  with dmEixo.cdsEixo do
    if (FieldByName('IDCRMEIXO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadEixo.pExcluir;
var
  txt: string;
begin
  inherited;

  with dmEixo.cdsEixo do
    if (FieldByName('IDCRMEIXO').AsInteger > 0) then
    begin
      Try
       txt := ' DELETE FROM CRMEIXOITEM ' +
              '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
              '    AND IDCRMEIXO = ' + dmEixo.cdsEixoIDCRMEIXO.AsString;
       pExec(txt);

      txt := ' DELETE FROM CRMEIXO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMEIXO = ' + dmEixo.cdsEixoIDCRMEIXO.AsString;

       pExec(txt);

        btnAtualizarClick(Nil);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadEixo.pGravar: boolean;
begin
  result := false;
  with dmEixo.cdsEixo do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadEixo.pNovo;
begin
  inherited;

  with dmEixo.cdsEixo do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadEixo.pRefresh;
var
  chv: Integer;
begin
  inherited;

  with dmEixo.cdsEixo do
  begin
    chv := FieldByName('IDCRMEIXO').AsInteger;
    Close;
    Open;
    Locate('IDCRMEIXO', chv, []);
  end;
end;

procedure TfrmCadEixo.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A02502.Enabled;
  btnEditar.Enabled := frmprincipal.A02503.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actEixo.Enabled;
  btnExcluir.Enabled := frmprincipal.A02504.Enabled;
  btnConfirmar.Enabled := frmprincipal.A02501.Enabled;
end;

procedure TfrmCadEixo.SalvaLayout;
var i : Integer;
begin
  with dmPrincipal do
  begin
    //SQLExecute(' DELETE FROM CRMEIXOITEM WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMEIXO = ' + IntToStr(dmEixo.cdsEixoIDCRMEIXO.AsInteger));
    pExec(' DELETE FROM CRMEIXOITEM WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) AND IDCRMEIXO = ' + IntToStr(dmEixo.cdsEixoIDCRMEIXO.AsInteger));

    for i := 0 to High(QtdEixosAtribuidos) do
    begin
      pExec(' INSERT INTO CRMEIXOITEM(CODCOLIGADA, ' +
                 '                         IDCRMEIXOITEM, ' +
                 '                         IDCRMEIXO, ' +
                 '                         TAG, ' +
                 '                         DESCRICAO, ' +
                 '                         DATACRIACAO, ' +
                 '                         USUARIOCRIACAO, ' +
                 '                         DATAALTERACAO, ' +
                 '                         USUARIOALTERACAO) ' +
                 '                  VALUES(0 ' + ', ' +
                                           IntToStr(GeraCodigo('IDCRMEIXOITEM')) + ', ' +
                                           IntToStr(dmEixo.cdsEixoIDCRMEIXO.AsInteger) + ', ' +
                                           IntToStr(TagsEixosAtribuidos[i]) + ', ' +
                                           'NULL' + ', ' +
                                           'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                           QuotedStr(fGetNomeUsuario) + ', ' +
                                           'To_Date(' + QuotedStr(FormatDateTime('DD/MM/YYYY HH:MM:SS',Now)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
                                           QuotedStr(fGetNomeUsuario) + ')')
    end;
  end;
end;

end.
