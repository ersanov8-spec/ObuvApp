using System;
using System.Collections.Generic;

namespace av.Entities;

public partial class Productstock
{
    public int ProductId { get; set; }

    public decimal SizeValue { get; set; }

    public int Quantity { get; set; }

    public virtual Product Product { get; set; } = null!;
}
