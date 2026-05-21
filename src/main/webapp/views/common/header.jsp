<%--
  Created by IntelliJ IDEA.
  User: ujwal
  Date: 5/3/2026
  Time: 12:59 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BookMyEvent</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/auth.css?v=2">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/responsive.css?v=3">
</head>
<body class="${sessionScope.role == 'ADMIN' ? 'admin-theme' : ''}">
