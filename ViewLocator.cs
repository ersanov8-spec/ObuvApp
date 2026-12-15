using System;
using System.Diagnostics.CodeAnalysis;
using Avalonia.Controls;
using Avalonia.Controls.Templates;
using av.ViewModels;

namespace av;

/// <summary>
/// Given a view model, returns the corresponding view.
/// </summary>
[RequiresUnreferencedCode(
    "Default implementation of ViewLocator is not AOT-compatible. " +
    "See https://docs.avaloniaui.net/docs/next/concepts/view-locator for details.")]
public class ViewLocator : IDataTemplate
{
    public Control? Build(object? param)
    {
        if (param is null)
            return null;

        var name = param.GetType().FullName!.Replace("ViewModel", "View", StringComparison.Ordinal);
        var type = Type.GetType(name);

        if (type != null)
        {
            var control = (Control)Activator.CreateInstance(type)!;
            control.DataContext = param;
            return control;
        }

        return new TextBlock { Text = "Not Found: " + name };
    }

    public bool Match(object? data)
    {
        return data is ViewModelBase;
    }
}