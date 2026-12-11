using System;
using System.IO;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Activities;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btncheck_Click(object sender, EventArgs e)
    {
        string path = Server.MapPath("~/book.txt");
        FileInfo fInfo = new FileInfo(path);

        if (fInfo.Exists)
        {
            lbloutput.Text = "book.txt 檔案已經存在!!";
        }
        else
        {
            lbloutput.Text = "book.txt 檔案不存在!!<br/>";
            StreamWriter sw = fInfo.CreateText();
            sw.Close();
            lbloutput.Text += "已經建立新的 book.txt 檔案";
        }
    }

    protected void btnwrite_Click(object sender, EventArgs e)
    {
        string path =  Server.MapPath("~/book.txt");
        StreamWriter sw = new StreamWriter(path);
        sw.Write(txtinput.Text);
        sw.Flush();
        sw.Close();
        lbloutput.Text = "已經寫入資料!!";
    }

    protected void btnread_Click(object sender, EventArgs e)
    {
        string path = Server.MapPath("~/book.txt");

        if (!File.Exists(path))
        {
            lbloutput.Text = "book.txt 檔案不存在，請先按「檢查檔案」!!";
            return;
        }
        
        StreamReader sr = new StreamReader(path);
        lbloutput.Text = "";
        for(int i = 1; i <= 10; i++)
        {
            if(sr.Peek() == -1)
            {
                break;
            }
            int ch = sr.Read();
            lbloutput.Text+=(char)ch;
        }

        lbloutput.Text += "<br/>";

        while (sr.Peek() != -1)
        {
            lbloutput.Text += sr.ReadLine() + "<br/>";
        }
        sr.Close();
    }
}