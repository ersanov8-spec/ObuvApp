using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Media.Imaging;
using Avalonia.Platform.Storage;
using MsBox.Avalonia;
using MsBox.Avalonia.Enums;
using av.Entities;
using av.Models;

namespace av.AllUserControl;

public partial class EditAddProductUC : UserControl
{
    public Product _product { get; set; } = new();
    public List<Category> categories { get; set; } = new();
public List<Subcategory> subcategories { get; set; } = new();
public List<Manufacturer> manufacturers { get; set; } = new();
    private string? _tempImagePath;
    private bool _isImageDeleted = false;

    public EditAddProductUC()
    {
        InitializeComponent();
        _product = new Product();
        InitLists();
        DeleteImageButton.IsVisible = !string.IsNullOrEmpty(_product.Image);
    }

    public EditAddProductUC(Product product)
    {
        InitializeComponent();
        _product = product;
        InitLists();
        DeleteImageButton.IsVisible = !string.IsNullOrEmpty(_product.Image);
    }

    private void InitLists()
    {
        categories = Context.Connect.Categories.ToList();
        subcategories = Context.Connect.Subcategories.ToList();
        manufacturers = Context.Connect.Manufacturers.ToList();
        DataContext = this;
    }

    private async void LoadImageButton_OnClick(object? sender, RoutedEventArgs e)
    {
        var topLevel = TopLevel.GetTopLevel(this);
        var files = await topLevel!.StorageProvider.OpenFilePickerAsync(
            new FilePickerOpenOptions { Title = "Выберите изображение", AllowMultiple = false });
        if (files.Count == 0) return;
        using var stream = await files[0].OpenReadAsync();
        ProductImage.Source = new Bitmap(stream);
        _tempImagePath = files[0].Path.LocalPath;
        _isImageDeleted = false;
        DeleteImageButton.IsVisible = true;
    }

    private void DeleteImageButton_OnClick(object? sender, RoutedEventArgs e)
    {
        ProductImage.Source = new Bitmap(Path.Combine(System.AppContext.BaseDirectory, "import", "picture.png"));
        _tempImagePath = null;
        _isImageDeleted = true;
        DeleteImageButton.IsVisible = false;
    }

    private async void OkButton_OnClick(object? sender, RoutedEventArgs e)
    {
        if (string.IsNullOrWhiteSpace(NameTextBox.Text) || string.IsNullOrWhiteSpace(PriceTextBox.Text) ||
            string.IsNullOrWhiteSpace(DescriptionTextBox.Text) || string.IsNullOrWhiteSpace(CompositionTextBox.Text) ||
            ManufacturerComboBox.SelectedItem == null || CategoryComboBox.SelectedItem == null ||
            SubcategoryComboBox.SelectedItem == null)
        {
            var msgBox = MessageBoxManager.GetMessageBoxStandard("Информация",
                "Все поля должны быть заполнены", ButtonEnum.Ok, Icon.Info);
            await msgBox.ShowWindowDialogAsync(App.MainWindow);
            return;
        }

        if (!int.TryParse(PriceTextBox.Text, out var priceValue))
        {
            var msgBox = MessageBoxManager.GetMessageBoxStandard("Информация",
                "Цена должна быть целым числом", ButtonEnum.Ok, Icon.Warning);
            await msgBox.ShowWindowDialogAsync(App.MainWindow);
            return;
        }

        _product.ProductName = NameTextBox.Text.Trim();
        _product.Price = priceValue;
        _product.Description = DescriptionTextBox.Text.Trim();
        _product.Composition = CompositionTextBox.Text.Trim();
        _product.Manufacturer = (Manufacturer)ManufacturerComboBox.SelectedItem;
        _product.Category = (Category)CategoryComboBox.SelectedItem;
        _product.Subcategory = (Subcategory)SubcategoryComboBox.SelectedItem;

        if (_product.ProductId == 0)
        {
            _product.ProductId = Context.Connect.Products.Any()
                ? Context.Connect.Products.Max(p => p.ProductId) + 1 : 1;
            Context.Connect.Products.Add(_product);
        }

        string importDir = Path.Combine(System.AppContext.BaseDirectory, "import");
        if (!string.IsNullOrEmpty(_tempImagePath))
        {
            if (!Directory.Exists(importDir)) Directory.CreateDirectory(importDir);
            string newFileName = Guid.NewGuid() + Path.GetExtension(_tempImagePath);
            File.Copy(_tempImagePath, Path.Combine(importDir, newFileName), true);
            if (!string.IsNullOrEmpty(_product.Image))
            {
                string oldPath = Path.Combine(importDir, _product.Image);
                if (File.Exists(oldPath)) try { File.Delete(oldPath); } catch { }
            }
            _product.Image = newFileName;
            _tempImagePath = null;
        }

        if (_isImageDeleted && !string.IsNullOrEmpty(_product.Image))
        {
            string oldPath = Path.Combine(importDir, _product.Image);
            if (File.Exists(oldPath)) try { File.Delete(oldPath); } catch { }
            _product.Image = null;
            _isImageDeleted = false;
        }

        Context.Connect.SaveChanges();
        App.MainWindow.OpenPage(new MainUC(), "Список товаров");
    }
}