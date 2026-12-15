using System.IO;
using System.Linq;
using Avalonia.Media.Imaging;

namespace av.Entities;

public partial class Product
{
    public int Discount => 0;
    public int CountInStock => Productstocks?.Sum(ps => ps.Quantity) ?? 0;

    public decimal? PriceNew
    {
        get
        {
            if (!Price.HasValue) return null;
            if (Discount > 0) return Price.Value - (Price.Value * Discount / 100m);
            return Price;
        }
    }

    public string Background
    {
        get
        {
            if (Discount > 15) return "#2E8B57";
            if (CountInStock < 1) return "#00BFFF";
            return "#FFFFFF";
        }
    }

    public Bitmap ImagePath
    {
        get
        {
            string imagePath = Path.Combine("import", "picture.png");
            if (!string.IsNullOrEmpty(Image))
            {
                string productPath = Path.Combine("import", Image);
                if (File.Exists(productPath)) imagePath = productPath;
            }
            string fullPath = Path.Combine(System.AppContext.BaseDirectory, imagePath);
            if (!File.Exists(fullPath))
                fullPath = Path.Combine(System.AppContext.BaseDirectory, "import", "picture.png");
            return new Bitmap(fullPath);
        }
    }
}