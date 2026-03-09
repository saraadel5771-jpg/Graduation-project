using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GoldChance
{
    public partial class WUCsignup : System.Web.UI.UserControl
    {
        GoldChanceEntities db = new GoldChanceEntities();
        protected void Page_Load(object sender, EventArgs e)
        {
            var y = from st in db.User where st.U_Name == txtusername.Text select st;
            if (y.Any())
            {
                Response.Write("<Script>alert('الاسم موجود من قبل');</Script>");
                btnsignup.Visible = false;
            }
            else
            {

                btnsignup.Visible = true;
            }


        }

        protected void btnsignup_Click(object sender, EventArgs e)
        {
            User U = new User
            {
                U_Name = txtusername.Text,
                U_Password = txtpassword.Text,
                U_Address = txtaddress.Text,
                U_Phone = txtphone.Text,
                U_Email = txtemail.Text,
                U_Gender = rblgender.SelectedValue

            };

            db.User.Add(U);
            db.SaveChanges();
            Response.Write("<Script>alert('تم اضافة البيانات');</Script>");
            Response.Redirect("~/Login.aspx");
        }
    }
}