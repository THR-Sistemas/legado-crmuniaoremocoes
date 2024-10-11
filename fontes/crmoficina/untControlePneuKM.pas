unit untControlePneuKM;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxGDIPlusClasses, JvExControls, Data.DB, Data.SqlExpr,
  JvXPCore, JvXPButtons, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, Vcl.Mask,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Datasnap.DBClient, Vcl.ComCtrls,
  JvExComCtrls, JvDateTimePicker, JvDBDateTimePicker;

type
  TfrmControlePneuKM = class(TForm)
    pFundo: TPanel;
    pMenu: TPanel;
    btnCancelar: TJvXPButton;
    btnConfirmar: TJvXPButton;
    pnlTopo: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    lblHorimetro: TLabel;
    edtHorimetroAtual: TDBEdit;
    cdsDados: TClientDataSet;
    cdsDadosKM: TFloatField;
    dtsDados: TDataSource;
    btnZerarHorimetro: TJvXPButton;
    dtDataProcesso: TJvDBDateTimePicker;
    cdsDadosDATA: TDateTimeField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnZerarHorimetroClick(Sender: TObject);
  private
    { Private declarations }
    kmpneu : double;
  public
    { Public declarations }
    IdPneu, IdObjeto : integer;
  end;

var
  frmControlePneuKM: TfrmControlePneuKM;

implementation

uses untFuncoes, untVisaoControlePneu;

{$R *.dfm}

procedure TfrmControlePneuKM.btnCancelarClick(Sender: TObject);
begin
  self.Close;
  frmVisaoControlePneu.controleKM := false;
end;

procedure TfrmControlePneuKM.btnConfirmarClick(Sender: TObject);
var
  sqlAux : TSQLQuery;
  diferenca : double;
begin
  if cdsDadosKM.AsFloat > 0 then
  begin
    if cdsDados.State in ([dsEdit, dsInsert]) then
      cdsDados.Post;

    if kmpneu > cdsDadosKM.AsFloat then
      Application.MessageBox(PChar('O indicador informado é menor que o indicador atual do objeto'), 'CRMi', MB_ICONWARNING)
    else
    begin
      diferenca := cdsDadosKM.AsFloat - kmpneu;

      if diferenca > 0 then
      begin

        pExec(' INSERT INTO CRMPNEUMANUAL (IDCRMPNEUMANUAL , CODCOLIGADA, '+
              ' IDCRMOBJETO, '+
              ' KMATUAL ) VALUES ( '+
              IntToStr(GeraCodigo('IDCRMPNEUMANUAL', fGetColigada))+', '+
              IntToStr(fGetColigada) +', '+
              IntToStr(IdObjeto) +', '+
              FloatToStr(cdsDadosKM.AsFloat) +')' );

        frmVisaoControlePneu.dataTroca := cdsDadosDATA.AsDateTime;
        frmVisaoControlePneu.controleKM := true;

        CriaQuery(sqlAux);
        sqlAux.CommandText := ' SELECT IDCRMPNEU '+
                              '  FROM CRMPNEU    '+
                              '  WHERE ESTEPEATIVO = 0 '+
                              '  AND STATUS = ''O'' '+
                              '  AND CODCOLIGADA ='+ intToStr(fGetColigada) +
                              '  AND IDCRMOBJETO ='+ IntToStr(IdObjeto);
        sqlAux.Open;
        if not sqlAux.IsEmpty then
        begin
          sqlAux.First;
          while not sqlAux.Eof do
          begin

            pExec(' INSERT INTO CRMPNEUINDICADOR (CODCOLIGADA, '+
              ' IDCRMPNEU, '+
              ' IDCRMPNEUINDICADOR, '+
              ' IDCRMIMPORTACAO, '+
              ' DATA, '+
              ' KM, MANUAL) VALUES (' +
              IntToStr(fGetColigada) +', '+
              sqlAux.FieldByName('IDCRMPNEU').AsString +', '+
              IntToStr(GeraCodigo('IDCRMPNEUINDICADOR', fGetColigada))+', '+
              intToStr(0) +', '+
              'To_Date('+QuotedStr(FormatDateTime('DD/MM/YYYY HH:NN:SS', cdsDadosDATA.AsDateTime)) + ',''DD/MM/YYYY HH24:MI:SS''), ' +
              FloatToStr(diferenca) +', 1)' );

              pExec(' UPDATE CRMPNEU SET KMACUMULADA = KMACUMULADA + '+ FloatToStr(diferenca) +
              ' WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
              ' AND IDCRMPNEU ='+ sqlAux.FieldByName('IDCRMPNEU').AsString );

            sqlAux.Next;
          end;
        end;
      end
      else
      begin
        frmVisaoControlePneu.dataTroca := cdsDadosDATA.AsDateTime;
        frmVisaoControlePneu.controleKM := true;
      end;

      self.Close;
    end;
  end
  else
    Application.MessageBox(PChar('Informe o horímetro atual do objeto.'), 'CRMi', MB_ICONWARNING);
end;

procedure TfrmControlePneuKM.btnZerarHorimetroClick(Sender: TObject);
begin
  if (Application.MessageBox('Deseja realmente zerar o horímetro do pneu selecionado ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes) then
  begin
    pExec(' DELETE FROM CRMPNEUINDICADOR '+
          ' WHERE CODCOLIGADA ='+ intToStr(fGetColigada) +
          ' AND IDCRMPNEU ='+ IntToStr(IdPneu) );
    self.Close;
  end;
end;

procedure TfrmControlePneuKM.FormActivate(Sender: TObject);
begin
  if edtHorimetroAtual.CanFocus then
    edtHorimetroAtual.SetFocus;
end;

procedure TfrmControlePneuKM.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  cdsDados.Close;
  frmControlePneuKM := nil;
  Action := caFree;
end;

procedure TfrmControlePneuKM.FormCreate(Sender: TObject);
begin
  cdsDados.CreateDataSet;
  cdsDados.Append;
end;

procedure TfrmControlePneuKM.FormShow(Sender: TObject);
var
  sqlAux : TSQLquery;
begin
  dtDataProcesso.DropDownDate := date;
  if not (cdsDados.State in [dsEdit, dsInsert]) then
    cdsDados.Append;

  CriaQuery(sqlAux);
  sqlAux.CommandText := ' SELECT MAX(KMATUAL) KM '+
                        ' FROM CRMPNEUMANUAL     '+
                        ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                        ' AND IDCRMOBJETO = '+ IntToStr(IdObjeto);
  sqlAux.Open;
  if not sqlAux.IsEmpty then
  begin
    kmpneu := sqlAux.FieldByName('KM').AsFloat;
    lblHorimetro.Caption := sqlAux.FieldByName('KM').AsString;
  end
  else
  begin
    kmpneu := 0;
    lblHorimetro.Caption := '0';
  end;
  sqlAux.Free;
end;

end.
