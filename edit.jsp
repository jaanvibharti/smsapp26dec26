
<%@ page import="java.sql.*" %>
<%@ page import="java.time.*" %>

<html>
    <head>
        <title>SMS App</title>
        <link rel="stylesheet" href="mystyle.css" />
    </head>

    <body>

        <div class="nav">
            <a href="index.jsp">Home</a>
            <a href="view.jsp">View</a>
        </div>

        <%
            int rno = Integer.parseInt(request.getParameter("r"));
            String name = request.getParameter("n");
            int marks = Integer.parseInt(request.getParameter("m"));
        %>

        <h1>Update Page</h1>

        <form method="POST">

            <input type="number"
                   name="rno"
                   placeholder="Enter Roll Number"
                   required
                   min="1"
                   value="<%= rno %>"
                   readonly
            />

            <br/><br/>

            <input type="text"
                   name="name"
                   placeholder="Enter Name"
                   required
                   value="<%= name %>"
            />

            <br/><br/>

            <input type="number"
                   name="marks"
                   placeholder="Enter Marks"
                   required
                   min="0"
                   max="100"
                   style="width:400px;"
                   value="<%= marks %>"
            />

            <br/><br/>

            <input type="submit"
                   value="Update Student"
                   name="btn"
            />

        </form>

        <%
            if (request.getParameter("btn") != null)
            {
                int rno1 = Integer.parseInt(request.getParameter("rno"));
                String name1 = request.getParameter("name");
                int marks1 = Integer.parseInt(request.getParameter("marks"));

                try
                {
                    DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());

                    String url = "jdbc:mysql://localhost:3306/sms26dec26";

                    Connection con = DriverManager.getConnection(url, "root", "abc123");

                    String sql = "update student set name = ?, marks = ? where rno = ?";

                    PreparedStatement pst = con.prepareStatement(sql);

                    pst.setString(1, name1);
                    pst.setInt(2, marks1);
                    pst.setInt(3, rno1);

                    pst.executeUpdate();

                    con.close();

                    response.sendRedirect("view.jsp");
                }
                catch (SQLException e)
                {
                    out.println("sql issue " + e);
                }
                catch (Exception e)
                {
                    out.println("issue " + e);
                }
            }
        %>

    </body>
</html>
