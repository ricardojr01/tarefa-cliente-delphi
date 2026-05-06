unit TarefaModel;

interface

uses
  System.SysUtils, REST.Json.Types;

type
  TTarefaStatus = (tsPendente = 0, tsConcluida = 1, tsCancelada = 2);

  TTarefa = class
  private
    [JSONName('id')]
    FId: Integer;
    [JSONName('titulo')]
    FTitulo: string;
    [JSONName('descricao')]
    FDescricao: string;
    [JSONName('status')]
    FStatus: Integer;
    [JSONName('prioridade')]
    FPrioridade: Integer;
    [JSONName('data_criacao')]
    FDataCriacao: string;
  public
    property Id: Integer read FId write FId;
    property Titulo: string read FTitulo write FTitulo;
    property Descricao: string read FDescricao write FDescricao;
    property Status: Integer read FStatus write FStatus;
    property Prioridade: Integer read FPrioridade write FPrioridade;
    property DataCriacao: string read FDataCriacao write FDataCriacao;

    function StatusEnum: TTarefaStatus;
    procedure SetStatusEnum(AValue: TTarefaStatus);
    
    function DataCriacaoAsDateTime: TDateTime;
  end;

implementation

uses
  System.DateUtils;

{ TTarefa }

function TTarefa.DataCriacaoAsDateTime: TDateTime;
begin
  if FDataCriacao = '' then
    Exit(0);
  Result := ISO8601ToDate(FDataCriacao);
end;

function TTarefa.StatusEnum: TTarefaStatus;
begin
  Result := TTarefaStatus(FStatus);
end;

procedure TTarefa.SetStatusEnum(AValue: TTarefaStatus);
begin
  FStatus := Integer(AValue);
end;

end.
