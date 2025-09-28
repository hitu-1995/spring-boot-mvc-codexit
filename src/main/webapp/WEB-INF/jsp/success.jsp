<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@page import="com.codeIT.in.model.Student"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>
    body {
        background: linear-gradient(135deg, #ccff99, #99ffcc);
        font-family: Arial, sans-serif;
        text-align: center;
        margin: 0;
        padding: 0;
    }

    h1 {
        color: #2e7d32;
        text-shadow: 1px 1px 2px #ffffff;
        margin-top: 30px;
    }

    table {
        margin: 30px auto;
        border-collapse: collapse;
        width: 70%;
        background: #ffffffcc;
        box-shadow: 0 0 10px rgba(0,0,0,0.2);
        border-radius: 10px;
        overflow: hidden;
        animation: fadeIn 1s ease-in-out;
    }

    table th {
        background-color: #4caf50;
        color: white;
        padding: 12px;
        font-size: 16px;
    }

    table td {
        padding: 10px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    table tr:hover {
        background-color: #f1f1f1;
        transition: background-color 0.3s;
    }

    .button-container {
        margin-top: 30px;
        display: flex;
        justify-content: center;
        gap: 20px; /* spacing between buttons */
        animation: fadeIn 1.2s ease-in-out;
    }

    input[type="button"] {
        background: #4caf50;
        color: white;
        border: none;
        padding: 10px 25px;
        font-size: 16px;
        border-radius: 5px;
        cursor: pointer;
        transition: transform 0.2s, background 0.3s;
    }

    input[type="button"]:hover {
        background: #45a049;
        transform: scale(1.05);
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-10px);}
        to   {opacity: 1; transform: translateY(0);}
    }
</style>
<script type="text/javascript">
    function addStudent() {
        document.myForm.action = "regPage";
        document.myForm.submit();
    }
    function editStudent() {
        document.myForm.action = "edit";
        document.myForm.submit();
    }
    function deleteStudent() {
        document.myForm.action = "delete";
        document.myForm.submit();
    }
</script>
</head>
<body>
    <h1>Success Page....</h1>
    <hr>
    <% List<Student> list = (List) request.getAttribute("data"); %>

    <form name="myForm">
        <div>
            <table border="0">
                <thead>
                    <tr>
                        <th>Select</th>
                        <th>Rollno</th>
                        <th>Name</th>
                        <th>Address</th>
                        <th>Mobile No</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${data}" var="stu">
                        <tr>
                            <td><input type="radio" name="rollno" value="${stu.rollno}"></td>
                            <td>${stu.rollno}</td>
                            <td>${stu.name}</td>
                            <td>${stu.address}</td>
                            <td>${stu.mobileNo}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <!-- Centered button group -->
            <div class="button-container">
                <input type="button" value="ADD" onclick="addStudent()">
                <input type="button" value="EDIT" onclick="editStudent()">
                <input type="button" value="DELETE" onclick="deleteStudent()">
            </div>
        </div>
    </form>
</body>
</html>
