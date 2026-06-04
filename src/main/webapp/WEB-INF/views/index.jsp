<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.app.entity.Employee" %>
<%@ page import="com.app.entity.ProductivityLog" %>
<%
List<Employee> employees = (List<Employee>) request.getAttribute("employees");
List<ProductivityLog> logs = (List<ProductivityLog>) request.getAttribute("logs");
int employeeCount = employees != null ? employees.size() : 0;
int logCount = logs != null ? logs.size() : 0;
int totalHours = 0;
int totalScore = 0;
if (logs != null) {
    for (ProductivityLog log : logs) {
        totalHours += log.getHoursWorked();
        totalScore += log.getProductivityScore();
    }
}
int avgScore = logCount > 0 ? totalScore / logCount : 0;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Employee Productivity Tracker</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://unpkg.com/react@18/umd/react.development.js"></script>
<script src="https://unpkg.com/react-dom@18/umd/react-dom.development.js"></script>
<script src="https://unpkg.com/@babel/standalone/babel.min.js"></script>
</head>
<body class="bg-light">
<div id="root"></div>
<script type="text/babel">
const stats = {
  employees: <%= employeeCount %>,
  logs: <%= logCount %>,
  hours: <%= totalHours %>,
  averageScore: <%= avgScore %>
};

function Dashboard() {
  return (
    <div className="container mt-5">
      <div className="card shadow">
        <div className="card-header bg-primary text-white text-center">
          <h2>Employee Management Productivity Tracker</h2>
        </div>
        <div className="card-body">
          <div className="row g-3 text-center mb-4">
            <Stat title="Employees" value={stats.employees} color="primary" />
            <Stat title="Productivity Logs" value={stats.logs} color="success" />
            <Stat title="Hours Worked" value={stats.hours} color="warning" />
            <Stat title="Average Score" value={stats.averageScore} color="info" />
          </div>
          <div className="text-center">
            <a href="addEmployee" className="btn btn-success m-2">Add Employee</a>
            <a href="viewEmployee" className="btn btn-primary m-2">View Employees</a>
            <a href="searchEmployee" className="btn btn-warning m-2">Search Employee</a>
            <a href="addProductivity" className="btn btn-info text-white m-2">Add Productivity</a>
            <a href="viewProductivity" className="btn btn-secondary m-2">View Productivity</a>
          </div>
        </div>
      </div>
    </div>
  );
}

function Stat({ title, value, color }) {
  return (
    <div className="col-md-3">
      <div className={`border rounded p-3 bg-${color} bg-opacity-10`}>
        <div className="text-muted">{title}</div>
        <div className="h3 mb-0">{value}</div>
      </div>
    </div>
  );
}

ReactDOM.createRoot(document.getElementById('root')).render(<Dashboard />);
</script>
</body>
</html>
