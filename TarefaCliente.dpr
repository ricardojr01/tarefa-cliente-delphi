program TarefaCliente;

uses
  Vcl.Forms,
  ufrmMain in 'src\views\ufrmMain.pas' {frmMain},
  ufrmTarefaEdit in 'src\views\ufrmTarefaEdit.pas' {frmTarefaEdit},
  TarefaService in 'src\services\TarefaService.pas',
  EstatisticaModel in 'src\models\EstatisticaModel.pas',
  TarefaModel in 'src\models\TarefaModel.pas';

{$R *.res}

begin
  ReportMemoryLeaksOnShutdown := True;
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
