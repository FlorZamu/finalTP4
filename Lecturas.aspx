<%@ Page Title="ABM de Lecturas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Lecturas.aspx.cs" Inherits="FinalTP4.Lecturas" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h2>ABM de Lecturas</h2>

    <table>
        <tr>
            <td>Medidor:</td>
            <td>
                <%-- DropDownList que toma los datos de la tabla Medidores --%>
                <asp:DropDownList ID="ddlMedidor" runat="server"
                    DataSourceID="SqlDataSourceMedidores"
                    DataTextField="domicilio"
                    DataValueField="id">
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td>Consumo (kWh):</td>
            <td>
                <asp:TextBox ID="txtKwh" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvKwh" runat="server"
                    ControlToValidate="txtKwh"
                    ErrorMessage="Ingrese los kWh"
                    CssClass="error" Display="Dynamic">
                </asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td>Fecha:</td>
            <td>
                <asp:TextBox ID="txtFecha" runat="server" TextMode="Date"></asp:TextBox>
                <%-- Control de validacion especifico de ASP.NET: campo requerido --%>
                <asp:RequiredFieldValidator ID="rfvFecha" runat="server"
                    ControlToValidate="txtFecha"
                    ErrorMessage="La fecha es obligatoria"
                    CssClass="error" Display="Dynamic">
                </asp:RequiredFieldValidator>
            </td>
        </tr>
    </table>

    <br />
    <asp:Button ID="btnAlta" runat="server" Text="Alta" OnClick="btnAlta_Click" />
    <asp:Button ID="btnBaja" runat="server" Text="Baja" OnClick="btnBaja_Click" CausesValidation="false" />
    <asp:Button ID="btnModificar" runat="server" Text="Modificación" OnClick="btnModificar_Click" />
    <br /><br />
    <asp:Label ID="lblMensaje" runat="server"></asp:Label>
    <br /><br />

    <%-- GridView con boton Seleccionar. DataKeyNames guarda los datos de cada fila --%>
    <asp:GridView ID="gvLecturas" runat="server"
        DataSourceID="SqlDataSourceLecturas"
        AutoGenerateColumns="False"
        AutoGenerateSelectButton="True"
        DataKeyNames="id,idMedidor,kwh,fecha"
        OnSelectedIndexChanged="gvLecturas_SelectedIndexChanged"
        CellPadding="5">
        <Columns>
            <asp:BoundField DataField="id" HeaderText="ID" />
            <asp:BoundField DataField="domicilio" HeaderText="Medidor (Domicilio)" />
            <asp:BoundField DataField="kwh" HeaderText="kWh" />
            <asp:BoundField DataField="fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" />
        </Columns>
        <SelectedRowStyle BackColor="#D6EAF8" Font-Bold="True" />
        <HeaderStyle BackColor="#2c3e50" ForeColor="White" />
    </asp:GridView>

    <%-- Origen de datos de los medidores (para el DropDownList) --%>
    <asp:SqlDataSource ID="SqlDataSourceMedidores" runat="server"
        ConnectionString="<%$ ConnectionStrings:cadena %>"
        SelectCommand="SELECT id, domicilio FROM Medidores ORDER BY domicilio">
    </asp:SqlDataSource>

    <%-- Origen de datos de las lecturas con las 4 operaciones: Select, Insert, Update, Delete --%>
    <asp:SqlDataSource ID="SqlDataSourceLecturas" runat="server"
        ConnectionString="<%$ ConnectionStrings:cadena %>"
        SelectCommand="SELECT L.id, L.idMedidor, M.domicilio, L.kwh, L.fecha
                       FROM Lecturas L INNER JOIN Medidores M ON L.idMedidor = M.id
                       ORDER BY L.fecha DESC"
        InsertCommand="INSERT INTO Lecturas (idMedidor, kwh, fecha) VALUES (@idMedidor, @kwh, @fecha)"
        UpdateCommand="UPDATE Lecturas SET idMedidor = @idMedidor, kwh = @kwh, fecha = @fecha WHERE id = @id"
        DeleteCommand="DELETE FROM Lecturas WHERE id = @id">
        <InsertParameters>
            <asp:Parameter Name="idMedidor" Type="Int32" />
            <asp:Parameter Name="kwh" Type="Decimal" />
            <asp:Parameter Name="fecha" DbType="Date" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="idMedidor" Type="Int32" />
            <asp:Parameter Name="kwh" Type="Decimal" />
            <asp:Parameter Name="fecha" DbType="Date" />
            <asp:Parameter Name="id" Type="Int32" />
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="id" Type="Int32" />
        </DeleteParameters>
    </asp:SqlDataSource>

</asp:Content>
