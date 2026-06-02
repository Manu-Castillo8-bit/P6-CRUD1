<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="CRUD_1.WebForm1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>CRUD de Empleados - Sistema de Gestión</title>
    
    <!-- Bootstrap 5 CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" />
    
    <!-- Font Awesome para íconos (opcional pero mejora la apariencia) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    
    <!-- Estilos personalizados -->
    <style>
        body {
            background-color: #f8f9fa;
            padding: 20px;
        }
        
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
        
        .page-title {
            color: #0d6efd;
            border-left: 5px solid #0d6efd;
            padding-left: 15px;
            margin-bottom: 25px;
        }
        
        .table-responsive {
            margin-top: 20px;
        }
        
        .table th {
            background-color: #0d6efd;
            color: white;
            text-align: center;
            vertical-align: middle;
        }
        
        .table td {
            text-align: center;
            vertical-align: middle;
        }
        
        .btn-sm {
            margin: 0 3px;
        }
        
        .insert-form {
            background-color: #e7f1ff;
            border-radius: 10px;
            padding: 15px;
            margin-top: 20px;
        }
        
        .insert-form h5 {
            color: #0d6efd;
            margin-bottom: 15px;
        }
        
        .validation-summary {
            background-color: #f8d7da;
            border: 1px solid #f5c2c7;
            border-radius: 8px;
            padding: 10px;
            margin-bottom: 20px;
            color: #842029;
        }
        
        .field-validation-error {
            color: #dc3545;
            font-size: 0.875em;
            display: block;
            margin-top: 5px;
        }
        
        .table tbody tr:hover {
            background-color: #f8f9fa;
            transition: all 0.3s ease;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="main-container">
            <!-- Título Principal -->
            <h2 class="page-title">
                <i class="fas fa-users"></i> CRUD de Empleados
            </h2>
            
            <form id="form1" runat="server">
                <!-- Resumen de Validación -->
                <asp:ValidationSummary ID="ValidationSummary1" runat="server" 
                    CssClass="validation-summary" 
                    HeaderText="<i class='fas fa-exclamation-triangle'></i> Por favor corrige los siguientes errores:" 
                    ShowMessageBox="false" 
                    ShowSummary="true" />
                
                <!-- SqlDataSource -->
                <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                    ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
                    SelectCommand="SELECT * FROM Empleados ORDER BY Id DESC"
                    InsertCommand="INSERT INTO Empleados (Nombre, Cargo, Sueldo) VALUES (@Nombre, @Cargo, @Sueldo)"
                    UpdateCommand="UPDATE Empleados SET Nombre=@Nombre, Cargo=@Cargo, Sueldo=@Sueldo WHERE Id=@Id"
                    DeleteCommand="DELETE FROM Empleados WHERE Id=@Id"
                    OnInserting="SqlDataSource1_Inserting"
                    OnUpdating="SqlDataSource1_Updating">
                    
                    <InsertParameters>
                        <asp:Parameter Name="Nombre" Type="String" />
                        <asp:Parameter Name="Cargo" Type="String" />
                        <asp:Parameter Name="Sueldo" Type="Decimal" />
                    </InsertParameters>
                    
                    <UpdateParameters>
                        <asp:Parameter Name="Nombre" Type="String" />
                        <asp:Parameter Name="Cargo" Type="String" />
                        <asp:Parameter Name="Sueldo" Type="Decimal" />
                        <asp:Parameter Name="Id" Type="Int32" />
                    </UpdateParameters>
                    
                    <DeleteParameters>
                        <asp:Parameter Name="Id" Type="Int32" />
                    </DeleteParameters>
                </asp:SqlDataSource>
                
                <!-- ListView con Bootstrap -->
                <div class="table-responsive">
                    <asp:ListView ID="ListView1" runat="server" 
                        DataSourceID="SqlDataSource1"
                        DataKeyNames="Id" 
                        InsertItemPosition="LastItem"
                        OnItemInserting="ListView1_ItemInserting"
                        OnItemUpdating="ListView1_ItemUpdating">
                        
                        <LayoutTemplate>
                            <table class="table table-bordered table-hover">
                                <thead>
                                    <tr class="table-primary">
                                        <th style="width: 25%"><i class="fas fa-user"></i> Nombre</th>
                                        <th style="width: 25%"><i class="fas fa-briefcase"></i> Cargo</th>
                                        <th style="width: 25%"><i class="fas fa-dollar-sign"></i> Sueldo</th>
                                        <th style="width: 25%"><i class="fas fa-cogs"></i> Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr runat="server" id="itemPlaceholder" />
                                </tbody>
                            </table>
                        </LayoutTemplate>
                        
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("Nombre") %></td>
                                <td><%# Eval("Cargo") %></td>
                                <td>
                                    <span class="badge bg-success">
                                        <%# String.Format("{0:C}", Eval("Sueldo")) %>
                                    </span>
                                </td>
                                <td>
                                    <asp:Button ID="btnEditar" runat="server" 
                                        CommandName="Edit" 
                                        CssClass="btn btn-warning btn-sm"
                                        Text="✏️ Editar" />
                                    
                                    <asp:Button ID="btnEliminar" runat="server" 
                                        CommandName="Delete" 
                                        CssClass="btn btn-danger btn-sm"
                                        Text="🗑️ Eliminar"
                                        OnClientClick="return confirm('¿Estás seguro de eliminar este empleado?');" />
                                </td>
                            </tr>
                        </ItemTemplate>
                        
                        <EditItemTemplate>
                            <tr class="table-warning">
                                <td>
                                    <asp:TextBox ID="txtNombre" runat="server" 
                                        CssClass="form-control form-control-sm"
                                        Text='<%# Bind("Nombre") %>' />
                                    <asp:RequiredFieldValidator ID="rfvNombreEdit" runat="server"
                                        ControlToValidate="txtNombre"
                                        CssClass="field-validation-error"
                                        ErrorMessage="El nombre es obligatorio"
                                        Display="Dynamic"
                                        ValidationGroup="EditGroup">⚠️ El nombre es requerido</asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="revNombreEdit" runat="server"
                                        ControlToValidate="txtNombre"
                                        CssClass="field-validation-error"
                                        ValidationExpression="^[a-zA-ZáéíóúñÁÉÍÓÚÑ\s]{3,50}$"
                                        ErrorMessage="El nombre debe tener entre 3 y 50 letras"
                                        Display="Dynamic"
                                        ValidationGroup="EditGroup">⚠️ Solo letras (mínimo 3)</asp:RegularExpressionValidator>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtCargo" runat="server" 
                                        CssClass="form-control form-control-sm"
                                        Text='<%# Bind("Cargo") %>' />
                                    <asp:RequiredFieldValidator ID="rfvCargoEdit" runat="server"
                                        ControlToValidate="txtCargo"
                                        CssClass="field-validation-error"
                                        ErrorMessage="El cargo es obligatorio"
                                        Display="Dynamic"
                                        ValidationGroup="EditGroup">⚠️ El cargo es requerido</asp:RequiredFieldValidator>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtSueldo" runat="server" 
                                        CssClass="form-control form-control-sm"
                                        Text='<%# Bind("Sueldo") %>' 
                                        TextMode="Number" 
                                        Step="100" />
                                    <asp:RequiredFieldValidator ID="rfvSueldoEdit" runat="server"
                                        ControlToValidate="txtSueldo"
                                        CssClass="field-validation-error"
                                        ErrorMessage="El sueldo es obligatorio"
                                        Display="Dynamic"
                                        ValidationGroup="EditGroup">⚠️ El sueldo es requerido</asp:RequiredFieldValidator>
                                    <asp:RangeValidator ID="rvSueldoEdit" runat="server"
                                        ControlToValidate="txtSueldo"
                                        CssClass="field-validation-error"
                                        Type="Double"
                                        MinimumValue="1000"
                                        MaximumValue="50000"
                                        ErrorMessage="El sueldo debe estar entre $1,000 y $50,000"
                                        Display="Dynamic"
                                        ValidationGroup="EditGroup">⚠️ Sueldo entre $1,000 y $50,000</asp:RangeValidator>
                                </td>
                                <td>
                                    <asp:Button ID="btnActualizar" runat="server" 
                                        CommandName="Update" 
                                        CssClass="btn btn-success btn-sm"
                                        Text="💾 Actualizar"
                                        ValidationGroup="EditGroup" />
                                    
                                    <asp:Button ID="btnCancelar" runat="server" 
                                        CommandName="Cancel" 
                                        CssClass="btn btn-secondary btn-sm"
                                        Text="❌ Cancelar" />
                                </td>
                            </tr>
                        </EditItemTemplate>
                        
                        <InsertItemTemplate>
                            <tr class="table-success insert-form-bg">
                                <td colspan="4">
                                    <div class="insert-form">
                                        <h5><i class="fas fa-plus-circle"></i> Agregar Nuevo Empleado</h5>
                                        <div class="row">
                                            <div class="col-md-4">
                                                <label class="form-label">Nombre:</label>
                                                <asp:TextBox ID="txtNombreInsert" runat="server" 
                                                    CssClass="form-control"
                                                    Text='<%# Bind("Nombre") %>' 
                                                    placeholder="Ingrese el nombre completo" />
                                                <asp:RequiredFieldValidator ID="rfvNombreInsert" runat="server"
                                                    ControlToValidate="txtNombreInsert"
                                                    CssClass="field-validation-error"
                                                    ErrorMessage="El nombre es obligatorio"
                                                    Display="Dynamic"
                                                    ValidationGroup="InsertGroup">⚠️ El nombre es requerido</asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="revNombreInsert" runat="server"
                                                    ControlToValidate="txtNombreInsert"
                                                    CssClass="field-validation-error"
                                                    ValidationExpression="^[a-zA-ZáéíóúñÁÉÍÓÚÑ\s]{3,50}$"
                                                    ErrorMessage="El nombre debe tener entre 3 y 50 letras"
                                                    Display="Dynamic"
                                                    ValidationGroup="InsertGroup">⚠️ Solo letras (mínimo 3)</asp:RegularExpressionValidator>
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">Cargo:</label>
                                                <asp:TextBox ID="txtCargoInsert" runat="server" 
                                                    CssClass="form-control"
                                                    Text='<%# Bind("Cargo") %>' 
                                                    placeholder="Ej: Ingeniero, Gerente" />
                                                <asp:RequiredFieldValidator ID="rfvCargoInsert" runat="server"
                                                    ControlToValidate="txtCargoInsert"
                                                    CssClass="field-validation-error"
                                                    ErrorMessage="El cargo es obligatorio"
                                                    Display="Dynamic"
                                                    ValidationGroup="InsertGroup">⚠️ El cargo es requerido</asp:RequiredFieldValidator>
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">Sueldo:</label>
                                                <asp:TextBox ID="txtSueldoInsert" runat="server" 
                                                    CssClass="form-control"
                                                    Text='<%# Bind("Sueldo") %>' 
                                                    TextMode="Number" 
                                                    Step="100"
                                                    placeholder="Ingrese el sueldo" />
                                                <asp:RequiredFieldValidator ID="rfvSueldoInsert" runat="server"
                                                    ControlToValidate="txtSueldoInsert"
                                                    CssClass="field-validation-error"
                                                    ErrorMessage="El sueldo es obligatorio"
                                                    Display="Dynamic"
                                                    ValidationGroup="InsertGroup">⚠️ El sueldo es requerido</asp:RequiredFieldValidator>
                                                <asp:RangeValidator ID="rvSueldoInsert" runat="server"
                                                    ControlToValidate="txtSueldoInsert"
                                                    CssClass="field-validation-error"
                                                    Type="Double"
                                                    MinimumValue="1000"
                                                    MaximumValue="50000"
                                                    ErrorMessage="El sueldo debe estar entre $1,000 y $50,000"
                                                    Display="Dynamic"
                                                    ValidationGroup="InsertGroup">⚠️ Sueldo entre $1,000 y $50,000</asp:RangeValidator>
                                            </div>
                                        </div>
                                        <div class="row mt-3">
                                            <div class="col-md-12 text-end">
                                                <asp:Button ID="btnInsertar" runat="server" 
                                                    CommandName="Insert" 
                                                    CssClass="btn btn-primary"
                                                    Text="✅ Insertar Empleado"
                                                    ValidationGroup="InsertGroup" />
                                                
                                                <asp:Button ID="btnCancelarInsert" runat="server" 
                                                    CommandName="Cancel" 
                                                    CssClass="btn btn-secondary"
                                                    Text="❌ Cancelar" />
                                            </div>
                                        </div>
                                    </div>
                                </td>
                            </tr>
                        </InsertItemTemplate>
                        
                        <EmptyDataTemplate>
                            <div class="alert alert-info text-center">
                                <i class="fas fa-info-circle"></i> No hay empleados registrados. ¡Agrega uno nuevo!
                            </div>
                        </EmptyDataTemplate>
                        
                    </asp:ListView>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Bootstrap JS (opcional, para funcionalidades interactivas) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>