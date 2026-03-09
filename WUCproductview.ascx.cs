using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GoldChance
{
    public partial class WUCproductview : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["C_Id"] != null)
                SqlDataSource1.SelectCommand = "SELECT * FROM[Product] Where C_Id=" + Request.QueryString["C_Id"].ToString();
            else
                SqlDataSource1.SelectCommand = "SELECT * FROM[Product]";
        }
    }
}