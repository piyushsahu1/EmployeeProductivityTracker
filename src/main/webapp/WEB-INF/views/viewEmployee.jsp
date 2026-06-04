<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.app.entity.Employee" %>
<%!
String esc(String value) {
    if (value == null) return "";
    return value.replace("\\", "\\\\").replace("\"", "\\\"").replace("\r", "").replace("\n", "\\n");
}
%>
<%
List<Employee> employees = (List<Employee>) request.getAttribute("employees");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>View Employees</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://unpkg.com/react@18/umd/react.development.js"></script>
<script src="https://unpkg.com/react-dom@18/umd/react-dom.development.js"></script>
<script src="https://unpkg.com/@babel/standalone/babel.min.js"></script>
</head>
<body class="bg-light">
<div id="root"></div>
<script type="text/babel">
const employees = [
<%
if (employees != null) {
    for (int i = 0; i < employees.size(); i++) {
        Employee employee = employees.get(i);
%>
  {
    id: <%= employee.getId() %>,
    name: "<%= esc(employee.getName()) %>",
    email: "<%= esc(employee.getEmail()) %>",
    department: "<%= esc(employee.getDepartment()) %>",
    role: "<%= esc(employee.getRole()) %>",
    status: "<%= esc(employee.getStatus()) %>"
  }<%= i < employees.size() - 1 ? "," : "" %>
<%
    }
}
%>
];

function ViewEmployeesPage() {
  return (
    <div className="container mt-5">
      <div className="card shadow">
        <div className="card-header bg-primary text-white d-flex justify-content-between align-items-center flex-wrap gap-2">
          <h2 className="h4 mb-0">Employees</h2>
          <div>
            <a href="addEmployee" className="btn btn-success btn-sm m-1">Add</a>
            <a href="searchEmployee" className="btn btn-warning btn-sm m-1">Search</a>
            <a href="addProductivity" className="btn btn-info btn-sm text-white m-1">Add Productivity</a>
            <a href="./" className="btn btn-light btn-sm m-1">Home</a>
          </div>
        </div>
        <div className="table-responsive">
          <table className="table table-bordered table-striped align-middle mb-0">
            <thead className="table-light">
              <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Department</th>
                <th>Role</th>
                <th>Status</th>
                <th className="text-center">Action</th>
              </tr>
            </thead>
            <tbody>
              {employees.length === 0 ? (
                <tr><td colSpan="7" className="text-center text-muted py-4">No employees found.</td></tr>
              ) : (
                employees.map((employee) => (
                  <tr key={employee.id}>
                    <td>{employee.id}</td>
                    <td>{employee.name}</td>
                    <td>{employee.email}</td>
                    <td>{employee.department}</td>
                    <td>{employee.role}</td>
                    <td><span className={`badge ${employee.status === 'Active' ? 'bg-success' : 'bg-secondary'}`}>{employee.status}</span></td>
                    <td className="text-center">
                      <a href={`editEmployee?id=${employee.id}`} className="btn btn-primary btn-sm m-1">Edit</a>
                      <a href={`deleteEmployee?id=${employee.id}`} className="btn btn-danger btn-sm m-1">Delete</a>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
}

ReactDOM.createRoot(document.getElementById('root')).render(<ViewEmployeesPage />);
</script>
</body>
</html>
