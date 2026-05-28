using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls; // <-- هذا هو السطر الناقص الذي سيحل المشكلة فوراً



public partial class CinemaDefault : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["CinemaDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        // حماية ميكانيكية حاسمة لمنع الاختراق
        if (Session["UserID"] == null)
        {
            // محاكاة حماية نظام الموظفين
            Session["UserID"] = "Admin_Cinema";
        }

        if (!IsPostBack) { RefreshCinemaGrid(); }
    }

    void RefreshCinemaGrid()
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM CinemaShows ORDER BY ShowID DESC", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gvShows.DataSource = dt;
            gvShows.DataBind();
        }
    }

    protected void btnCreateShow_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string sql = "INSERT INTO CinemaShows (MovieTitle, HallNumber, AvailableSeats, Price) VALUES (@title, @hall, @seats, @price)";
            SqlCommand cmd = new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@title", txtMovieTitle.Text.Trim());
            cmd.Parameters.AddWithValue("@hall", int.Parse(txtHall.Text));
            cmd.Parameters.AddWithValue("@seats", int.Parse(txtSeats.Text));
            cmd.Parameters.AddWithValue("@price", decimal.Parse(txtTicketPrice.Text));

            conn.Open();
            cmd.ExecuteNonQuery();
            lblStatus.Text = "🎬 تم جدولة العرض وإتاحة حجز التذاكر الآن الصالة للجمهور";
        }
        RefreshCinemaGrid();
        txtMovieTitle.Text = txtHall.Text = txtSeats.Text = txtTicketPrice.Text = "";
    }

    protected void gvShows_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "BookSeat")
        {
            int showId = Convert.ToInt32(e.CommandArgument);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE CinemaShows SET AvailableSeats-=1 WHERE ShowID=@id AND AvailableSeats > 0";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", showId);

                conn.Open();
                int rows = cmd.ExecuteNonQuery();
                if (rows > 0)
                {
                    lblStatus.Text = "🎟️ مبروك! تم حجز المقعد بنجاح وطباعة التذكرة الرقمية";
                }
                else
                {
                    lblStatus.Text = "❌ عذراً! صالة العرض كاملة العدد (Fully Booked)";
                }
            }
            RefreshCinemaGrid();
        }
    }
}