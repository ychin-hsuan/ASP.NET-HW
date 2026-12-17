<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:ScriptManager ID="ScriptManager1" runat="server">
            </asp:ScriptManager>
            <asp:Label ID="lblloadtime" runat="server" Text=""></asp:Label>
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    請輸入想要查詢的 Pokemon ID：<asp:TextBox ID="txtID" runat="server"></asp:TextBox>
                    <br />
                    <br />
                    <asp:Button ID="btn" runat="server" Text="輸入" Height="24px" OnClick="btn_Click" />
                    <br />
                    <asp:Label ID="lblsearchtime" runat="server" Text="" ForeColor="Blue"></asp:Label>
                    <br />
                    <asp:Label ID="lblresult" runat="server" Text="" ForeColor="Blue"></asp:Label>
                </ContentTemplate>
            </asp:UpdatePanel>
            <br />
        </div>
    </form>
</body>
</html>
