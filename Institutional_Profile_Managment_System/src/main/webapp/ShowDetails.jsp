<%@ page import="java.util.*, com.siva.pojo.Student" %>
<!DOCTYPE html>
<html>
<head>
    <title>User List</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">User Details</h4>
        </div>

        <div class="card-body">

            <table class="table table-bordered table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>Id</th>
                        <th>Name</th>
                        <th>Address</th>
                        <th>Course</th>
                        <th>Email</th>
                        <th>Date of Birth</th>
                        <th></th>
                    </tr>
                </thead>

                <tbody>
<%
    List<Student> users = (List<Student>) request.getAttribute("students");

    if (users != null && !users.isEmpty()) {
        for (Student u : users) {
%>
                    <tr>
                        <td><%= u.getId() %></td>
                        <td><%= u.getName() %></td>
                        <td><%= u.getAddress() %></td>
                        <td><%= u.getCourse()%></td>
                        <td><%= u.getEmail()%></td>
                        <td><%= u.getDOB() %></td>
                        <td><%= u.getMobile() %></td>
                       
                        
<%
    }
    } else {
%>
        <script>
            alert("Invalid Details!!Please Enter valid details");
            window.location.href = "Login.jsp";
        </script>
<%
    }
%>
                </tbody>
            </table>

        </div>
    </div>
</div>

</body>
</html>