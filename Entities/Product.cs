using System;
using System.Collections.Generic;

namespace av.Entities;

public partial class Product
{
    public int ProductId { get; set; }

    public int? CategoryId { get; set; }

    public int? SubcategoryId { get; set; }

    public int? ManufacturerId { get; set; }

    public string? ProductName { get; set; }

    public string? Image { get; set; }

    public string? Description { get; set; }

    public string? Composition { get; set; }

    public int? Price { get; set; }

    public int? SizeId { get; set; }

    public virtual Category? Category { get; set; }

    public virtual Manufacturer? Manufacturer { get; set; }

    public virtual ICollection<Orderitem> Orderitems { get; set; } = new List<Orderitem>();

    public virtual ICollection<Productstock> Productstocks { get; set; } = new List<Productstock>();

    public virtual Subcategory? Subcategory { get; set; }
}
