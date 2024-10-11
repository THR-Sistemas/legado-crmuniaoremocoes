unit untFastReportFuncoes;

interface

implementation

uses SysUtils, Classes, fs_iinterpreter, untFuncoes, Data.SqlExpr;
          // you can also add a reference to any other external library here

type
 TFunctions = class(TfsRTTIModule)
private
  function CallMethod(Instance: TObject; ClassType: TClass;
                      const MethodName: String; var Params: Variant): Variant;
public
  constructor Create(AScript: TfsScript); override;
end;


function MyFunc(): integer;
var
  sqlAux : TSQLQuery;
begin
  CriaQuery(sqlAux);
  sqlAux.CommandText := ' SELECT CODFILIAL '+
                        ' FROM CRMUSUARIO '+
                        ' WHERE IDCRMUSUARIO = '+ IntToStr(fGetUsuario);
  sqlAux.Open;
  if not sqlAux.IsEmpty then
  begin
    if sqlAux.FieldByName('CODFILIAL').AsInteger = 1 then
      result := 0
    else
      result := sqlAux.FieldByName('CODFILIAL').AsInteger;
  end;
  sqlAux.Free;
end;

procedure MyProc(s: String);
begin
// required logic
end;


{ TFunctions }

constructor TFunctions.Create;
begin
inherited Create(AScript);
  with AScript do
     AddMethod('function MyFunc(): integer', CallMethod,
              'My functions', ' MyFunc function always returns True');
end;

function TFunctions.CallMethod(Instance: TObject; ClassType: TClass;
                              const MethodName: String;
                              var Params: Variant): Variant;
begin
if MethodName = 'MYFUNC' then
   Result := MyFunc()
else if MethodName = 'MYPROC' then
   MyProc(Params[0]);
end;

initialization
 fsRTTIModules.Add(TFunctions);

end.
