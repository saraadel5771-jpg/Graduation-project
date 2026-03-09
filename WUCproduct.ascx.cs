using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GoldChance
{
    public partial class WUCproduct : System.Web.UI.UserControl
    {
        GoldChanceEntities db = new GoldChanceEntities();
        public void x()
        {
            gdvproduct.DataSource = db.Product.ToList();
            gdvproduct.DataBind();

            try
            {
                txtproductcode.Text = (db.Product.OrderByDescending(b => b.P_Code).FirstOrDefault().P_Code + 1).ToString();
            }
            catch
            {

                txtproductcode.Text = "1";
            }
            btninsert.Visible = true;
            btndelete.Visible = false;
            btnupdate.Visible = false;

        }
        public void Clear()
        {
            txtproductname.Text = "";
            txtprice.Text = "";
            txtdescription.Text = "";
            txtquantity.Text = "";
            txtsize.Text = "";
        }


        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)

            {

                try
                {
                    txtproductcode.Text = (db.Product.OrderByDescending(b => b.P_Code).FirstOrDefault().P_Code + 1).ToString();
                }
                catch
                {

                    txtproductcode.Text = "1";
                }
            }

            btndelete.Visible = false;
            btnupdate.Visible = false;
            gdvproduct.DataSource = db.Product.ToList();
            gdvproduct.DataBind();

        }

        protected void gdvproduct_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void btninsert_Click(object sender, EventArgs e)
        {
            Product p = new Product()
            {
                P_Code = Convert.ToInt32(txtproductcode.Text),
                P_Name = txtproductname.Text,
                P_Price = Convert.ToDecimal(txtprice.Text),
                P_Description = txtdescription.Text,
                C_Id = Convert.ToInt32(ddlcategory.SelectedValue),
                P_Quantity = Convert.ToInt32(txtquantity.Text),
                P_Size = txtsize.Text
            };
            db.Product.Add(p);
            db.SaveChanges();
            if (fupimage.HasFile)
            {
                fupimage.SaveAs(Server.MapPath("Product image") + "\\" + txtproductcode.Text.Trim() + ".jpg");
                Response.Write("<Script>alert('تم اضافة البيانات');</Script>");

                imagepro.ImageUrl = "~\\Product image\\" + txtproductcode.Text.Trim() + ".jpg";
            }
            x();
            Clear();

        }

        protected void btnnew_Click(object sender, EventArgs e)
        {
            x();
            Clear();
            imagepro.ImageUrl = "";
        }

        protected void btndelete_Click(object sender, EventArgs e)
        {
            var y = db.Product.Find(Convert.ToInt32(gdvproduct.SelectedRow.Cells[1].Text.ToString()));
            db.Product.Remove(y);
            db.SaveChanges();
            Response.Write("<Script>alert('تم حذف البيانات');</Script>");
            x();
            Clear();
        }
        protected void btnupdate_Click(object sender, EventArgs e)
        {
            var pr = db.Product.Find(Convert.ToInt32(gdvproduct.SelectedRow.Cells[1].Text.ToString()));
            pr.P_Name = txtproductname.Text;
            pr.P_Price = Convert.ToDecimal(txtprice.Text);
            pr.P_Description = txtdescription.Text;
            pr.C_Id = Convert.ToInt32(ddlcategory.SelectedValue);
            pr.P_Quantity = Convert.ToInt32(txtquantity.Text);
            pr.P_Size = txtsize.Text;
            db.SaveChanges();
            Response.Write("<Script>alert('تم تعديل البيانات');</Script>");
            if (fupimage.HasFile)
            {
                fupimage.SaveAs(Server.MapPath("Product image") + "\\" + txtproductcode.Text.Trim() + ".jpg");

                imagepro.ImageUrl = "~\\Product image\\" + txtproductcode.Text.Trim() + ".jpg";
            }
            x();
            Clear();

        }

        protected void gdvproduct_SelectedIndexChanged1(object sender, EventArgs e)
        {
            txtproductcode.Text = gdvproduct.SelectedRow.Cells[1].Text.ToString();
            txtproductname.Text = gdvproduct.SelectedRow.Cells[2].Text.ToString();
            txtprice.Text = gdvproduct.SelectedRow.Cells[3].Text.ToString();
            txtquantity.Text = gdvproduct.SelectedRow.Cells[5].Text.ToString();
            txtsize.Text = gdvproduct.SelectedRow.Cells[4].Text.ToString();
            txtdescription.Text = gdvproduct.SelectedRow.Cells[6].Text.ToString();
            ddlcategory.SelectedValue = gdvproduct.SelectedRow.Cells[7].Text.ToString();

            imagepro.ImageUrl = "~\\Product image\\" + txtproductcode.Text.Trim() + ".jpg";

            btninsert.Visible = false;
            btndelete.Visible = true;
            btnupdate.Visible = true;

        }

        protected void btnsearch_Click(object sender, EventArgs e)
        {
            gdvproduct.DataSource = db.Product.Select(b => new { b.P_Code, b.P_Name, b.P_Price,b.P_Size, b.P_Quantity, b.P_Description, b.C_Id}).Where(x => x.P_Name.Contains(txtsearch.Text)).ToList();
            gdvproduct.DataBind();

        }

        protected void gdvproduct_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gdvproduct.PageIndex = e.NewPageIndex;
            x();

        }
    }
}