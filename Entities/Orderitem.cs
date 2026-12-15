using System;
using System.Collections.Generic;

namespace av.Entities;

public partial class Orderitem
{
    public int OrderId { get; set; }

    public int? ProductId { get; set; }

    public int? SizeValue { get; set; }

    public int? Quantity { get; set; }

    public int? Price { get; set; }

    public virtual Product? Product { get; set; }
}
