using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GoldChance
{
    public partial class customer : System.Web.UI.MasterPage
    {
        GoldChanceEntities db = new GoldChanceEntities();
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Request.Cookies["Login"] == null)
                Response.Redirect("~/Login.aspx");
            else

            if (Session["Cart"] != null)
            {
                DataTable tbl = new DataTable();
                tbl = (DataTable)Session["Cart"];
                int qunt = 0;
                for (int i = 0; i < tbl.Rows.Count; i++)
                {
                    qunt = Convert.ToInt16(tbl.Rows[i][3]) + qunt;
                }
                lblquantity.Text = qunt.ToString();

                double total = 0;
                for (int t = 0; t < tbl.Rows.Count; t++)
                {
                    total = Convert.ToDouble(tbl.Rows[t][4]) + total;
                }
                lbltotal.Text = total.ToString();
            }

        }
    }
}