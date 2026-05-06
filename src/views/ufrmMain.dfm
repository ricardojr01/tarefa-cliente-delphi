object frmMain: TfrmMain
  Left = 0
  Top = 0
  Caption = 'Gest'#227'o de Tarefas'
  ClientHeight = 500
  ClientWidth = 800
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 800
    Height = 120
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object pnlStats: TPanel
      Left = 0
      Top = 0
      Width = 800
      Height = 70
      Align = alTop
      BevelOuter = bvNone
      Padding.Left = 10
      Padding.Top = 10
      Padding.Right = 10
      Padding.Bottom = 10
      TabOrder = 0
      object pnlTotal: TPanel
        Left = 10
        Top = 10
        Width = 200
        Height = 50
        Align = alLeft
        BevelKind = bkFlat
        BevelOuter = bvNone
        Color = clHighlight
        ParentBackground = False
        TabOrder = 0
        object lblTotalTitle: TLabel
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 190
          Height = 15
          Align = alTop
          Alignment = taCenter
          Caption = 'Total de Tarefas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          ExplicitWidth = 87
        end
        object lblTotalValue: TLabel
          Left = 0
          Top = 21
          Width = 196
          Height = 25
          Align = alClient
          Alignment = taCenter
          Caption = '0'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -21
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
          ExplicitWidth = 12
          ExplicitHeight = 30
        end
      end
      object pnlMedia: TPanel
        Left = 210
        Top = 10
        Width = 200
        Height = 50
        Margins.Left = 10
        Align = alLeft
        BevelKind = bkFlat
        BevelOuter = bvNone
        Color = 33023
        ParentBackground = False
        TabOrder = 1
        object lblMediaTitle: TLabel
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 190
          Height = 15
          Align = alTop
          Alignment = taCenter
          Caption = 'M'#233'dia Prioridade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          ExplicitWidth = 94
        end
        object lblMediaValue: TLabel
          Left = 0
          Top = 21
          Width = 196
          Height = 25
          Align = alClient
          Alignment = taCenter
          Caption = '0.0'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -21
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
          ExplicitWidth = 30
          ExplicitHeight = 30
        end
      end
      object pnlConcluidas: TPanel
        Left = 410
        Top = 10
        Width = 200
        Height = 50
        Margins.Left = 10
        Align = alLeft
        BevelKind = bkFlat
        BevelOuter = bvNone
        Color = clGreen
        ParentBackground = False
        TabOrder = 2
        object lblConcluidasTitle: TLabel
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 190
          Height = 15
          Align = alTop
          Alignment = taCenter
          Caption = 'Recentes (7 dias)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          ExplicitWidth = 94
        end
        object lblConcluidasValue: TLabel
          Left = 0
          Top = 21
          Width = 196
          Height = 25
          Align = alClient
          Alignment = taCenter
          Caption = '0'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -21
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
          ExplicitWidth = 12
          ExplicitHeight = 30
        end
      end
    end
    object pnlActions: TPanel
      Left = 0
      Top = 70
      Width = 800
      Height = 50
      Align = alClient
      BevelOuter = bvNone
      Padding.Left = 10
      Padding.Top = 10
      Padding.Right = 10
      Padding.Bottom = 10
      TabOrder = 1
      object btnAtualizar: TButton
        Left = 10
        Top = 10
        Width = 100
        Height = 30
        Align = alLeft
        Caption = 'Atualizar'
        TabOrder = 0
        OnClick = btnAtualizarClick
      end
      object btnNova: TButton
        Left = 110
        Top = 10
        Width = 100
        Height = 30
        Margins.Left = 10
        Align = alLeft
        Caption = 'Nova Tarefa'
        TabOrder = 1
        OnClick = btnNovaClick
      end
      object btnEditar: TButton
        Left = 210
        Top = 10
        Width = 110
        Height = 30
        Margins.Left = 10
        Align = alLeft
        Caption = 'Mudar Status'
        TabOrder = 2
        OnClick = btnEditarClick
      end
      object btnExcluir: TButton
        Left = 320
        Top = 10
        Width = 100
        Height = 30
        Margins.Left = 10
        Align = alLeft
        Caption = 'Excluir'
        TabOrder = 3
        OnClick = btnExcluirClick
      end
    end
  end
  object lvTarefas: TListView
    Left = 0
    Top = 120
    Width = 800
    Height = 380
    Align = alClient
    Columns = <>
    GridLines = True
    ReadOnly = True
    RowSelect = True
    TabOrder = 1
    ViewStyle = vsReport
  end
end
