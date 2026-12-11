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

            
            <asp:Label ID="Label1" runat="server" Text="寫入字串:" ForeColor="Blue"></asp:Label><br />
            <asp:TextBox ID="txtinput" runat="server" Rows="5" TextMode="MultiLine" Width="291px" Height="86px"></asp:TextBox>
            <br />
            <asp:Button ID="btncheck" runat="server" Text="檢查檔案" OnClick="btncheck_Click" Width="132px" />
            &nbsp;<asp:Button ID="btnwrite" runat="server" Text="寫入資料" OnClick="btnwrite_Click" />
            &nbsp;<asp:Button ID="btnread" runat="server" Text="讀取資料" OnClick="btnread_Click" />
            <br />
            <asp:Label ID="lbloutput" runat="server" Text="" ForeColor="Red"></asp:Label>
        </div>
    </form>
</body>
</html>
