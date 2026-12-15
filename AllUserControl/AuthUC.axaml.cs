using System.Linq;
using Avalonia.Controls;
using Avalonia.Interactivity;
using MsBox.Avalonia;
using MsBox.Avalonia.Enums;
using av.Entities;
using av.Models;

namespace av.AllUserControl;

public partial class AuthUC : UserControl
{
    public AuthUC() => InitializeComponent();

    private async void LoginButton_OnClick(object? sender, RoutedEventArgs e)
    {
        if (LoginButton.Content?.ToString() == "Войти как Гость")
        {
            App.CurrentUser = null;
            App.MainWindow.UsernameTextBlock.IsVisible = true;
            App.MainWindow.UsernameTextBlock.Text = "Гость";
            App.MainWindow.OpenPage(new MainUC(), "Список товаров");
            return;
        }

        var loginUser = Context.Connect.Users.FirstOrDefault(
            c => c.Login == LoginTextBox.Text && c.Password == PasswordTextBox.Text);

        if (loginUser != null)
        {
            App.CurrentUser = loginUser;
            App.MainWindow.UsernameTextBlock.IsVisible = true;
            App.MainWindow.UsernameTextBlock.Text =
                $"{loginUser.LastName} {loginUser.FisrtName} {loginUser.MiddleName}";
            App.MainWindow.OpenPage(new MainUC(), "Список товаров");
        }
        else
        {
            var msgBox = MessageBoxManager.GetMessageBoxStandard(
                "Ошибка", "Неверный логин или пароль", ButtonEnum.Ok, Icon.Error);
            await msgBox.ShowWindowDialogAsync(App.MainWindow);
        }
    }

    private void CheckTextBoxes()
    {
        if (string.IsNullOrWhiteSpace(LoginTextBox.Text) && string.IsNullOrWhiteSpace(PasswordTextBox.Text))
            LoginButton.Content = "Войти как Гость";
        else
            LoginButton.Content = "Войти";
    }

    private void LoginTextBox_TextChanged(object? sender, TextChangedEventArgs e) => CheckTextBoxes();
    private void PasswordTextBox_TextChanged(object? sender, TextChangedEventArgs e) => CheckTextBoxes();
}