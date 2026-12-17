using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            MultiView1.ActiveViewIndex = 0;
        }
    }


    protected void Button9_Click(object sender, EventArgs e)
    {
        TextBox[] inputbox = { TextBox1, TextBox2, TextBox3, TextBox4, TextBox5 };
        string[] ans = {"8", "10", "26", "9", "3"};
        string[] no = { "一", "二", "三", "四", "五" };
        int correct = 0;

        lblResult.Text = "你輸入答案為：<br/>";
        for (int i = 0; i < 5; i++)
        {
            string input = inputbox[i].Text.Trim();
            lblResult.Text += "第" + no[i]+ "題：" + Server.HtmlEncode(input) + "<br/>";
            if (input == ans[i])
            {
                correct++;
            }
        }
        lblResult.Text += "你總共答對" + correct + "題，分數為" + (correct * 20) + "分";
        MultiView1.ActiveViewIndex = 5;

    }
}