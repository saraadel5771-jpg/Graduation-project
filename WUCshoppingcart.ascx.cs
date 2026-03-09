using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GoldChance
{
    public partial class WUCshoppingcart : System.Web.UI.UserControl
    {
        GoldChanceEntities db = new GoldChanceEntities();
        Order o = new Order();
        Order_details os = new Order_details();
        
        public int x()
        {
            try
            {
                string y = (db.Order.OrderByDescending(b => b.O_Id).FirstOrDefault().O_Id + 1).ToString();
                return Convert.ToInt16(y);
            }
            catch
            {

                return 1;
            }
        }
    protected void Page_Load(object sender, EventArgs e)
        {
            gdvshopping.DataSource = (DataTable)Session["Cart"];
            gdvshopping.DataBind();
        }

        protected void gdvshopping_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
           

        }

        protected void btnshopping_Click(object sender, ImageClickEventArgs e)
        {
            DataTable cart = (DataTable)Session["Cart"];

            o.O_Id = x();
            o.O_Date = DateTime.Now.ToShortDateString();
            o.U_Name = Request.Cookies["login"]["User"].ToString();
            int quantity = 0;
            for (int i = 0; i < cart.Rows.Count; i++)
            {
                quantity = Convert.ToInt16(cart.Rows[i][3]) + quantity;
            }
            o.O_Quantity = Convert.ToInt16(quantity);
            db.Order.Add(o);
            db.SaveChanges();
            for (int z = 0; z < cart.Rows.Count; z++)
            {

                os.O_Id = o.O_Id;
                os.P_Code = Convert.ToInt16(cart.Rows[z][6]);
                os.Quantity = Convert.ToInt16(cart.Rows[z][3]);
                db.Order_details.Add(os);
                db.SaveChanges();
            }
            Response.Write("<Script>alert('تم تنفيذ الطلب');</Script>");
        }
    }
}