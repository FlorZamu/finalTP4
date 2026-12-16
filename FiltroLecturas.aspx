<%@ Page Title="Lecturas por Medidor" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FiltroLecturas.aspx.cs" Inherits="FinalTP4.FiltroLecturas" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h2>Lecturas por Medidor</h2>

    Medidor:
    <%-- AutoPostBack="true": al cambiar la opcion, la pagina se recarga y el GridView se filtra --%>
    <asp:DropDownList ID="ddlFiltroMedidor" runat="server"
        DataSourceID="SqlDataSourceMedidores"
        DataTextField="domicilio"
        DataValueField="id"
        AutoPostBack="True">
    </asp:DropDownList>

    <br /><br />

    <asp:GridView ID="gvFiltro" runat="server"
        DataSourceID="SqlDataSourceFiltro"
        AutoGenerateColumns="False"
        CellPadding="5"
        EmptyDataText="Este medidor no tiene lecturas cargadas.">
        <Columns>
            <asp:BoundField DataField="id" HeaderText="ID" />
            <asp:BoundField DataField="domicilio" HeaderText="Medidor (Domicilio)" />
            <asp:BoundField DataField="kwh" HeaderText="kWh" />
            <asp:BoundField DataField="fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" />
        </Columns>
        <HeaderStyle BackColor="#2c3e50" ForeColor="White" />
    </asp:GridView>

    <asp:SqlDataSource ID="SqlDataSourceMedidores" runat="server"
        ConnectionString="<%$ ConnectionStrings:cadena %>"
        SelectCommand="SELECT id, domicilio FROM Medidores ORDER BY domicilio">
    </asp:SqlDataSource>

    <%-- El parametro @idMedidor toma su valor directamente del DropDownList (ControlParameter) --%>
    <asp:SqlDataSource ID="SqlDataSourceFiltro" runat="server"
        ConnectionString="<%$ ConnectionStrings:cadena %>"
        SelectCommand="SELECT L.id, M.domicilio, L.kwh, L.fecha
                       FROM Lecturas L INNER JOIN Medidores M ON L.idMedidor = M.id
                       WHERE L.idMedidor = @idMedidor
                       ORDER BY L.fecha DESC">
        <SelectParameters>
            <asp:ControlParameter Name="idMedidor" ControlID="ddlFiltroMedidor"
                PropertyName="SelectedValue" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
