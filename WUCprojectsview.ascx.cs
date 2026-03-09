using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GoldChance
{
    public partial class WUCcategoryview : System.Web.UI.UserControl
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["C_Id"] != null)
                SqlDataSource1.SelectCommand = "SELECT * FROM[Category] Where C_Id=" + Request.QueryString["C_Id"].ToString();
            else
                SqlDataSource1.SelectCommand = "SELECT * FROM[Category]";
        }

        protected void DataList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}