using System;
using System.Collections.Generic;
using System.Linq;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Microsoft.EntityFrameworkCore;
using MsBox.Avalonia;
using MsBox.Avalonia.Enums;
using av.Entities;
using av.Models;

namespace av.AllUserControl;

public partial class MainUC : UserControl
{
    public List<Product> AllProductList { get; set; } = new();
    public List<Product> ProductList { get; set; } = new();
    public List<Manufacturer> Manufacturers { get; set; } = new();

    public MainUC()
    {
        InitializeComponent();
        AllProductList = Context.Connect.Products
            .Include(c => c.Category).Include(c => c.Subcategory)
            .Include(c => c.Manufacturer).Include(c => c.Productstocks).ToList();
        ProductList = AllProductList;
        Manufacturers = Context.Connect.Manufacturers.ToList();
    }

    private void Control_OnLoaded(object? sender, RoutedEventArgs e)
    {
        DataContext = this;
        SortComboBox.SelectedIndex = 0;
        ManufacturerFilterComboBox.Items.Clear();
        ManufacturerFilterComboBox.Items.Add("Все производители");
        foreach (var m in Manufacturers) ManufacturerFilterComboBox.Items.Add(m);
        ManufacturerFilterComboBox.SelectedIndex = 0;

        // проверка роли (1=Админ, 2=Менеджер, 3=Клиент)
        if (App.CurrentUser != null)
        {
            if (App.CurrentUser.RoleId == 3) { SearchPanel.IsVisible = false; ButtonPanel.IsVisible = false; }
            else if (App.CurrentUser.RoleId == 2)
            {
                SearchPanel.IsVisible = true; ButtonPanel.IsVisible = true;
                AddButton.IsVisible = false; EditButton.IsVisible = false; DeleteButton.IsVisible = false;
            }
            else if (App.CurrentUser.RoleId == 1) { SearchPanel.IsVisible = true; ButtonPanel.IsVisible = true; }
        }
        else { SearchPanel.IsVisible = false; ButtonPanel.IsVisible = false; }
    }

    Product? selectedProduct;
    private void ProductListBox_OnSelectionChanged(object? sender, SelectionChangedEventArgs e)
        => selectedProduct = ProductListBox.SelectedItem as Product;

    private void UpdateProducts()
    {
        var query = AllProductList.AsQueryable();
        string? search = SearchTextBox.Text?.ToLower();
        if (!string.IsNullOrWhiteSpace(search))
            query = query.Where(p =>
                (p.ProductName != null && p.ProductName.ToLower().Contains(search)) ||
                (p.Description != null && p.Description.ToLower().Contains(search)) ||
                (p.Composition != null && p.Composition.ToLower().Contains(search)) ||
                (p.Manufacturer != null && p.Manufacturer.ManufacturerName != null && p.Manufacturer.ManufacturerName.ToLower().Contains(search)) ||
                (p.Category != null && p.Category.CategoryName != null && p.Category.CategoryName.ToLower().Contains(search)) ||
                (p.Subcategory != null && p.Subcategory.SubcategoryName != null && p.Subcategory.SubcategoryName.ToLower().Contains(search)));

        if (SortComboBox.SelectedIndex == 1) query = query.OrderBy(p => p.CountInStock);
        if (SortComboBox.SelectedIndex == 2) query = query.OrderByDescending(p => p.CountInStock);
        if (SortComboBox.SelectedIndex == 3) query = query.OrderBy(p => p.Price);
        if (SortComboBox.SelectedIndex == 4) query = query.OrderByDescending(p => p.Price);

        if (ManufacturerFilterComboBox.SelectedItem is Manufacturer m)
            query = query.Where(p => p.ManufacturerId == m.ManufacturerId);

        ProductList = query.ToList();
        ProductListBox.ItemsSource = ProductList;
    }

    void SearchTextBox_TextChanged(object? sender, TextChangedEventArgs e) => UpdateProducts();
    private void SortComboBox_OnSelectionChanged(object? sender, SelectionChangedEventArgs e) => UpdateProducts();
    private void ManufacturerFilterComboBox_OnSelectionChanged(object? sender, SelectionChangedEventArgs e) => UpdateProducts();

    private void AddButton_OnClick(object? sender, RoutedEventArgs e)
        => App.MainWindow.OpenPage(new EditAddProductUC(), "Добавление товара");

    private async void EditButton_OnClick(object? sender, RoutedEventArgs e)
    {
        if (selectedProduct != null)
            App.MainWindow.OpenPage(new EditAddProductUC(selectedProduct), "Редактирование товара");
        else
        {
            var msgBox = MessageBoxManager.GetMessageBoxStandard("Информация",
                "Выберите товар для редактирования", ButtonEnum.Ok, Icon.Info);
            await msgBox.ShowWindowDialogAsync(App.MainWindow);
        }
    }

   private async void DeleteButton_OnClick(object? sender, RoutedEventArgs e)
{
    if (selectedProduct == null)
    {
        var msgBox = MessageBoxManager.GetMessageBoxStandard("Информация",
            "Выберите товар для удаления", ButtonEnum.Ok, Icon.Info);
        await msgBox.ShowWindowDialogAsync(App.MainWindow);
        return;
    }

    // Проверка: товар в заказе
    var isInOrder = Context.Connect.Orderitems
        .FirstOrDefault(c => c.ProductId == selectedProduct.ProductId);
    if (isInOrder != null)
    {
        var msgBox = MessageBoxManager.GetMessageBoxStandard("Информация",
            "Вы не можете удалить товар, присутствующий в заказе", ButtonEnum.Ok, Icon.Info);
        await msgBox.ShowWindowDialogAsync(App.MainWindow);
        return;
    }

    var confirmBox = MessageBoxManager.GetMessageBoxStandard("Предупреждение",
        "Вы действительно хотите удалить товар?", ButtonEnum.YesNo, Icon.Question);
    var result = await confirmBox.ShowWindowDialogAsync(App.MainWindow);
    if (result != ButtonResult.Yes) return;

    try
    {
        // Сначала удаляем остатки (FK на products), иначе MySQL не даст удалить товар
        var stocks = Context.Connect.Productstocks
            .Where(ps => ps.ProductId == selectedProduct.ProductId).ToList();
        Context.Connect.Productstocks.RemoveRange(stocks);

        Context.Connect.Products.Remove(selectedProduct);
        Context.Connect.SaveChanges();

        App.MainWindow.OpenPage(new MainUC(), "Список товаров");
    }
    catch (Exception ex)
    {
        var errBox = MessageBoxManager.GetMessageBoxStandard("Ошибка",
            "Не удалось удалить товар: " + ex.Message, ButtonEnum.Ok, Icon.Error);
        await errBox.ShowWindowDialogAsync(App.MainWindow);
    }
}

    private void OrderButton_OnClick(object? sender, RoutedEventArgs e)
{
    try
    {
        App.MainWindow.OpenPage(new OrderUC(), "Заказы");
    }
    catch (Exception ex)
    {
        var errBox = MessageBoxManager.GetMessageBoxStandard("Ошибка",
            "Не удалось открыть заказы: " + ex.Message, ButtonEnum.Ok, Icon.Error);
        errBox.ShowWindowDialogAsync(App.MainWindow);
    }
}
}