<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Home.aspx.vb" Inherits="VBLoginProject.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Home | VBLoginProject</title>
       <style>
       body {
           margin: 0;
           height: 100vh;
           display: flex;
           justify-content: center;
           align-items: center;
           background-color: #000; 
           font-family: Arial, sans-serif;
       }
         .card {
          background: #fff;
          padding: 40px;
          border-radius: 14px;
          box-shadow: 0 10px 30px rgba(0,0,0,0.15);
          text-align: center;
          width: 420px;
      }

       .container {
           background-color: #fff;
           border-radius: 12px;
           box-shadow: 0 4px 15px rgba(255, 255, 255, 0.1);
           padding: 40px;
           width: 320px;
           text-align: center;
       }

       h2 {
           margin-bottom: 20px;
           color: #111;
       }

       input[type="text"], input[type="password"] {
           width: 100%;
           padding: 10px;
           margin: 8px 0;
           border: 1px solid #ccc;
           border-radius: 6px;
           font-size: 14px;
       }

       .btn {
           width: 100%;
           padding: 10px;
           background-color: #000; 
           color: #fff;
           border: none;
           border-radius: 6px;
           cursor: pointer;
           transition: 0.3s;
           font-size: 15px;
       }

       .btn:hover {
           background-color: #333;
       }

       a {
           display: block;
           margin-top: 15px;
           color: #555;
           text-decoration: none;
           font-size: 14px;
       }

       a:hover {
           text-decoration: underline;
           color: #000;
       }
   </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card">
            <h2>Welcome, <asp:Label ID="lblUser" runat="server" Text=""></asp:Label>!</h2>
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn" />
        </div>
    </form>
</body>
</html>

