using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GoldChance
{
    public partial class WUClogin : System.Web.UI.UserControl
    {
        GoldChanceEntities db = new GoldChanceEntities();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnlogin_Click(object sender, EventArgs e)
        {
            var x = from st in db.User where st.U_Name == txtusername.Text && st.U_Password == txtpassword.Text select st;
            if (x.Any())
            {
                HttpCookie U= new HttpCookie("login");
                U.Values.Add("User", txtusername.Text);
                U.Values.Add("Password", txtpassword.Text);
                Response.Cookies.Add(U);

                if (chkremember.Checked)
                {
                    U.Expires = DateTime.Now.AddYears(2);
                    Response.Cookies.Add(U);

                    if (txtusername.Text.ToLower() == "admin")
                    {
                        Response.Redirect("~/Projects.aspx");
                    }
                    else
                    {
                        Response.Redirect("~/projectsView.aspx");
                    }
                }
                else
                {
                    if (txtusername.Text.ToLower() == "admin")
                    {
                        Response.Redirect("~/Projects.aspx");
                    }
                    else
                    {
                        Response.Redirect("~/projectsView.aspx");
                    }
                }

            }
            else
            {
                Response.Write("<Script>alert('العميل غير مسجل');</Script>");
            }
        }

        protected void chkremember_CheckedChanged(object sender, EventArgs e)
        {

        }
    }
}
