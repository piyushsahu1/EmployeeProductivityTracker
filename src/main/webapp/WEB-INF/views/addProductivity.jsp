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
<title>Add Productivity</title>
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
  { id: <%= employee.getId() %>, name: "<%= esc(employee.getName()) %>" }<%= i < employees.size() - 1 ? "," : "" %>
<%
    }
}
%>
];

function AddProductivityPage() {
  return (
    <div className="container mt-5">
      <div className="row justify-content-center">
        <div className="col-md-7">
          <div className="card shadow">
            <div className="card-header bg-info text-white text-center">
              <h3>Add Productivity Log</h3>
            </div>
            <div className="card-body">
              <form action="saveProductivity" method="post">
                <div className="mb-3">
                  <label className="form-label">Employee</label>
                  <select name="employeeId" className="form-select" required>
                    <option value="">Select Employee</option>
                    {employees.map((employee) => (
                      <option key={employee.id} value={employee.id}>{employee.id} - {employee.name}</option>
                    ))}
                  </select>
                </div>
                <Field label="Task Title" name="taskTitle" />
                <div className="mb-3">
                  <label className="form-label">Task Status</label>
                  <select name="taskStatus" className="form-select" required>
                    <option value="Pending">Pending</option>
                    <option value="In Progress">In Progress</option>
                    <option value="Completed">Completed</option>
                  </select>
                </div>
                <Field label="Hours Worked" name="hoursWorked" type="number" />
                <Field label="Productivity Score" name="productivityScore" type="number" />
                <Field label="Work Date" name="workDate" type="date" />
                <button type="submit" className="btn btn-info text-white m-1">Save Log</button>
                <a href="viewProductivity" className="btn btn-secondary m-1">View Productivity</a>
                <a href="./" className="btn btn-outline-secondary m-1">Home</a>
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}

function Field({ label, name, type = 'text' }) {
  return (
    <div className="mb-3">
      <label className="form-label">{label}</label>
      <input type={type} name={name} className="form-control" required />
    </div>
  );
}

ReactDOM.createRoot(document.getElementById('root')).render(<AddProductivityPage />);
</script>
</body>
</html>
