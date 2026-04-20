<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Employee Report</title>
</head>
<body>

<%
String empno = request.getParameter("empno");
String empname = request.getParameter("empname");
String salary = request.getParameter("salary");

Connection con = null;
PreparedStatement ps = null;
Statement st = null;
ResultSet rs = null;

int total = 0;

try {
    // 🔹 Connect to database
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/Employee",
        "root",
        "root123"
    );

    // 🔹 Insert data if form submitted
    if(empno != null && empname != null && salary != null) {
        String insertQuery = "INSERT INTO Emp VALUES (?, ?, ?)";
        ps = con.prepareStatement(insertQuery);
        ps.setInt(1, Integer.parseInt(empno));
        ps.setString(2, empname);
        ps.setInt(3, Integer.parseInt(salary));
        ps.executeUpdate();
    }

    // 🔹 Fetch all records
    st = con.createStatement();
    rs = st.executeQuery("SELECT * FROM Emp");
%>

<h2> Salary Report </h2>

<%
    while(rs.next()) {
        int id = rs.getInt("Emp_NO");
        String name = rs.getString("Emp_Name");
        int sal = rs.getInt("Basicsalary");

        total += sal;
%>

Emp_No : <%= id %><br>
Emp_Name : <%= name %><br>
Basic : <%= sal %><br>
----------------------------------------<br>

<%
    }
%>

<h3>Grand Salary : <%= total %></h3>
----------------------------------------

<%
    // 🔹 Close resources
    if(rs != null) rs.close();
    if(st != null) st.close();
    if(ps != null) ps.close();
    if(con != null) con.close();

} catch(Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

</body>
</html>