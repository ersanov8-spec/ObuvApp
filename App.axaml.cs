using Avalonia;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Markup.Xaml;
using av.Entities;
using av.Views;   // ← ЭТА СТРОКА РЕШАЕТ ПРОБЛЕМУ

namespace av;

public partial class App : Application
{
    public static MainWindow MainWindow = null!;
    public static User? CurrentUser { get; set; }

    public override void Initialize() => AvaloniaXamlLoader.Load(this);

    public override void OnFrameworkInitializationCompleted()
    {
        if (ApplicationLifetime is IClassicDesktopStyleApplicationLifetime desktop)
            desktop.MainWindow = new MainWindow();
        base.OnFrameworkInitializationCompleted();
    }
}