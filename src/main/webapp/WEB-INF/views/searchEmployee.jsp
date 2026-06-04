<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Search Employee</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://unpkg.com/react@18/umd/react.development.js"></script>
<script src="https://unpkg.com/react-dom@18/umd/react-dom.development.js"></script>
<script src="https://unpkg.com/@babel/standalone/babel.min.js"></script>
</head>
<body class="bg-light">
<div id="root"></div>
<script type="text/babel">
function SearchEmployeePage() {
  return (
    <div className="container mt-5">
      <div className="card shadow" style={{ maxWidth: '520px' }}>
        <div className="card-header bg-warning">
          <h2 className="h4 mb-0">Search Employee</h2>
        </div>
        <div className="card-body">
          <form action="searchEmployee" method="post">
            <label className="form-label">Name / Department / Role</label>
            <input type="text" name="keyword" className="form-control mb-3" required />
            <button type="submit" className="btn btn-primary m-1">Search</button>
            <a href="viewEmployee" className="btn btn-secondary m-1">View Employees</a>
            <a href="./" className="btn btn-outline-secondary m-1">Home</a>
          </form>
        </div>
      </div>
    </div>
  );
}

ReactDOM.createRoot(document.getElementById('root')).render(<SearchEmployeePage />);
</script>
</body>
</html>
