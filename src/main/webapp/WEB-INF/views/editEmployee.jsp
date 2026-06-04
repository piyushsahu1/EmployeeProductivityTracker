<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="com.app.entity.Employee" %>
<%!
String esc(String value) {
    if (value == null) return "";
    return value.replace("\\", "\\\\").replace("\"", "\\\"").replace("\r", "").replace("\n", "\\n");
}
%>
<%
Employee employee = (Employee) request.getAttribute("employee");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Edit Employee</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://unpkg.com/react@18/umd/react.development.js"></script>
<script src="https://unpkg.com/react-dom@18/umd/react-dom.development.js"></script>
<script src="https://unpkg.com/@babel/standalone/babel.min.js"></script>
</head>
<body class="bg-light">
<div id="root"></div>
<script type="text/babel">
const employee = {
  id: <%= employee != null ? employee.getId() : 0 %>,
  name: "<%= employee != null ? esc(employee.getName()) : "" %>",
  email: "<%= employee != null ? esc(employee.getEmail()) : "" %>",
  department: "<%= employee != null ? esc(employee.getDepartment()) : "" %>",
  role: "<%= employee != null ? esc(employee.getRole()) : "" %>",
  status: "<%= employee != null ? esc(employee.getStatus()) : "Active" %>"
};

function EditEmployeePage() {
  return (
    <div className="container mt-5">
      <div className="row justify-content-center">
        <div className="col-md-7">
          <div className="card shadow">
            <div className="card-header bg-primary text-white text-center">
              <h3>Edit Employee</h3>
            </div>
            <div className="card-body">
              <form action="updateEmployee" method="post">
                <input type="hidden" name="id" value={employee.id} />
                <Field label="Name" name="name" value={employee.name} />
                <Field label="Email" name="email" type="email" value={employee.email} />
                <Field label="Department" name="department" value={employee.department} />
                <Field label="Role" name="role" value={employee.role} />
                <div className="mb-3">
                  <label className="form-label">Status</label>
                  <select name="status" className="form-select" defaultValue={employee.status} required>
                    <option value="Active">Active</option>
                    <option value="Inactive">Inactive</option>
                  </select>
                </div>
                <button type="submit" className="btn btn-primary m-1">Update</button>
                <a href="viewEmployee" className="btn btn-secondary m-1">View Employees</a>
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}

function Field({ label, name, type = 'text', value }) {
  return (
    <div className="mb-3">
      <label className="form-label">{label}</label>
      <input type={type} name={name} className="form-control" defaultValue={value} required />
    </div>
  );
}

ReactDOM.createRoot(document.getElementById('root')).render(<EditEmployeePage />);
</script>
</body>
</html>
