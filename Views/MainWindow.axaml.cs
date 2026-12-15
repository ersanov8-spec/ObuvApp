using System.Collections.Generic;
using Avalonia.Controls;
using Avalonia.Interactivity;
using av.AllUserControl;

namespace av.Views;

public partial class MainWindow : Window
{
    private Stack<UserControl> _history = new();
    private Stack<string> _historyTitle = new();

    public MainWindow()
    {
        InitializeComponent();
        App.MainWindow = this;
        App.MainWindow.OpenPage(new AuthUC(), "Авторизация");
    }

    public void OpenPage(UserControl page, string title)
    {
        if (page is AuthUC)
        {
            UsernameTextBlock.IsVisible = false;
            BackButton.IsVisible = false;
            ExitButton.IsVisible = false;
        }
        else if (page is MainUC)
        {
            BackButton.IsVisible = false;
            ExitButton.IsVisible = true;
        }
        else
        {
            BackButton.IsVisible = true;
            ExitButton.IsVisible = true;
        }

        if (MainContentControl.Content is UserControl current && TitleTextBlock.Text is string currentTitle)
        {
            _history.Push(current);
            _historyTitle.Push(currentTitle);
        }

        TitleTextBlock.Text = title;
        MainContentControl.Content = page;
    }

    private void BackButton_OnClick(object? sender, RoutedEventArgs e)
    {
        if (_history.Count > 0)
        {
            var page = _history.Pop();
            var title = _historyTitle.Pop();
            MainContentControl.Content = page;
            TitleTextBlock.Text = title;

            if (page is MainUC) { BackButton.IsVisible = false; ExitButton.IsVisible = true; }
            else { BackButton.IsVisible = true; ExitButton.IsVisible = true; }
        }
    }

    private void ExitButton_OnClick(object? sender, RoutedEventArgs e)
    {
        _history.Clear();
        App.CurrentUser = null;
        App.MainWindow.OpenPage(new AuthUC(), "Авторизация");
        App.MainWindow.UsernameTextBlock.Text = "Гость";
    }
}