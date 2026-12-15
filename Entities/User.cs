using System;
using System.Collections.Generic;

namespace av.Entities;

public partial class User
{
    public int UserId { get; set; }

    public string? Login { get; set; }

    public string? Password { get; set; }

    public string? FisrtName { get; set; }

    public string? LastName { get; set; }

    public string? MiddleName { get; set; }

    public int? RoleId { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();

    public virtual Role? Role { get; set; }
}
