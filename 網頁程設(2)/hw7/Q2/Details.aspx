<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Details.aspx.cs" Inherits="Details" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Pokemon] WHERE ([Id] = @Id)">
                <SelectParameters>
                    <asp:QueryStringParameter Name="Id" QueryStringField="Id" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" CellPadding="2" DataKeyNames="Id" DataSourceID="SqlDataSource1" ForeColor="Black" GridLines="None" Height="236px" Width="336px">
                <AlternatingRowStyle BackColor="PaleGoldenrod" />
                <EditRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
                <Fields>
                    <asp:BoundField DataField="Id" HeaderText="編號" ReadOnly="True" SortExpression="Id" />
                    <asp:BoundField DataField="Name" HeaderText="名稱" SortExpression="Name" />
                    <asp:BoundField DataField="Type" HeaderText="屬性" SortExpression="Type" />
                    <asp:BoundField DataField="Height" DataFormatString="{0}公分" HeaderText="身高" SortExpression="Height" />
                    <asp:BoundField DataField="Weight" DataFormatString="{0}公斤" HeaderText="體重" SortExpression="Weight" />
                    <asp:BoundField DataField="Skill" HeaderText="技能" SortExpression="Skill" />
                    <asp:ImageField DataImageUrlField="Id" DataImageUrlFormatString="images/{0}.jpg" HeaderText="寶可夢圖片">
                    </asp:ImageField>
                </Fields>
                <FooterStyle BackColor="Tan" />
                <HeaderStyle BackColor="Tan" Font-Bold="True" />
                <HeaderTemplate>
                    寶可夢圖鑑
                </HeaderTemplate>
                <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" HorizontalAlign="Center" />
            </asp:DetailsView>
            <br />
        </div>
    </form>
</body>
</html>
