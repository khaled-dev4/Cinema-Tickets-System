<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CinemaDefault.aspx.cs" Inherits="CinemaDefault" %>
<!DOCTYPE html>
<html dir="rtl">
<head runat="server">
    <title>بوابة حجز تذاكر السينما</title>
    <style>
        body { font-family: 'Tahoma'; background-color: #1a1a2e; color: #fff; padding: 20px; }
        .cinema-card { background: #162447; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.5); max-width: 900px; margin: auto; }
        h2 { color: #e43f5a; border-bottom: 2px solid #e43f5a; padding-bottom: 10px; }
        .form-control { padding: 10px; background: #1f4068; border: 1px solid #e43f5a; color: white; border-radius: 4px; width: 100%; box-sizing: border-box; }
        .grid-layout { display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px; margin-bottom: 20px; }
        .btn-cinema { background: #e43f5a; color: white; padding: 12px; border: none; border-radius: 4px; font-weight: bold; cursor: pointer; width: 100%; }
        .cinema-table { width: 100%; border-collapse: collapse; margin-top: 25px; background: #1f4068; }
        .cinema-table th { background: #e43f5a; color: white; padding: 12px; }
        .cinema-table td { padding: 10px; border: 1px solid #162447; text-align: center; color: white; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="cinema-card">
            <h2>🎬 شباك الحجز الموحد لصالات السينما</h2>
            <asp:Label ID="lblStatus" runat="server" Font-Bold="true" ForeColor="Yellow"></asp:Label>
            
            <div class="grid-layout">
                <div>
                    <label>إسم الفيلم</label>
                    <asp:TextBox ID="txtMovieTitle" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div>
                    <label>رقم الصالة (Hall No)</label>
                    <asp:TextBox ID="txtHall" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                </div>
                <div>
                    <label>عدد التذاكر المتاحة بالصالة</label>
                    <asp:TextBox ID="txtSeats" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                </div>
                <div>
                    <label>سعر التذكرة الموحد</label>
                    <asp:TextBox ID="txtTicketPrice" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
            
            <asp:Button ID="btnCreateShow" runat="server" Text="➕ إدراج عرض فيلم جديد في السينما" CssClass="btn-cinema" OnClick="btnCreateShow_Click" />

            <asp:GridView ID="gvShows" runat="server" CssClass="cinema-table" AutoGenerateColumns="False" 
                DataKeyNames="ShowID" OnRowCommand="gvShows_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MovieTitle" HeaderText="الفيلم الحالي" />
                    <asp:BoundField DataField="HallNumber" HeaderText="رقم الصالة" />
                    <asp:BoundField DataField="AvailableSeats" HeaderText="المقاعد الشاغرة" />
                    <asp:BoundField DataField="Price" HeaderText="قيمة التذكرة" DataFormatString="{0:N0} ج.م" />
                    <asp:TemplateField HeaderText="قطع التذكرة">
                        <ItemTemplate>
                            <asp:Button ID="btnBook" runat="server" Text="🎫 حجز مقعد وإصدار التذكرة" CommandName="BookSeat" 
                                CommandArgument='<%# Eval("ShowID") %>' style="background:#162447; color:#e43f5a; border:1px solid #e43f5a; padding:5px; cursor:pointer;" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
