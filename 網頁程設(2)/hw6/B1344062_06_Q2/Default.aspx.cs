using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        lblloadtime.Text = "網頁載入時間：" + DateTime.Now.ToString();
    }

    protected void btn_Click(object sender, EventArgs e)
    {
        lblsearchtime.Text = "查詢時間："+DateTime.Now.ToString();

        int id;
        if(!int.TryParse(txtID.Text,out id))
        {
            lblresult.Text = "請輸入正確的 ID";
            return;
        }

        string connStr = @"Data Source = (LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Pokemon.mdf;Integrated Security=True";
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM Pokemon WHERE Id = @Id",conn);
            cmd.Parameters.AddWithValue("@Id", id);

            conn.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                lblresult.Text = "資料表紀錄:<hr/>" +
                    "編號:" + dr["Id"] + "<br/>" +
                    "名稱:" + dr["Name"] + "<br/>" +
                    "屬性:" + dr["Type"] + "<br/>" +
                    "身高:" + dr["Height"] + "公分<br/>" +
                    "體重:" + dr["Weight"] + "公斤<br/>" +
                    "技能:" + dr["Skill"];
            }
            else
            {
                lblresult.Text = "找不到 ID 為 " + id + " 的 Pokemon";
            }
            dr.Close();
        }
    }


}