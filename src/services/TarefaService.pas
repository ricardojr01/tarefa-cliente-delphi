unit TarefaService;

interface

uses
  System.SysUtils, System.Classes, REST.Client, REST.Types, System.JSON,
  REST.Json, System.Generics.Collections, TarefaModel, EstatisticaModel,
  REST.Authenticator.Basic;

type
  TTarefaService = class
  private
    FBaseURL: string;
    FClient: TRESTClient;
    FAuthenticator: THTTPBasicAuthenticator;
    FRequest: TRESTRequest;
    FResponse: TRESTResponse;
    procedure ConfigureRequest(const AResource: string; AMethod: TRESTRequestMethod);
  public
    constructor Create(const ABaseURL: string = 'http://localhost:9000');
    destructor Destroy; override;

    function ListarTarefas: TObjectList<TTarefa>;
    function ObterTarefa(AId: Integer): TTarefa;
    procedure AdicionarTarefa(ATarefa: TTarefa);
    procedure AtualizarStatus(AId: Integer; AStatus: Integer);
    procedure ExcluirTarefa(AId: Integer);

    function ObterTotalTarefas: Integer;
    function ObterMediaPrioridade: Double;
    function ObterConcluidas7Dias: Integer;
  end;

implementation

{ TTarefaService }

constructor TTarefaService.Create(const ABaseURL: string);
begin
  FBaseURL := ABaseURL;
  FClient := TRESTClient.Create(FBaseURL);
  
  FAuthenticator := THTTPBasicAuthenticator.Create('admin', 'admin123');
  FClient.Authenticator := FAuthenticator;

  FResponse := TRESTResponse.Create(nil);
  FRequest := TRESTRequest.Create(nil);
  FRequest.Client := FClient;
  FRequest.Response := FResponse;
  FClient.Accept := 'application/json, text/plain; q=0.9, text/html;q=0.8,';
  FClient.AcceptCharset := 'utf-8, *;q=0.8';
end;

destructor TTarefaService.Destroy;
begin
  FRequest.Free;
  FResponse.Free;
  FClient.Free;
  FAuthenticator.Free;
  inherited;
end;

procedure TTarefaService.ConfigureRequest(const AResource: string; AMethod: TRESTRequestMethod);
begin
  FRequest.Resource := AResource;
  FRequest.Method := AMethod;
  FRequest.ClearBody;
  FRequest.Params.Clear;
end;

function TTarefaService.ListarTarefas: TObjectList<TTarefa>;
var
  LJSONArray: TJSONArray;
  LItem: TJSONValue;
begin
  Result := TObjectList<TTarefa>.Create(True);
  ConfigureRequest('tarefas', rmGET);
  try
    FRequest.Execute;
    if FResponse.StatusCode = 200 then
    begin
      LJSONArray := TJSONObject.ParseJSONValue(FResponse.Content) as TJSONArray;
      if Assigned(LJSONArray) then
      begin
        try
          for LItem in LJSONArray do
            Result.Add(TJson.JsonToObject<TTarefa>(LItem.ToJSON));
        finally
          LJSONArray.Free;
        end;
      end;
    end;
  except
    Result.Free;
    raise;
  end;
end;

function TTarefaService.ObterTarefa(AId: Integer): TTarefa;
begin
  Result := nil;
  ConfigureRequest('tarefas/' + AId.ToString, rmGET);
  FRequest.Execute;
  if FResponse.StatusCode = 200 then
    Result := TJson.JsonToObject<TTarefa>(FResponse.Content);
end;

procedure TTarefaService.AdicionarTarefa(ATarefa: TTarefa);
begin
  ConfigureRequest('tarefas', rmPOST);
  FRequest.AddBody(TJson.ObjectToJsonString(ATarefa), ctAPPLICATION_JSON);
  FRequest.Execute;
  if not (FResponse.StatusCode in [200, 201]) then
    raise Exception.CreateFmt('Erro ao adicionar tarefa: %s', [FResponse.Content]);
end;

procedure TTarefaService.AtualizarStatus(AId: Integer; AStatus: Integer);
var
  LJSON: TJSONObject;
begin
  ConfigureRequest('tarefas/' + AId.ToString + '/status', rmPUT);
  LJSON := TJSONObject.Create;
  try
    LJSON.AddPair('status', TJSONNumber.Create(AStatus));
    FRequest.AddBody(LJSON.ToJSON, ctAPPLICATION_JSON);
    FRequest.Execute;
    if not (FResponse.StatusCode in [200, 204]) then
      raise Exception.CreateFmt('Erro ao atualizar status: %s', [FResponse.Content]);
  finally
    LJSON.Free;
  end;
end;

procedure TTarefaService.ExcluirTarefa(AId: Integer);
begin
  ConfigureRequest('tarefas/' + AId.ToString, rmDELETE);
  FRequest.Execute;
  if not (FResponse.StatusCode in [200, 204]) then
    raise Exception.CreateFmt('Erro ao excluir tarefa: %s', [FResponse.Content]);
end;

function TTarefaService.ObterTotalTarefas: Integer;
var
  LDTO: TEstatisticaTotal;
begin
  Result := 0;
  ConfigureRequest('tarefas/estatisticas/total', rmGET);
  FRequest.Execute;
  if FResponse.StatusCode = 200 then
  begin
    LDTO := TJson.JsonToObject<TEstatisticaTotal>(FResponse.Content);
    if Assigned(LDTO) then
    try
      Result := LDTO.Total;
    finally
      LDTO.Free;
    end;
  end;
end;

function TTarefaService.ObterMediaPrioridade: Double;
var
  LDTO: TEstatisticaMediaPrioridade;
begin
  Result := 0;
  ConfigureRequest('tarefas/estatisticas/mediaprioridade', rmGET);
  FRequest.Execute;
  if FResponse.StatusCode = 200 then
  begin
    LDTO := TJson.JsonToObject<TEstatisticaMediaPrioridade>(FResponse.Content);
    if Assigned(LDTO) then
    try
      Result := LDTO.MediaPrioridade;
    finally
      LDTO.Free;
    end;
  end;
end;

function TTarefaService.ObterConcluidas7Dias: Integer;
var
  LDTO: TEstatisticaConcluidas;
begin
  Result := 0;
  ConfigureRequest('tarefas/estatisticas/concluidas', rmGET);
  FRequest.Execute;
  if FResponse.StatusCode = 200 then
  begin
    LDTO := TJson.JsonToObject<TEstatisticaConcluidas>(FResponse.Content);
    if Assigned(LDTO) then
    try
      Result := LDTO.Concluidas7Dias;
    finally
      LDTO.Free;
    end;
  end;
end;

end.
