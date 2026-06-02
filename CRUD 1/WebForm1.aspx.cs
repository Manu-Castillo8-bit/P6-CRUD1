using System;
using System.Web.UI.WebControls;

namespace CRUD_1
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        // Validaciones adicionales antes de insertar
        protected void SqlDataSource1_Inserting(object sender, System.Web.UI.WebControls.SqlDataSourceCommandEventArgs e)
        {
            // Validación extra del lado del servidor
            string nombre = e.Command.Parameters["@Nombre"].Value.ToString();
            decimal sueldo = Convert.ToDecimal(e.Command.Parameters["@Sueldo"].Value);

            if (string.IsNullOrWhiteSpace(nombre) || nombre.Length < 3)
            {
                e.Cancel = true;
                Response.Write("<script>alert('El nombre debe tener al menos 3 caracteres');</script>");
            }

            if (sueldo < 1000 || sueldo > 50000)
            {
                e.Cancel = true;
                Response.Write("<script>alert('El sueldo debe estar entre $1,000 y $50,000');</script>");
            }
        }

        // Validaciones adicionales antes de actualizar
        protected void SqlDataSource1_Updating(object sender, System.Web.UI.WebControls.SqlDataSourceCommandEventArgs e)
        {
            string nombre = e.Command.Parameters["@Nombre"].Value.ToString();
            decimal sueldo = Convert.ToDecimal(e.Command.Parameters["@Sueldo"].Value);

            if (string.IsNullOrWhiteSpace(nombre) || nombre.Length < 3)
            {
                e.Cancel = true;
                Response.Write("<script>alert('El nombre debe tener al menos 3 caracteres');</script>");
            }

            if (sueldo < 1000 || sueldo > 50000)
            {
                e.Cancel = true;
                Response.Write("<script>alert('El sueldo debe estar entre $1,000 y $50,000');</script>");
            }
        }

        protected void ListView1_ItemInserting(object sender, ListViewInsertEventArgs e)
        {
            // Validación adicional desde el ListView
            TextBox txtNombre = (TextBox)e.Item.FindControl("txtNombreInsert");
            TextBox txtSueldo = (TextBox)e.Item.FindControl("txtSueldoInsert");

            if (txtNombre != null && string.IsNullOrWhiteSpace(txtNombre.Text))
            {
                e.Cancel = true;
            }
        }

        protected void ListView1_ItemUpdating(object sender, ListViewUpdateEventArgs e)
        {
            // Validación adicional para actualización
            string nombre = e.NewValues["Nombre"].ToString();
            decimal sueldo = Convert.ToDecimal(e.NewValues["Sueldo"]);

            if (string.IsNullOrWhiteSpace(nombre) || nombre.Length < 3)
            {
                e.Cancel = true;
            }
        }
    }
}