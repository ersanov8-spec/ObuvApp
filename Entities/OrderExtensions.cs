using System.Collections.Generic;
using System.Linq;

namespace av.Entities;

public partial class Order
{
    public virtual ICollection<Orderitem> Orderitem { get; set; } = new List<Orderitem>();

    public decimal TotalSum
    {
        get
        {
            if (Orderitem == null || !Orderitem.Any()) return 0;
            return Orderitem.Sum(oi => (oi.Price ?? oi.Product?.Price ?? 0) * (oi.Quantity ?? 1));
        }
    }
}