<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="BeCivic.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="login-page-container">
        
        <!-- LEFT SIDE: ILLUSTRATION & TEXT -->
        <div class="left-panel">
            <h1>Together for <br /> a Better Community</h1>
            <p>Report issues. Track progress.<br />Build a better tomorrow.</p>
            
        </div>

        <!-- VERTICAL DIVIDER -->
        <div class="divider"></div>

        <!-- RIGHT SIDE: LOGIN FORM -->
        <div class="right-panel">
            <div class="login-card">
                <h2>LOGIN</h2>
                
                <div class="form-group">
                    <label>EMAIL</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input-field" placeholder="Enter your email"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>PASSWORD</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="input-field" TextMode="Password" placeholder="Enter password"></asp:TextBox>
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="LOGIN" CssClass="btn-login" OnClick="btnLogin_Click" />

                <div class="register-link">
                    Don't have an Account? <a href="Register.aspx">Register here</a>
                </div>
                
                <asp:Label ID="lblMsg" runat="server" CssClass="error-msg"></asp:Label>
            </div>
        </div>
    </div>

    <footer class="footer-bar">
        @BeCivic : Government of Jharkhand
    </footer>

    <style>
        body { margin: 0; padding: 0; font-family: 'Segoe UI', sans-serif; }
        
        .login-page-container {
            display: flex;
            height: 80vh;
            background: linear-gradient(to right, #a2c2e1, #4a90e2);
            align-items: center;
            justify-content: space-evenly;
            padding: 0 50px;
        }

        .left-panel { width: 40%; color: #004a99; }
        .left-panel h1 { font-size: 40px; line-height: 1.2; }
        .left-panel p { font-size: 18px; color: #333; }
        .illustration { width: 80%; margin-top: 20px; }

        .divider { width: 3px; height: 70%; background-color: #000; border-radius: 5px; }

        .right-panel { width: 40%; display: flex; justify-content: center; }

        .login-card {
            background-color: #f0f4ff;
            padding: 40px;
            border-radius: 15px;
            width: 100%;
            max-width: 400px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            text-align: center;
        }

        .login-card h2 { color: #2f66d0; font-size: 32px; margin-bottom: 30px; letter-spacing: 2px; }

        .form-group { text-align: left; margin-bottom: 20px; }
        .form-group label { font-weight: bold; display: block; margin-bottom: 5px; color: #333; }

        .input-field {
            width: 100%;
            padding: 12px;
            border: 2px solid #333;
            border-radius: 10px;
            font-size: 16px;
            box-sizing: border-box;
        }

        .btn-login {
            background-color: #2f66d0;
            color: white;
            border: none;
            padding: 12px 50px;
            font-size: 20px;
            font-weight: bold;
            border-radius: 10px;
            cursor: pointer;
            width: 100%;
            margin-top: 10px;
            transition: 0.3s;
        }

        .btn-login:hover { background-color: #1e4691; }

        .register-link { margin-top: 20px; font-weight: bold; }
        .register-link a { color: #2f66d0; text-decoration: none; }

        .error-msg { color: red; display: block; margin-top: 15px; font-weight: bold; }

        .footer-bar {
            background-color: #2f66d0;
            color: white;
            text-align: center;
            padding: 10px;
            position: fixed;
            bottom: 0;
            width: 100%;
            font-weight: bold;
        }
    </style>
</asp:Content>