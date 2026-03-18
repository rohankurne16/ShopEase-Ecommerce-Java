<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.TreckTrack.bin.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login Logs</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #1c1c24;
        color: #fff;
    }

    h2 {
        text-align: center;
        padding: 30px 0 10px;
        color: #fff;
    }

    table {
        border-collapse: collapse;
        width: 85%;
        margin: 30px auto 60px;
        background: #2d2d39;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 10px 30px rgba(0,0,0,0.5);
    }

    th, td {
        padding: 12px;
        text-align: center;
    }

    th {
        background: #4CAF50;
        color: #fff;
    }

    tr:nth-child(even) {
        background: #242432;
    }

    tr:hover {
        background: #3a3a4f;
    }
</style>

</head>
<body>

<h2>User Login Logs</h2>

<table>
    <tr>
        <th>Name</th>
        <th>Email</th>
        <th>Login Date</th>
        <th>Login Time</th>
        <th>Logout Date</th>
        <th>Logout Time</th>
    </tr>

    <%
        ArrayList<Trekker> logs = (ArrayList<Trekker>)request.getAttribute("logs");

        if (logs != null && !logs.isEmpty()) {
            for (Trekker log : logs) {
    %>
   <tr>
    <td><%= log.getName() %></td>
    <td><%= log.getEmail() %></td>
    <td><%= log.getLoginDate() %></td>
    <td>
        <%= new java.text.SimpleDateFormat("hh:mm a")
                .format(log.getLoginTime()) %>
    </td>

    <td>
        <%= log.getLogoutDate()  %>
    </td>

    <td>
        <%
            if (log.getLogoutTime() != null) {
                out.print(
                    new java.text.SimpleDateFormat("hh:mm a")
                        .format(log.getLogoutTime())
                );
            } else {
                out.print("Online");
            }
        %>
    </td>
</tr>

    <% }} %>
</table>

</body>
</html>
