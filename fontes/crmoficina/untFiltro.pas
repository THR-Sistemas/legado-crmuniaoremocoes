unit untFiltro;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters,cxFilterControl, cxDBFilterControl, Vcl.StdCtrls,
  Vcl.Buttons, cxCalendar, cxTextEdit, dxGDIPlusClasses, JvExControls, JvXPCore,
  JvXPButtons, SqlExpr, DBClient, Vcl.ExtCtrls,DB, dxSkiniMaginary, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinValentine,
  dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmFiltro = class(TfrmBase)
    cxDBFilterControl1: TcxDBFilterControl;
    Panel1: TPanel;
    btnSalvar: TJvXPButton;
    btnTodos: TJvXPButton;
    btnOK: TJvXPButton;
    procedure btnSalvarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnTodosClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Tabela :String;
  end;

var
  frmFiltro: TfrmFiltro;

implementation
uses udmUsuarios,untFuncoes,udmFiltros;

{$R *.dfm}

procedure TfrmFiltro.btnFecharClick(Sender: TObject);
begin
  inherited;
  self.close;
end;

procedure TfrmFiltro.btnOKClick(Sender: TObject);
begin
  inherited;
  btnSalvarClick(nil);
  self.Close;
end;

procedure TfrmFiltro.btnSalvarClick(Sender: TObject);

  function FormataCamposData(filtro : String) : String;
  var
    i, posIni, tamanho : integer;
    valor, NomeCampo : String;
  begin

    for I := 0 to Pred(cxDBFilterControl1.DataSource.DataSet.FieldCount) do
    begin
      if cxDBFilterControl1.DataSource.DataSet.Fields[i] is  TSQLTimeStampField then
      begin
        NomeCampo := cxDBFilterControl1.DataSource.DataSet.Fields[i].FieldName;
        posIni := Pos(NomeCampo, filtro);
        tamanho := Length(NomeCampo) + 3;
        valor := Copy(filtro, posIni + tamanho, 12);

        filtro := StringReplace(filtro,
                                valor,
                                'TO_DATE('+ QuotedStr(valor) +' , '+ QuotedStr('YYYY-MM-DD')+')',
                                [rfReplaceAll, rfIgnoreCase]);


       { filtro := StringReplace(filtro, NomeCampo +' = ' + valor,
                                'TO_DATE(TO_CHAR( '+ NomeCampo +' ,''YYYY-MM-DD''),''YYYY-MM-DD'')= '
                                +' TO_DATE('+ valor +',''YYYY-MM-DD'')',
                                [rfReplaceAll, rfIgnoreCase])      }
      end;
    end;

    if filtro <> '' then
      result := filtro
    else
      result := '';
  end;

var
  MS :TMemoryStream;
  i, x : integer;
begin
  inherited;
  MS := TMemoryStream.Create;
  dmFiltros.cdsFiltro.Edit;
  frmfiltro.cxDBFilterControl1.SaveToStream(MS);
  MS.Position := 0;
 (dmFiltros.cdsFiltroLAYOUT as TBlobField).LoadFromStream(MS);
  MS.Free;

//  dmFiltros.cdsFiltroFILTROTXT.Value := FormataCamposData(cxDBFilterControl1.FilterText);
  dmFiltros.cdsFiltroFILTROTXT.Value := cxDBFilterControl1.FilterText;
  dmFiltros.cdsFiltro.Post;
end;

procedure TfrmFiltro.btnTodosClick(Sender: TObject);
begin
  inherited;
  self.close;
end;

procedure TfrmFiltro.FormShow(Sender: TObject);
var
  AStream: TMemoryStream;
begin
   inherited;
   if (dmFiltros.cdsFiltroLAYOUT.asstring <> '') then
   begin
      AStream := TMemoryStream.Create;
      try
        TBlobField(dmFiltros.cdsFiltroLAYOUT).SaveToStream(AStream);
        AStream.Position := 0;
        frmFiltro.cxDBFilterControl1.LoadFromStream(AStream);
      finally
        AStream.Free;
      end;
   end;
end;

end.
