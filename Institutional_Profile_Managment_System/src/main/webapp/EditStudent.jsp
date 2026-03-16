<%@ page import="com.siva.pojo.Student" %>

<%
Student s = (Student) request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>

<title>Edit Student</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

<div class="card shadow">

<div class="card-header bg-warning">
<h4>Edit Student</h4>
</div>

<div class="card-body">

<form action="UpdateStudentServlet" method="post">

<input type="hidden" name="id" value="<%=s.getId()%>">

<div class="mb-3">
<label>Name</label>
<input type="text" name="name" value="<%=s.getName()%>" class="form-control">
</div>

<div class="mb-3">
<label>Address</label>
<input type="text" name="address" value="<%=s.getAddress()%>" class="form-control">
</div>

<div class="mb-3">
<label>Course</label>
<input type="text" name="course" value="<%=s.getCourse()%>" class="form-control">
</div>

<div class="mb-3">
<label>Email</label>
<input type="email" name="email" value="<%=s.getEmail()%>" class="form-control">
</div>

<div class="mb-3">
<label>DOB</label>
<input type="date" name="dob" value="<%=s.getDOB()%>" class="form-control">
</div>

<div class="mb-3">
<label>Mobile</label>
<input type="text" name="mobile" value="<%=s.getMobile()%>" class="form-control">
</div>

<button class="btn btn-success">Update</button>

</form>

</div>

</div>

</div>

</body>
</html>