<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="BeCivic.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="login-page-container">
        
        <!-- LEFT SIDE -->
        <div class="left-panel">
            <h1>Together for <br /> a Better Community</h1>
            <p>Report issues. Track progress.<br />Build a better tomorrow.</p>
            
        </div>

        <div class="divider"></div>

        <!-- RIGHT SIDE -->
        <div class="right-panel">
            <div class="login-card">
                <h2>REGISTER</h2>

                <div class="form-group">
                    <label>FULL NAME</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="input-field" placeholder="Enter your full name"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>EMAIL</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input-field" placeholder="Enter your email"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>PASSWORD</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="input-field" TextMode="Password" placeholder="Create password"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>CONFIRM PASSWORD</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="input-field" TextMode="Password" placeholder="Repeat password"></asp:TextBox>
                </div>

                <asp:Button ID="btnRegister" runat="server" Text="REGISTER"
                    CssClass="btn-login"
                    OnClick="btnRegister_Click" />

                <div class="register-link">
                    Already have an Account? <a href="Login.aspx">Login here</a>
                </div>

            </div>
        </div>
    </div>

    <!-- GLOBAL TOAST (USES MASTER STYLE SYSTEM) -->
    <div id="toast" class="toast"></div>

    <footer class="footer-bar">
        @BeCivic : Government of Jharkhand
    </footer>

    <style>
        .login-page-container {
            display: flex;
            height: 85vh;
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
            padding: 30px 40px;
            border-radius: 15px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            text-align: center;
        }

        .login-card h2 {
            color: #2f66d0;
            font-size: 32px;
            margin-bottom: 20px;
            letter-spacing: 2px;
            font-weight: bold;
        }

        .form-group { text-align: left; margin-bottom: 15px; }
        .form-group label { font-weight: bold; display: block; margin-bottom: 5px; }

        .input-field {
            width: 100%;
            padding: 10px;
            border: 2px solid #333;
            border-radius: 10px;
        }

        .btn-login {
            background-color: #2f66d0;
            color: white;
            border: none;
            padding: 12px;
            font-size: 20px;
            font-weight: bold;
            border-radius: 10px;
            cursor: pointer;
            width: 100%;
            margin-top: 10px;
        }

        .register-link { margin-top: 15px; font-weight: bold; }
        .register-link a { color: #2f66d0; text-decoration: none; }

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