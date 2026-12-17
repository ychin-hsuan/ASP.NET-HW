<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:MultiView ID="MultiView1" runat="server">
            <asp:View ID="View1" runat="server">
                第一題：3+5=<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                &nbsp;<asp:Button ID="Button1" runat="server" Text="下一題" CommandName="SwitchViewByID" CommandArgument="View2" />
            </asp:View>
            <asp:View ID="View2" runat="server">
                第二題：10-3+7-4=<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                &nbsp;<asp:Button ID="Button2" runat="server" Text="上一題" CommandName="SwitchViewByID" CommandArgument="View1" />
                &nbsp;<asp:Button ID="Button3" runat="server" Text="下一題" CommandName="SwitchViewByID" CommandArgument="View3" />
            </asp:View>
            <asp:View ID="View3" runat="server">
                第三題：2+4*6=<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                &nbsp;<asp:Button ID="Button4" runat="server" Text="上一題" CommandName="SwitchViewByID" CommandArgument="View2" />
                &nbsp;<asp:Button ID="Button5" runat="server" Text="下一題" CommandName="SwitchViewByID" CommandArgument="View4" />
            </asp:View>
            <asp:View ID="View4" runat="server">
                第四題：2*3+6/2=<asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                &nbsp;<asp:Button ID="Button6" runat="server" Text="上一題" CommandName="SwitchViewByID" CommandArgument="View3" />
                &nbsp;<asp:Button ID="Button7" runat="server" Text="下一題" CommandName="SwitchViewByID" CommandArgument="View5" />
            </asp:View>
            <asp:View ID="View5" runat="server">
                第五題：3*(5+2)/7=<asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
                &nbsp;<asp:Button ID="Button8" runat="server" Text="上一題" CommandName="SwitchViewByID" CommandArgument="View4" />
                &nbsp;<asp:Button ID="Button9" runat="server" Text="送出" OnClick="Button9_Click" />
            </asp:View>
            <asp:View ID="View6" runat="server">
                <asp:Label ID="lblResult" runat="server" Text=""></asp:Label>
            </asp:View>
        </asp:MultiView>
        <div>
        </div>
    </form>
</body>
</html>
