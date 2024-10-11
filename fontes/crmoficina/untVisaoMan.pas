unit untVisaoMan;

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
  TfrmVisaoMan = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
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
  frmVisaoMan: TfrmVisaoMan;

implementation

{$R *.dfm}

uses udmMan, untCadMan, untFuncoes, untPrincipal;

procedure TfrmVisaoMan.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadMan <> nil then
    frmCadMan.Close;

  frmVisaoMan := nil;
  FreeAndNil(dmMan);
end;

procedure TfrmVisaoMan.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmMan, dmMan);
  cdsPad := dmMan.cdsMan;
  sqlPad := dmMan.sqlMan;
  Tabela := 'CRMMAN';
end;

procedure TfrmVisaoMan.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmMan.cdsMan.Open;
end;

procedure TfrmVisaoMan.pAbrirTela;
begin
  if frmCadMan <> nil then
    frmCadMan.Show
  else
  begin
    Application.CreateForm(TfrmCadMan, frmCadMan);
    frmCadMan.Show;
  end;
end;

procedure TfrmVisaoMan.pEditar;
begin
  inherited;

  if (dmMan.cdsMan.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmMan.cdsMan.State <> dsBrowse then
    frmCadMan.btnCancelarClick(self);
end;

procedure TfrmVisaoMan.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmMan.cdsMan do
  begin
    Try
      txt := ' DELETE FROM CRMMANOBJETO ' +
             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+
             '    AND IDCRMMAN = ' + QuotedStr(dmMan.cdsManIDCRMMAN.AsString);
      //
      pExec(txt);


      txt := ' DELETE FROM CRMMAN ' +
             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+
             '    AND IDCRMMAN = ' + QuotedStr(dmMan.cdsManIDCRMMAN.AsString);
      //
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
    
  end;
end;

procedure TfrmVisaoMan.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoMan.pRefresh;
var
  chv :String;
begin
  inherited;

  chv := '';

  with dmMan.cdsMan do
  begin
    if Active then
      chv := FieldByName('IDCRMMAN').AsString;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv <> '') then
      Locate('IDCRMMAN', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoMan.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A10702.Enabled;
  btnEditar.Enabled := frmprincipal.A10703.Enabled;
  btnExcluir.Enabled := frmprincipal.A10704.Enabled;
  Panel1.Enabled := frmprincipal.A10701.Enabled;
end;

end.
