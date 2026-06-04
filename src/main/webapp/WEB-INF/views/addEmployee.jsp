<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Add Employee</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://unpkg.com/react@18/umd/react.development.js"></script>
<script src="https://unpkg.com/react-dom@18/umd/react-dom.development.js"></script>
<script src="https://unpkg.com/@babel/standalone/babel.min.js"></script>
</head>
<body class="bg-light">
<div id="root"></div>
<script type="text/babel">
function AddEmployeePage() {
  return (
    <div className="container mt-5">
      <div className="row justify-content-center">
        <div className="col-md-7">
          <div className="card shadow">
            <div className="card-header bg-success text-white text-center">
              <h3>Add Employee</h3>
            </div>
            <div className="card-body">
              <EmployeeForm action="saveEmployee" button="Add Employee" />
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}

function EmployeeForm({ action, button }) {
  return (
    <form action={action} method="post">
      <Field label="Name" name="name" />
      <Field label="Email" name="email" type="email" />
      <Field label="Department" name="department" />
      <Field label="Role" name="role" />
      <div className="mb-3">
        <label className="form-label">Status</label>
        <select name="status" className="form-select" required>
          <option value="Active">Active</option>
          <option value="Inactive">Inactive</option>
        </select>
      </div>
      <button type="submit" className="btn btn-success m-1">{button}</button>
      <a href="viewEmployee" className="btn btn-primary m-1">View Employees</a>
      <a href="./" className="btn btn-secondary m-1">Home</a>
    </form>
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

ReactDOM.createRoot(document.getElementById('root')).render(<AddEmployeePage />);
</script>
</body>
</html>
