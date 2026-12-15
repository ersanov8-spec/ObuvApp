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

public partial class EditAddOrderUC : UserControl
{
    public Order _order { get; set; } = new();
    public List<User> users { get; set; } = new();
    public List<Product> products { get; set; } = new();
    public List<Orderitem> _tempItems { get; set; } = new();

    public EditAddOrderUC()
    {
        InitializeComponent();
        _order = new Order();
        LoadLists();
        OrderDatePicker.SelectedDate = DateTimeOffset.Now;
        UpdateTotal();
    }

    public EditAddOrderUC(Order order)
    {
        InitializeComponent();
        _order = order;
        LoadLists();
        _tempItems = Context.Connect.Orderitems
            .Where(oi => oi.OrderId == order.OrderId).Include(oi => oi.Product).ToList();
        OrderDatePicker.SelectedDate = new DateTimeOffset(order.OrderDate.ToDateTime(TimeOnly.MinValue), TimeSpan.Zero);
        ItemsListBox.ItemsSource = _tempItems;
        UpdateTotal();
    }

    private void LoadLists()
    {
        users = Context.Connect.Users.Where(u => u.RoleId == 3).ToList();
        products = Context.Connect.Products.ToList();
        DataContext = this;
    }

    private void UpdateTotal()
    {
        var total = _tempItems.Sum(oi => (oi.Price ?? oi.Product?.Price ?? 0) * (oi.Quantity ?? 1));
        TotalTextBlock.Text = $"Итого: {total:F2} руб.";
    }

    private void AddItem_OnClick(object? sender, RoutedEventArgs e)
    {
        if (ProductComboBox.SelectedItem is not Product product) { ShowMessage("Выберите товар"); return; }
        if (!int.TryParse(SizeTextBox.Text, out var size)) { ShowMessage("Размер должен быть целым числом"); return; }
        if (!int.TryParse(QuantityTextBox.Text, out var qty) || qty < 1) { ShowMessage("Количество >= 1"); return; }

        _tempItems.Add(new Orderitem
        {
            OrderId = _order.OrderId,
            ProductId = product.ProductId,
            SizeValue = size,
            Quantity = qty,
            Price = product.Price,
            Product = product
        });
        ItemsListBox.ItemsSource = null;
        ItemsListBox.ItemsSource = _tempItems;
        UpdateTotal();
        SizeTextBox.Text = ""; QuantityTextBox.Text = "";
    }

    private void RemoveItem_OnClick(object? sender, RoutedEventArgs e)
    {
        if (sender is Button btn && btn.Tag is Orderitem item)
        {
            _tempItems.Remove(item);
            ItemsListBox.ItemsSource = null;
            ItemsListBox.ItemsSource = _tempItems;
            UpdateTotal();
        }
    }

    private async void OkButton_OnClick(object? sender, RoutedEventArgs e)
    {
        if (UserComboBox.SelectedItem == null) { ShowMessage("Выберите клиента"); return; }
        if (OrderDatePicker.SelectedDate == null) { ShowMessage("Выберите дату заказа"); return; }
        if (_tempItems.Count == 0) { ShowMessage("Добавьте хотя бы одну позицию"); return; }

        _order.User = (User)UserComboBox.SelectedItem;
        _order.UserId = _order.User.UserId;
        _order.OrderDate = DateOnly.FromDateTime(OrderDatePicker.SelectedDate.Value.DateTime);

        if (_order.OrderId == 0)
        {
            _order.OrderId = Context.Connect.Orders.Any()
                ? Context.Connect.Orders.Max(o => o.OrderId) + 1 : 1;
            Context.Connect.Orders.Add(_order);
        }

        var oldItems = Context.Connect.Orderitems.Where(oi => oi.OrderId == _order.OrderId).ToList();
        Context.Connect.Orderitems.RemoveRange(oldItems);
        foreach (var item in _tempItems) { item.OrderId = _order.OrderId; Context.Connect.Orderitems.Add(item); }

        Context.Connect.SaveChanges();
        App.MainWindow.OpenPage(new OrderUC(), "Заказы");
    }

    private async void ShowMessage(string message)
    {
        var msgBox = MessageBoxManager.GetMessageBoxStandard("Информация", message, ButtonEnum.Ok, Icon.Info);
        await msgBox.ShowWindowDialogAsync(App.MainWindow);
    }
}