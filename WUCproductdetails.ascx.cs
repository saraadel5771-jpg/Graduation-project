using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GoldChance
{
    public partial class WUCproductdetails : System.Web.UI.UserControl
    {
        GoldChanceEntities db = new GoldChanceEntities();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string x = Request.QueryString["P_Code"].ToString();
                var y = from st in db.Product where st.P_Code.ToString() == x select st;
                foreach (var q in y)
                {
                    lblproductname.Text = q.P_Name;
                    lblprice.Text = q.P_Price.ToString();
                    lblsize.Text = q.P_Size;
                    lblquantity.Text = q.P_Quantity.ToString();
                    lbldescription.Text = q.P_Description;
                    lblp_code.Text = q.P_Code.ToString();                                                   
                    lblc_id.Text = q.C_Id.ToString();
                    imgproduct.ImageUrl = "~//Product image//" + x + ".jpg";
                }
            }
        }

        protected void btnshoping_Click(object sender, ImageClickEventArgs e)
        {
           
        }

        protected void btnshopping_Click(object sender, ImageClickEventArgs e)
        {
            if (Convert.ToInt32(lblquantity.Text) < Convert.ToInt32(txtquantity.Text))
            {
                Response.Write("<Script>alert('Out Of Rang Of Product');</Script>");
            }
            else
            {
                DataTable tbl;
                if (Session["Cart"] == null)
                {
                    tbl = new DataTable();
                    tbl.Columns.Add("ProductName");
                    tbl.Columns.Add("ProductPrice");
                    tbl.Columns.Add("ProductSize");
                    tbl.Columns.Add("ProductQuantity");
                    tbl.Columns.Add("SubTotal");
                    tbl.Columns.Add("ProjectId");
                    tbl.Columns.Add("ProductCode");

                    DataRow tb = tbl.NewRow();
                    tb[0] = lblproductname.Text;
                    tb[1] = lblprice.Text;
                    tb[2] = lblsize.Text;
                    tb[3] = lblquantity.Text;
                    tb[4] = Convert.ToInt16(txtquantity.Text) * Convert.ToDouble(lblprice.Text);
                    tb[5] = lblc_id.Text;
                    tb[6] = lblp_code.Text;
                    tbl.Rows.Add(tb);
                    Session["Cart"] = tbl;

                    int x = Convert.ToInt32(lblquantity.Text) - Convert.ToInt32(txtquantity.Text);
                    var y = db.Product.Find(Convert.ToInt32(lblp_code.Text));
                    y.P_Quantity = x;
                    db.SaveChanges();
                    Response.Redirect("projectsview.aspx");

                }
                else
                    tbl = (DataTable)Session["Cart"];

                DataRow row = tbl.NewRow();
                row[0] = lblproductname.Text;
                row[1] = lblprice.Text;
                row[2] = lblsize.Text;
                row[3] = lblquantity.Text;
                row[4] = Convert.ToInt16(txtquantity.Text) * Convert.ToDouble(lblprice.Text);
                row[5] = lblc_id.Text;
                row[6] = lblp_code.Text;

                tbl.Rows.Add(row);

                Session["Cart"] = tbl;


                int z = Convert.ToInt32(lblquantity.Text) - Convert.ToInt32(txtquantity.Text);
                var m = db.Product.Find(Convert.ToInt32(lblp_code.Text));
                m.P_Quantity = z;
                db.SaveChanges();
                Response.Redirect("projectsview.aspx");

            }
        }
    }
}