<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Rectangulos_20135798.aspx.cs" Inherits="CrudRectangulos_20135798.Rectangulos_20135798" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Cálculo Geométrico de Rectángulos - NIE 20135798</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { 
            background-color: #0b0c10; 
            color: #c5c6c7; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* Títulos e información superior */
        .main-title {
            color: #ffffff;
            font-weight: 800;
            letter-spacing: -0.5px;
        }

        /* Panel lateral para la inserción (Estructura fija) */
        .sticky-sidebar {
            background-color: #1f2833;
            border: 1px solid #45a29e;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.4);
        }

        /* Tarjetas de visualización para los registros (Layout asimétrico) */
        .geometry-card {
            background-color: #151a21;
            border: 1px solid #2f3c4f;
            border-radius: 12px;
            padding: 20px;
            transition: transform 0.2s, border-color 0.2s;
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .geometry-card:hover {
            transform: translateY(-4px);
            border-color: #66fcf1;
        }

        /* Bloques contenedores de resultados calculados */
        .calc-box {
            background-color: #0b0c10;
            border-radius: 8px;
            padding: 10px;
            text-align: center;
            border: 1px solid #1f2833;
        }
        .calc-value {
            display: block;
            font-family: 'Courier New', Courier, monospace;
            font-size: 1.3rem;
            font-weight: bold;
            color: #66fcf1;
        }
        .calc-label {
            font-size: 0.75rem;
            text-transform: uppercase;
            color: #85929E;
            letter-spacing: 1px;
        }

        /* Campos de texto del formulario */
        .form-control { 
            background-color: #0b0c10; 
            color: #ffffff; 
            border: 1px solid #45a29e; 
            border-radius: 6px;
            padding: 10px;
        }
        .form-control:focus { 
            background-color: #0b0c10; 
            color: #ffffff; 
            border-color: #66fcf1; 
            box-shadow: 0 0 8px rgba(102, 252, 241, 0.2); 
        }

        /* Botones personalizados */
        .btn-custom-primary {
            background-color: #45a29e;
            color: #ffffff;
            font-weight: 600;
            border: none;
            border-radius: 6px;
            padding: 10px;
            width: 100%;
            transition: background 0.2s;
        }
        .btn-custom-primary:hover {
            background-color: #66fcf1;
            color: #0b0c10;
        }

        .btn-card-action {
            font-size: 0.8rem;
            font-weight: 600;
            padding: 5px 12px;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container my-5">

            <%-- ENCABEZADO MINIMALISTA DE LA PÁGINA --%>
            <div class="row mb-5 border-bottom border-secondary pb-3">
                <div class="col-md-8">
                    <h1 class="main-title mb-1">Área de Cálculo Geométrico</h1>
                    <p class="text-secondary m-0">Castro xd</p>
                </div>
                <div class="col-md-4 text-md-end d-flex align-items-center justify-content-md-end mt-2 mt-md-0">
                    <span class="badge bg-dark text-light border border-secondary p-2">Módulo Automatizado</span>
                </div>
            </div>

            <%-- ====================== CONFIGURACIÓN DE ORIGEN DE DATOS ====================== --%>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
                SelectCommand="SELECT Id, Descripcion, Base, Altura,
                                 2 * (Base + Altura)  AS Perimetro,
                                 Base * Altura        AS Superficie
                               FROM Rectangulos"
                InsertCommand="INSERT INTO Rectangulos (Descripcion, Base, Altura)
                               VALUES (@Descripcion, @Base, @Altura)"
                UpdateCommand="UPDATE Rectangulos SET Descripcion=@Descripcion, Base=@Base, Altura=@Altura
                               WHERE Id=@Id"
                DeleteCommand="DELETE FROM Rectangulos WHERE Id=@Id">
                <InsertParameters>
                    <asp:Parameter Name="Descripcion" Type="String" />
                    <asp:Parameter Name="Base" Type="Decimal" />
                    <asp:Parameter Name="Altura" Type="Decimal" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="Descripcion" Type="String" />
                    <asp:Parameter Name="Base" Type="Decimal" />
                    <asp:Parameter Name="Altura" Type="Decimal" />
                    <asp:Parameter Name="Id" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="Id" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <%-- DISTRIBUCIÓN DEL ESPACIO (DIFERENTE POSICIONAMIENTO) --%>
            <div class="row g-4">
                
                <asp:ListView ID="ListView1" runat="server" DataSourceID="SqlDataSource1"
                    DataKeyNames="Id" InsertItemPosition="LastItem">

                    <LayoutTemplate>
                        <%-- PANEL IZQUIERDO: Espacio asignado de forma directa al formulario de inserción --%>
                        <div class="col-lg-4">
                            <div class="sticky-sidebar">
                                <h4 class="text-white mb-3 fw-bold">Nuevo Rectángulo</h4>
                                <p class="small text-white-50 mb-4">Ingresa las dimensiones para procesar los cálculos de perímetro y superficie automáticamente en el catálogo.</p>
                                
                                <div id="insertFormPlace" runat="server">
                                    <%-- Aquí se posicionará el InsertItemTemplate automáticamente --%>
                                </div>
                            </div>
                        </div>

                        <%-- PANEL DERECHO: Catálogo Grid donde se renderizan las tarjetas generadas --%>
                        <div class="col-lg-8">
                            <h4 class="text-white mb-3 fw-bold">Registros Procesados</h4>
                            <div class="row g-3">
                                <div runat="server" id="itemPlaceholder" />
                            </div>
                        </div>
                    </LayoutTemplate>

                    <ItemTemplate>
                        <div class="col-md-6">
                            <div class="geometry-card">
                                <div>
                                    <div class="d-flex justify-content-between align-items-start mb-2">
                                        <h5 class="text-white fw-bold m-0"><%# Eval("Descripcion") %></h5>
                                        <span class="badge bg-secondary small">ID: <%# Eval("Id") %></span>
                                    </div>
                                    <div class="text-white-50 small mb-3">
                                        Dimensiones base: <strong><%# Eval("Base", "{0:N2}") %></strong> de base × <strong><%# Eval("Altura", "{0:N2}") %></strong> de altura.
                                    </div>
                                </div>

                                <div class="row g-2 my-2">
                                    <div class="col-6">
                                        <div class="calc-box">
                                            <span class="calc-value"><%# Eval("Perimetro", "{0:N2}") %></span>
                                            <span class="calc-label">Perímetro</span>
                                        </div>
                                    </div>
                                    <div class="col-6">
                                        <div class="calc-box">
                                            <span class="calc-value"><%# Eval("Superficie", "{0:N2}") %></span>
                                            <span class="calc-label">Superficie</span>
                                        </div>
                                    </div>
                                </div>

                                <div class="d-flex gap-2 justify-content-end mt-3 pt-2 border-top border-dark">
                                    <asp:Button ID="btnEditar" runat="server" CommandName="Edit"
                                        Text="Modificar" CssClass="btn btn-sm btn-outline-info btn-card-action" />
                                    <asp:Button ID="btnEliminar" runat="server" CommandName="Delete"
                                        Text="Remover" CssClass="btn btn-sm btn-outline-danger btn-card-action"
                                        OnClientClick="return confirm('¿Eliminar de forma permanente este elemento geométrico?');" />
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>

                    <EditItemTemplate>
                        <div class="col-md-6">
                            <div class="geometry-card" style="border-color: #45a29e; background-color: #1c232d;">
                                <div>
                                    <h5 class="text-info fw-bold mb-3">Modificando Elemento</h5>
                                    
                                    <div class="mb-2">
                                        <label class="form-label small text-white-50 m-0">Descripción</label>
                                        <asp:TextBox ID="txtDescripcion" runat="server" Text='<%# Bind("Descripcion") %>' CssClass="form-control form-control-sm" />
                                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDescripcion"
                                            ValidationGroup="edit" Display="Dynamic" CssClass="text-danger small fw-bold d-block mt-1"
                                            ErrorMessage="Obligatorio" />
                                    </div>

                                    <div class="row g-2 mb-2">
                                        <div class="col-6">
                                            <label class="form-label small text-white-50 m-0">Base</label>
                                            <asp:TextBox ID="txtBase" runat="server" Text='<%# Bind("Base") %>' CssClass="form-control form-control-sm text-center" />
                                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtBase"
                                                ValidationGroup="edit" Display="Dynamic" CssClass="text-danger small fw-bold d-block mt-1"
                                                ErrorMessage="Requerido" />
                                            <asp:CompareValidator runat="server" ControlToValidate="txtBase"
                                                ValidationGroup="edit" Operator="GreaterThan" ValueToCompare="0" Type="Currency"
                                                Display="Dynamic" CssClass="text-danger small fw-bold d-block mt-1"
                                                ErrorMessage="Debe ser > 0" />
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label small text-white-50 m-0">Altura</label>
                                            <asp:TextBox ID="txtAltura" runat="server" Text='<%# Bind("Altura") %>' CssClass="form-control form-control-sm text-center" />
                                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtAltura"
                                                ValidationGroup="edit" Display="Dynamic" CssClass="text-danger small fw-bold d-block mt-1"
                                                ErrorMessage="Requerido" />
                                            <asp:CompareValidator runat="server" ControlToValidate="txtAltura"
                                                ValidationGroup="edit" Operator="GreaterThan" ValueToCompare="0" Type="Currency"
                                                Display="Dynamic" CssClass="text-danger small fw-bold d-block mt-1"
                                                ErrorMessage="Debe ser > 0" />
                                        </div>
                                    </div>
                                </div>

                                <div class="d-flex gap-2 justify-content-end mt-3">
                                    <asp:Button ID="btnActualizar" runat="server" CommandName="Update"
                                        Text="Guardar" CssClass="btn btn-sm btn-success btn-card-action" ValidationGroup="edit" />
                                    <asp:Button ID="btnCancelar" runat="server" CommandName="Cancel"
                                        Text="Descartar" CssClass="btn btn-sm btn-outline-light btn-card-action" CausesValidation="false" />
                                </div>
                            </div>
                        </div>
                    </EditItemTemplate>

                    <InsertItemTemplate>
                        <%-- Renderizado interno personalizado: Redirige los controles de inserción al bloque lateral --%>
                        <div class="mb-3">
                            <label class="form-label text-white-50 small mb-1">Nombre o Etiqueta</label>
                            <asp:TextBox ID="txtDescripcionInsert" runat="server" Text='<%# Bind("Descripcion") %>'
                                CssClass="form-control" placeholder="Ej: Rectángulo Principal" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDescripcionInsert"
                                ValidationGroup="insert" Display="Dynamic" CssClass="text-warning small fw-bold d-block mt-1"
                                ErrorMessage="La descripción es requerida" />
                        </div>

                        <div class="row g-3 mb-4">
                            <div class="col-6">
                                <label class="form-label text-white-50 small mb-1">Valor Base</label>
                                <asp:TextBox ID="txtBaseInsert" runat="server" Text='<%# Bind("Base") %>'
                                    CssClass="form-control text-center" placeholder="0.00" />
                                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtBaseInsert"
                                    ValidationGroup="insert" Display="Dynamic" CssClass="text-warning small fw-bold d-block mt-1"
                                    ErrorMessage="Requerido" />
                                <asp:CompareValidator runat="server" ControlToValidate="txtBaseInsert"
                                    ValidationGroup="insert" Operator="GreaterThan" ValueToCompare="0" Type="Currency"
                                    Display="Dynamic" CssClass="text-warning small fw-bold d-block mt-1"
                                    ErrorMessage="Debe ser > 0" />
                            </div>
                            <div class="col-6">
                                <label class="form-label text-white-50 small mb-1">Valor Altura</label>
                                <asp:TextBox ID="txtAlturaInsert" runat="server" Text='<%# Bind("Altura") %>'
                                    CssClass="form-control text-center" placeholder="0.00" />
                                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtAlturaInsert"
                                    ValidationGroup="insert" Display="Dynamic" CssClass="text-warning small fw-bold d-block mt-1"
                                    ErrorMessage="Requerido" />
                                <asp:CompareValidator runat="server" ControlToValidate="txtAlturaInsert"
                                    ValidationGroup="insert" Operator="GreaterThan" ValueToCompare="0" Type="Currency"
                                    Display="Dynamic" CssClass="text-warning small fw-bold d-block mt-1"
                                    ErrorMessage="Debe ser > 0" />
                            </div>
                        </div>

                        <div class="d-flex gap-2">
                            <asp:Button ID="btnInsertar" runat="server" CommandName="Insert"
                                Text="Registrar Geometría" CssClass="btn-custom-primary" ValidationGroup="insert" />
                        </div>
                    </InsertItemTemplate>

                </asp:ListView>

            </div>
        </div>
    </form>
</body>
</html>