using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GoldChance
{
    public partial class WUCproject : System.Web.UI.UserControl
    {
        GoldChanceEntities db = new GoldChanceEntities();
        public void x()
        {
            gdvproject.DataSource = db.Category.ToList();
            gdvproject.DataBind();

            try
            {
                txtprojectid.Text = (db.Category.OrderByDescending(b => b.C_Id).FirstOrDefault().C_Id + 1).ToString();
            }
            catch
            {

                txtprojectid.Text = "1";
            }
            btninsert.Visible = true;
            btndelete.Visible = false;
            btnupdate.Visible = false;

        }
        public void Clear()
        {
            txtprojectname.Text = "";

        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)

            {

                try
                {
                    txtprojectid.Text = (db.Category.OrderByDescending(b => b.C_Id).FirstOrDefault().C_Id + 1).ToString();
                }
                catch
                {

                    txtprojectid.Text = "1";
                }
            }
            btndelete.Visible = false;
            btnupdate.Visible = false;
            gdvproject.DataSource = db.Category.ToList();
            gdvproject.DataBind();

        }

        protected void btnadd_Click(object sender, EventArgs e)
        {
            Category C = new Category()
            {
                C_Id = Convert.ToInt32(txtprojectid.Text),
                C_Name = txtprojectname.Text,

            };
            db.Category.Add(C);
            db.SaveChanges();
            if (fupimage.HasFile)
            {
                fupimage.SaveAs(Server.MapPath("projectimage") + "\\" + txtprojectid.Text.Trim() + ".jpg");
                Response.Write("<Script>alert('تم اضافة البيانات');</Script>");

                imageproject.ImageUrl = "~\\projectimage\\" + txtprojectid.Text.Trim() + ".jpg";
            }
            x();
            Clear();
        }

        protected void btnnew_Click(object sender, EventArgs e)
        {
            x();
            Clear();
            imageproject.ImageUrl = "";
        }

        protected void btnupdate_Click(object sender, EventArgs e)
        {
            var pr = db.Category.Find(Convert.ToInt32(gdvproject.SelectedRow.Cells[1].Text.ToString()));
            pr.C_Name = txtprojectname.Text;
            db.SaveChanges();
            Response.Write("<Script>alert('تم تعديل البيانات');</Script>");
            if (fupimage.HasFile)
            {
                fupimage.SaveAs(Server.MapPath("Projectimage") + "\\" + txtprojectid.Text.Trim() + ".jpg");

                imageproject.ImageUrl = "~\\Projectimage\\" + txtprojectid.Text.Trim() + ".jpg";
            }
            x();
            Clear();
        }

        protected void btndelete_Click(object sender, EventArgs e)
        {
            var y = db.Category.Find(Convert.ToInt32(gdvproject.SelectedRow.Cells[1].Text.ToString()));
            db.Category.Remove(y);
            db.SaveChanges();
            Response.Write("<Script>alert('تم حذف البيانات');</Script>");
            x();
            Clear();
        }

        protected void gdvproject_SelectedIndexChanged(object sender, EventArgs e)
        {
            txtprojectid.Text = gdvproject.SelectedRow.Cells[1].Text.ToString();
            txtprojectname.Text = gdvproject.SelectedRow.Cells[2].Text.ToString();
           
            imageproject.ImageUrl = "~\\Projectimage\\" + txtprojectid.Text.Trim() + ".jpg";

            btninsert.Visible = false;
            btndelete.Visible = true;
            btnupdate.Visible = true;
        }

        protected void btnsearch_Click(object sender, EventArgs e)
        {
            gdvproject.DataSource = db.Category.Select(b => new { b.C_Id, b.C_Name }).Where(x => x.C_Name.Contains(txtsearch.Text)).ToList();
            gdvproject.DataBind();

        }

        protected void gdvproject_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gdvproject.PageIndex = e.NewPageIndex;
            x();

        }
    }
        }
        


    

   
