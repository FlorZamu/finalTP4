using System;
using System.Globalization;

namespace FinalTP4
{
    public partial class Lecturas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void gvLecturas_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlMedidor.SelectedValue = gvLecturas.SelectedDataKey["idMedidor"].ToString();
            txtKwh.Text = gvLecturas.SelectedDataKey["kwh"].ToString();

            DateTime fecha = Convert.ToDateTime(gvLecturas.SelectedDataKey["fecha"]);
            txtFecha.Text = fecha.ToString("yyyy-MM-dd");

            lblMensaje.Text = "";
        }

        protected void btnAlta_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            decimal kwh;
            DateTime fecha;
            if (!ValidarDatos(out kwh, out fecha)) return;

            try
            {
                SqlDataSourceLecturas.InsertParameters["idMedidor"].DefaultValue = ddlMedidor.SelectedValue;
                SqlDataSourceLecturas.InsertParameters["kwh"].DefaultValue = kwh.ToString();
                SqlDataSourceLecturas.InsertParameters["fecha"].DefaultValue = fecha.ToString("yyyy-MM-dd");
                SqlDataSourceLecturas.Insert();

                Mostrar("Lectura agregada correctamente.", false);
                Limpiar();
            }
            catch (Exception ex)
            {
                Mostrar("Error al agregar: " + ex.Message, true);
            }
        }

        protected void btnBaja_Click(object sender, EventArgs e)
        {
            if (gvLecturas.SelectedIndex < 0)
            {
                Mostrar("Seleccione una lectura de la grilla para eliminar.", true);
                return;
            }

            try
            {
                SqlDataSourceLecturas.DeleteParameters["id"].DefaultValue = gvLecturas.SelectedDataKey["id"].ToString();
                SqlDataSourceLecturas.Delete();

                Mostrar("Lectura eliminada correctamente.", false);
                Limpiar();
            }
            catch (Exception ex)
            {
                Mostrar("Error al eliminar: " + ex.Message, true);
            }
        }

        protected void btnModificar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            if (gvLecturas.SelectedIndex < 0)
            {
                Mostrar("Seleccione una lectura de la grilla para modificar.", true);
                return;
            }

            decimal kwh;
            DateTime fecha;
            if (!ValidarDatos(out kwh, out fecha)) return;

            try
            {
                SqlDataSourceLecturas.UpdateParameters["idMedidor"].DefaultValue = ddlMedidor.SelectedValue;
                SqlDataSourceLecturas.UpdateParameters["kwh"].DefaultValue = kwh.ToString();
                SqlDataSourceLecturas.UpdateParameters["fecha"].DefaultValue = fecha.ToString("yyyy-MM-dd");
                SqlDataSourceLecturas.UpdateParameters["id"].DefaultValue = gvLecturas.SelectedDataKey["id"].ToString();
                SqlDataSourceLecturas.Update();

                Mostrar("Lectura modificada correctamente.", false);
                Limpiar();
            }
            catch (Exception ex)
            {
                Mostrar("Error al modificar: " + ex.Message, true);
            }
        }

        private bool ValidarDatos(out decimal kwh, out DateTime fecha)
        {
            fecha = DateTime.MinValue;

            string texto = txtKwh.Text.Trim().Replace(",", ".");
            if (!decimal.TryParse(texto, NumberStyles.Number, CultureInfo.InvariantCulture, out kwh) || kwh < 0)
            {
                Mostrar("Los kWh deben ser un número válido (mayor o igual a 0).", true);
                return false;
            }

            if (!DateTime.TryParse(txtFecha.Text, out fecha))
            {
                Mostrar("La fecha ingresada no es válida.", true);
                return false;
            }

            if (string.IsNullOrEmpty(ddlMedidor.SelectedValue))
            {
                Mostrar("No hay medidores cargados.", true);
                return false;
            }

            return true;
        }

        private void Limpiar()
        {
            txtKwh.Text = "";
            txtFecha.Text = "";
            gvLecturas.SelectedIndex = -1;
            gvLecturas.DataBind();
        }

        private void Mostrar(string mensaje, bool esError)
        {
            lblMensaje.Text = mensaje;
            lblMensaje.CssClass = esError ? "error" : "ok";
        }
    }
}
