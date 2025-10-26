Imports MySql.Data.MySqlClient
Imports System.Web.Configuration

Public Class Login
    Inherits System.Web.UI.Page

    ' ✅ MySQL connection string
    Dim conn As New MySqlConnection("server=localhost;userid=root;password=cinematicket;database=account_db;SslMode=none;AllowPublicKeyRetrieval=True")

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        ' Optional: clear message when page reloads
        lblMsg.Text = ""
    End Sub

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs) Handles btnLogin.Click
        lblMsg.Text = ""

        If txtUsername.Text.Trim() = "" OrElse txtPassword.Text.Trim() = "" Then
            lblMsg.Text = "⚠ Please enter username and password!"
            Exit Sub
        End If

        Try
            conn.Open()

            Dim cmd As New MySqlCommand("SELECT * FROM users WHERE username=@u AND password=@p", conn)
            cmd.Parameters.AddWithValue("@u", txtUsername.Text.Trim())
            cmd.Parameters.AddWithValue("@p", txtPassword.Text.Trim())

            Dim dr As MySqlDataReader = cmd.ExecuteReader()

            If dr.HasRows Then
                Session("username") = txtUsername.Text
                Response.Redirect("Home.aspx")
            Else
                lblMsg.Text = "❌ Invalid username or password!"
            End If

            dr.Close()
            conn.Close()
        Catch ex As Exception
            lblMsg.Text = "Error: " & ex.Message
        End Try
    End Sub
End Class
