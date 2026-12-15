using System;
using System.Collections.Generic;

namespace av.Entities;

public partial class Order
{
    public int OrderId { get; set; }

    public DateOnly OrderDate { get; set; }

    public int UserId { get; set; }

    public virtual User User { get; set; } = null!;
}
