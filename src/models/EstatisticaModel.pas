unit EstatisticaModel;

interface

uses
  REST.Json.Types;

type
  TEstatisticaTotal = class
  private
    [JSONName('total')]
    FTotal: Integer;
  public
    property Total: Integer read FTotal write FTotal;
  end;

  TEstatisticaMediaPrioridade = class
  private
    [JSONName('media_prioridade')]
    FMediaPrioridade: Double;
  public
    property MediaPrioridade: Double read FMediaPrioridade write FMediaPrioridade;
  end;

  TEstatisticaConcluidas = class
  private
    [JSONName('concluidas_7dias')]
    FConcluidas7Dias: Integer;
  public
    property Concluidas7Dias: Integer read FConcluidas7Dias write FConcluidas7Dias;
  end;

implementation

end.
