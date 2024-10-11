unit untVisaoAbastecimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  Vcl.ExtCtrls, cxImageComboBox, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  TfrmVisaoAbastecimento = class(TfrmBaseVisao)
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cxGrid1DBTableView1Column8: TcxGridDBColumn;
    cxGrid1DBTableView1Column9: TcxGridDBColumn;
    cxGrid1DBTableView1Column10: TcxGridDBColumn;
    cxGrid1DBTableView1Column11: TcxGridDBColumn;
    cxGrid1DBTableView1Column12: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Procedure pAbrirTela;
  end;

var
  frmVisaoAbastecimento: TfrmVisaoAbastecimento;

implementation

{$R *.dfm}

uses udmAbastecimento, untCadAbastecimento, untFuncoes, untPrincipal,
  udmPrincipal;

procedure TfrmVisaoAbastecimento.btnAdicionarClick(Sender: TObject);
begin
  if Trim(dmAbastecimento.CodUndControle) = '' then
  begin
    Application.MessageBox('Favor parametrizar a unidade de controle de pneus!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
end;

procedure TfrmVisaoAbastecimento.btnEditarClick(Sender: TObject);
begin
  if Trim(dmAbastecimento.CodUndControle) = '' then
  begin
    Application.MessageBox('Favor parametrizar a unidade de controle de pneus!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
end;

procedure TfrmVisaoAbastecimento.btnExcluirClick(Sender: TObject);
var IdObjeto, idAbastecimento,codColigada,codFilial,idPrd : Integer;
    codLoc:string;
    qtde:real;
begin
  if dmAbastecimento.cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger <> dmAbastecimento.UltimoAbastecimentoObjeto(dmAbastecimento.cdsAbastecimentoIDCRMOBJETO.AsInteger) then
  begin
    Application.MessageBox(PChar('Atenção, este Abastecimento não é o último do Objeto.'), 'CRMi', MB_ICONWARNING);
    exit;
  end;

  IdObjeto := dmAbastecimento.cdsAbastecimentoIDCRMOBJETO.AsInteger;

  inherited;

  idAbastecimento := dmAbastecimento.UltimoAbastecimentoObjeto(idObjeto);

  if idAbastecimento > 0 then
  begin
    with dmPrincipal do
    begin
      sqlAux2.Close;
      sqlAux2.CommandText := ' SELECT IDCRMINDICADORUSO1, POSICAOATUALINDICADORUSO1, ' +
                             '        IDCRMINDICADORUSO2, POSICAOATUALINDICADORUSO2, ' +
                             '        IDCRMINDICADORUSO3, POSICAOATUALINDICADORUSO3, ' +
                             '        IDCRMINDICADORUSO4, POSICAOATUALINDICADORUSO4, ' +
                             '        IDCRMINDICADORUSO5, POSICAOATUALINDICADORUSO5  ' +
                             ' FROM CRMABASTECIMENTO ' +
                             ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                             '   AND IDCRMABASTECIMENTO = ' + IntToStr(idAbastecimento);
      sqlAux2.Open;
      while not sqlAux1.Eof do
      begin
        if sqlAux2.FieldByName('IDCRMINDICADORUSO1').AsInteger > 0 then
          dmAbastecimento.AtualizaIndicadorObjeto(fGetColigada,
                                                  idObjeto,
                                                  sqlAux2.FieldByName('IDCRMINDICADORUSO1').AsInteger,
                                                  sqlAux2.FieldByName('POSICAOATUALINDICADORUSO1').AsFloat);
        if sqlAux2.FieldByName('IDCRMINDICADORUSO2').AsInteger > 0 then
          dmAbastecimento.AtualizaIndicadorObjeto(fGetColigada,
                                                  idObjeto,
                                                  sqlAux2.FieldByName('IDCRMINDICADORUSO2').AsInteger,
                                                  sqlAux2.FieldByName('POSICAOATUALINDICADORUSO2').AsFloat);
        if sqlAux2.FieldByName('IDCRMINDICADORUSO3').AsInteger > 0 then
          dmAbastecimento.AtualizaIndicadorObjeto(fGetColigada,
                                                  idObjeto,
                                                  sqlAux2.FieldByName('IDCRMINDICADORUSO3').AsInteger,
                                                  sqlAux2.FieldByName('POSICAOATUALINDICADORUSO3').AsFloat);
        if sqlAux2.FieldByName('IDCRMINDICADORUSO4').AsInteger > 0 then
          dmAbastecimento.AtualizaIndicadorObjeto(fGetColigada,
                                                  idObjeto,
                                                  sqlAux2.FieldByName('IDCRMINDICADORUSO4').AsInteger,
                                                  sqlAux2.FieldByName('POSICAOATUALINDICADORUSO4').AsFloat);
        if sqlAux2.FieldByName('IDCRMINDICADORUSO5').AsInteger > 0 then
          dmAbastecimento.AtualizaIndicadorObjeto(fGetColigada,
                                                  idObjeto,
                                                  sqlAux2.FieldByName('IDCRMINDICADORUSO5').AsInteger,
                                                  sqlAux2.FieldByName('POSICAOATUALINDICADORUSO5').AsFloat);
      end;
    end;
  end;
end;

procedure TfrmVisaoAbastecimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadAbastecimento <> nil then
    frmCadAbastecimento.Close;

  frmVisaoAbastecimento := nil;
  FreeAndNil(dmAbastecimento);
end;

procedure TfrmVisaoAbastecimento.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmAbastecimento, dmAbastecimento);
  cdsPad := dmAbastecimento.cdsAbastecimento;
  sqlPad := dmAbastecimento.sqlAbastecimento;
  Tabela := 'CRMABASTECIMENTO';
end;

procedure TfrmVisaoAbastecimento.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmAbastecimento.cdsAbastecimento.Open;
end;

procedure TfrmVisaoAbastecimento.pAbrirTela;
begin
  if frmCadAbastecimento <> nil then
    frmCadAbastecimento.Show
  else
  begin
    Application.CreateForm(TfrmCadAbastecimento, frmCadAbastecimento);
    frmCadAbastecimento.Show;
  end;
end;

procedure TfrmVisaoAbastecimento.pEditar;
begin
  inherited;

  if (dmAbastecimento.cdsAbastecimento.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmAbastecimento.cdsAbastecimento.State <> dsBrowse then
    frmCadAbastecimento.btnCancelarClick(self);

end;

procedure TfrmVisaoAbastecimento.pExcluir;
var
  txt,codLoc :string;
  codColigada,codFilial,idPrd : Integer;
  qtde:real;
begin
  inherited;
  with dmAbastecimento.cdsAbastecimento do
  begin
    Try

      codColigada := FieldByName('CODCOLIGADA').AsInteger;
      codFilial   := FieldByName('CODFILIAL').AsInteger;
      idPrd       := FieldByName('IDPRDCOMBUSTIVEL').AsInteger;
      codLoc      := FieldByName('CODLOC').AsString;
      qtde        := FieldByName('QUANTIDADE').AsFloat;

      txt := ' DELETE FROM CRMABASTECIMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMABASTECIMENTO = ' + dmAbastecimento.cdsAbastecimentoIDCRMABASTECIMENTO.AsString;
      pExec(txt);

      dmAbastecimento.estornoEstoque(codColigada,
                                     codFilial,
                                     idPrd,
                                     codLoc,
                                     qtde);

      //dmAbastecimento.AtualizaIndicadorPneuObjeto(dmAbastecimento.cdsAbastecimentoIDCRMOBJETO.AsInteger, (dmAbastecimento.cdsAbastecimentoINDICADORUSO.AsInteger * -1));

      dmAbastecimento.cdsAbastecimentoBeforeDelete(Nil);

      pExec(' DELETE FROM CRMABASTECIMENTOHISTORICO WHERE ((CODCOLIGADA = ' + IntToStr(fGetColigada) + ') OR (CODCOLIGADA = 0)) ' +
            '   AND IDCRMABASTECIMENTO = ' + IntToStr(dmAbastecimento.cdsAbastecimentoIDCRMABASTECIMENTO.AsInteger));

      btnAtualizarClick(Nil);

    Except
    End;
  end;
end;

procedure TfrmVisaoAbastecimento.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoAbastecimento.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmAbastecimento.cdsAbastecimento do
  begin
    if Active then
      chv := FieldByName('IDCRMABASTECIMENTO').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMABASTECIMENTO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoAbastecimento.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A10102.Enabled;
  btnEditar.Enabled := frmprincipal.A10103.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actAbastecimento.Enabled;
  btnExcluir.Enabled := frmprincipal.A10104.Enabled;
  Panel1.Enabled := frmprincipal.A10101.Enabled;
end;

end.
