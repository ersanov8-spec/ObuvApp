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

public partial class OrderUC : UserControl
{
    public List<Order> OrderList { get; set; } = new();

    public OrderUC()
    {
        InitializeComponent();
        LoadOrders();
    }

    private void LoadOrders()
{
    try
    {
        // ВАЖНО: НЕ делаем Include(o => o.Orderitem) — это НЕ навигация EF, будет краш
        var query = Context.Connect.Orders
            .Include(o => o.User)
            .AsQueryable();

        if (App.CurrentUser != null && App.CurrentUser.RoleId == 3)
            query = query.Where(o => o.UserId == App.CurrentUser.UserId);

        OrderList = query.ToList();

        // Позиции подгружаем отдельным запросом и связываем вручную
        var allItems = Context.Connect.Orderitems
            .Include(oi => oi.Product)
            .ToList();

        foreach (var o in OrderList)
            o.Orderitem = allItems.Where(oi => oi.OrderId == o.OrderId).ToList();
    }
    catch (Exception ex)
    {
        OrderList = new();
        var errBox = MessageBoxManager.GetMessageBoxStandard("Ошибка",
            "Не удалось загрузить заказы: " + ex.Message, ButtonEnum.Ok, Icon.Error);
        errBox.ShowWindowDialogAsync(App.MainWindow);
    }
}

    private void Control_OnLoaded(object? sender, RoutedEventArgs e)
    {
        DataContext = this;
        if (App.CurrentUser == null || App.CurrentUser.RoleId == 3)
            ButtonPanel.IsVisible = false;
        else if (App.CurrentUser.RoleId == 2)
        {
            ButtonPanel.IsVisible = true;
            AddButton.IsVisible = false; EditButton.IsVisible = false; DeleteButton.IsVisible = false;
        }
        else if (App.CurrentUser.RoleId == 1)
            ButtonPanel.IsVisible = true;
    }

    Order? selectedOrder;
    private void OrderListBox_OnSelectionChanged(object? sender, SelectionChangedEventArgs e)
        => selectedOrder = OrderListBox.SelectedItem as Order;

    private void AddButton_OnClick(object? sender, RoutedEventArgs e)
        => App.MainWindow.OpenPage(new EditAddOrderUC(), "Добавление заказа");

    private async void EditButton_OnClick(object? sender, RoutedEventArgs e)
    {
        if (selectedOrder != null)
            App.MainWindow.OpenPage(new EditAddOrderUC(selectedOrder), "Редактирование заказа");
        else
        {
            var msgBox = MessageBoxManager.GetMessageBoxStandard("Информация",
                "Выберите заказ для редактирования", ButtonEnum.Ok, Icon.Info);
            await msgBox.ShowWindowDialogAsync(App.MainWindow);
        }
    }

    private async void DeleteButton_OnClick(object? sender, RoutedEventArgs e)
    {
        if (selectedOrder == null)
        {
            var msgBox = MessageBoxManager.GetMessageBoxStandard("Информация",
                "Выберите заказ для удаления", ButtonEnum.Ok, Icon.Info);
            await msgBox.ShowWindowDialogAsync(App.MainWindow);
            return;
        }
        var confirmBox = MessageBoxManager.GetMessageBoxStandard("Предупреждение",
            "Вы действительно хотите удалить заказ?", ButtonEnum.YesNo, Icon.Question);
        var result = await confirmBox.ShowWindowDialogAsync(App.MainWindow);
        if (result == ButtonResult.Yes)
        {
            var items = Context.Connect.Orderitems.Where(oi => oi.OrderId == selectedOrder.OrderId).ToList();
            Context.Connect.Orderitems.RemoveRange(items);
            Context.Connect.Orders.Remove(selectedOrder!);
            Context.Connect.SaveChanges();
            App.MainWindow.OpenPage(new OrderUC(), "Заказы");
        }
    }
}