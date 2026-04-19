using System;
using System.Collections.Generic;

namespace BeratKiler.API.Models
{
    public partial class VwSiparisOzet
    {
        public string MusteriAdi { get; set; } = null!;
        public DateTime? SiparisTarihi { get; set; }
        public string UrunAdi { get; set; } = null!;
        public int? Adet { get; set; }
    }
}
