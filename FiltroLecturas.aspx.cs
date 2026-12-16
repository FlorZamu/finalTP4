using System;

namespace FinalTP4
{
    public partial class FiltroLecturas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // No hace falta codigo: el filtrado lo resuelve el SqlDataSource
            // con un ControlParameter que lee el valor del DropDownList.
        }
    }
}
