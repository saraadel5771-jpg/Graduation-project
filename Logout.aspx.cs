using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GoldChance
{
    public partial class Logout : System.Web.UI.Page
    {
        readonly GoldChanceEntities db = new GoldChanceEntities();
        protected void Page_Load(object sender, EventArgs e)
        {
            HttpCookie U = new HttpCookie("login");
            U.Expires = DateTime.Now.AddYears(-2);
            Response.Cookies.Add(U);
            Session["cart"] = null;
            Response.Redirect("~/Login.aspx");

        }
    }
}