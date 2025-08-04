<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Base64" %>
<%@ page import="com.skp.entity.Group" %>
<%@ page import="java.util.List" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>



<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SplitBill - Dashboard</title>
<style>
/* Reset and Base Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f8f9fa;
    color: #333;
    display: flex;
    flex-direction: column;
    min-height: 100vh;
}

/* Header Styles */
.header {
    background-color: white;
    padding: 1rem;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    display: flex;
    justify-content: space-between;
    align-items: center;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 100;
}

.brand-name {
    font-size: 1.5rem;
    font-weight: 300;
    color: #666;
    letter-spacing: 1px;
}

.dashboard-title {
    background-color: #e9ecef;
    padding: 0.5rem 1rem;
    border-radius: 25px;
    font-size: 1rem;
    color: #495057;
    font-weight: 500;
}

.menu-btn {
    background: none;
    border: none;
    font-size: 1.5rem;
    cursor: pointer;
    display: none;
}

/* User Profile Styles */
.user-profile {
    position: relative;
}

.profile-btn {
    background-color: #343a40;
    color: white;
    border: none;
    padding: 0.5rem 1rem;
    border-radius: 8px;
    font-size: 0.9rem;
    cursor: pointer;
    display: flex;
    align-items: center;
    gap: 0.5rem;
    transition: background-color 0.3s;
}

.profile-btn:hover {
    background-color: #495057;
}

.dropdown-menu {
    position: absolute;
    top: 100%;
    right: 0;
    background: white;
    min-width: 200px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
    border-radius: 8px;
    z-index: 1000;
    display: none;
    margin-top: 0.5rem;
}

.profile-btn:focus+.dropdown-menu, 
.dropdown-menu:hover {
    display: block;
}

.dropdown-item {
    display: block;
    padding: 0.75rem 1rem;
    color: #333;
    text-decoration: none;
    border-bottom: 1px solid #eee;
    transition: background-color 0.2s;
}

.dropdown-item:hover {
    background-color: #f8f9fa;
}

.dropdown-item:last-child {
    border-bottom: none;
}

/* Main Layout Styles */
.main-layout {
    display: flex;
    flex: 1;
    margin-top: 60px;
}

.sidebar {
    width: 250px;
    background: white;
    box-shadow: 2px 0 4px rgba(0, 0, 0, 0.1);
    position: fixed;
    top: 60px;
    bottom: 0;
    left: 0;
    padding: 1rem 0;
    overflow-y: auto;
    transition: transform 0.3s ease;
    z-index: 90;
}

.sidebar-tab {
    display: block;
    padding: 0.75rem 1.5rem;
    color: #495057;
    text-decoration: none;
    border-left: 4px solid transparent;
    transition: all 0.3s;
    width: 100%;
    text-align: left;
    background: none;
    border: none;
    cursor: pointer;
}

.sidebar-tab:hover {
    background-color: #f8f9fa;
    color: #20c997;
}

.sidebar-section {
    margin-bottom: 1.5rem;
}

.sidebar-section-title {
    padding: 0.5rem 1.5rem;
    font-size: 0.85rem;
    text-transform: uppercase;
    color: #6c757d;
    letter-spacing: 1px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.add-btn {
    color: #20c997;
    text-decoration: none;
    font-size: 1.2rem;
}

.main-content {
    margin-left: 250px;
    padding: 1.5rem;
    flex: 1;
    transition: margin-left 0.3s ease;
}

.content-section {
    display: none;
    background: white;
    border-radius: 8px;
    padding: 1.5rem;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
}

/* Tab Control Styles */
#recent-tab:checked ~ .main-layout .main-content #recent-content,
#groups-tab:checked ~ .main-layout .main-content #groups-content,
#friends-tab:checked ~ .main-layout .main-content #friends-content,
#invite-tab:checked ~ .main-layout .main-content #invite-content {
    display: block;
}

#recent-tab:checked ~ .main-layout .sidebar [for="recent-tab"],
#groups-tab:checked ~ .main-layout .sidebar [for="groups-tab"],
#friends-tab:checked ~ .main-layout .sidebar [for="friends-tab"],
#invite-tab:checked ~ .main-layout .sidebar [for="invite-tab"] {
    background-color: #f8f9fa;
    border-left-color: #20c997;
    color: #20c997;
    font-weight: 500;
}

input[type="radio"] {
    position: absolute;
    opacity: 0;
}

.icon {
    width: 20px;
    height: 20px;
    fill: currentColor;
    margin-right: 8px;
    vertical-align: middle;
}

/* Group Container Styles */
.group-container {
    background: white;
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
    overflow: hidden;
    margin: 20px;
    animation: fadeIn 0.4s ease-out;
    transition: all 0.3s ease;
}

.group-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px;
    border-bottom: 1px solid #f5f5f5;
    background: linear-gradient(135deg, #f9f9f9, #ffffff);
}

.group-info {
    display: flex;
    align-items: center;
    gap: 15px;
}

.group-image-container {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    background: #f0f0f0;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
}

.group-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.group-text {
    display: flex;
    flex-direction: column;
}

.group-name {
    font-size: 1.2rem;
    font-weight: 600;
    margin: 0;
    color: #333;
}

.group-members {
    font-size: 0.9rem;
    color: #666;
    margin-top: 4px;
}

.group-actions {
    display: flex;
    gap: 12px;
}

.action-btn {
    padding: 10px 20px;
    border: none;
    border-radius: 25px;
    color: white;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 0.9rem;
    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
}

.action-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.action-btn:active {
    transform: translateY(0);
}

.add-expense {
    background: linear-gradient(135deg, #FFA726, #FB8C00);
}

.settle-up {
    background: linear-gradient(135deg, #66BB6A, #43A047);
}

.group-body {
    display: flex;
    padding: 30px;
    align-items: center;
    animation: slideUp 0.5s ease-out;
    min-height: 300px;
}

.illustration-container {
    flex: 1;
    display: flex;
    justify-content: center;
    align-items: center;
}

.illustration {
    width: 200px;
    height: 200px;
    background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="%23e0e0e0"><path d="M19 5v14H5V5h14m0-2H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-8 12h2v-4h4v-2h-4V5h-2v4H7v2h4v4z"/></svg>') no-repeat center;
    opacity: 0.7;
}

.empty-state {
    flex: 1;
    padding-left: 40px;
}

.empty-title {
    font-size: 1.4rem;
    font-weight: 600;
    margin-bottom: 12px;
    color: #333;
}

.empty-subtext {
    color: #666;
    font-size: 0.95rem;
    line-height: 1.5;
    max-width: 400px;
}

.loading-spinner {
    display: none;
    width: 50px;
    height: 50px;
    border: 5px solid #f3f3f3;
    border-top: 5px solid #4285F4;
    border-radius: 50%;
    animation: spin 1s linear infinite;
    margin: 80px auto;
}

.active-spinner {
    display: block;
}

/* Overlay and Mobile Styles */
.overlay {
    position: fixed;
    top: 60px;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(0, 0, 0, 0.5);
    z-index: 80;
    display: none;
}

#menu-toggle:checked ~ .overlay {
    display: block;
}

#menu-toggle:checked ~ .main-layout .sidebar {
    transform: translateX(0);
}

/* Responsive Styles */
@media (max-width: 768px) {
    .header {
        padding: 0.75rem;
    }
    
    .brand-name {
        font-size: 1.25rem;
    }
    
    .dashboard-title {
        display: none;
    }
    
    .menu-btn {
        display: block;
    }
    
    .sidebar {
        transform: translateX(-100%);
    }
    
    .sidebar.active {
        transform: translateX(0);
    }
    
    .main-content {
        margin-left: 0;
    }
    
    .profile-btn {
        padding: 0.5rem;
    }
    
    .profile-btn span {
        display: none;
    }
    
    .group-header {
        flex-direction: column;
        align-items: flex-start;
        gap: 15px;
    }
    
    .group-actions {
        width: 100%;
        justify-content: flex-end;
    }
    
    .group-body {
        flex-direction: column;
        padding: 20px;
    }
    
    .empty-state {
        padding-left: 0;
        padding-top: 30px;
        text-align: center;
    }
    
    .illustration {
        width: 150px;
        height: 150px;
    }
}

/* Animation Keyframes */
@keyframes fadeIn {
    from { opacity: 0; }
    to { opacity: 1; }
}

@keyframes slideUp {
    from { transform: translateY(20px); opacity: 0; }
    to { transform: translateY(0); opacity: 1; }
}

@keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
}


/* Add these styles to your existing CSS */
.group-body {
    display: flex;
    justify-content: center; /* This will center the expenseContainer horizontally */
    align-items: flex-start; /* This keeps it at the top vertically */
    padding: 20px;
}

/* For larger screens only */
@media (min-width: 769px) {
    .group-body {
        min-height: 60vh; /* This gives some vertical space to center if needed */
        align-items: center; /* This centers vertically on larger screens */
    }
}

/* Keep all your existing expenseContainer styles exactly as they are */


.expenseContainer {
            background: white;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            width: 100%;
            max-width: 500px;
            overflow: hidden;
            margin: 20px 0;
        }
        
        .expenseContainer-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 24px 16px;
            text-align: center;
        }
        
        .expenseContainer-header h1 {
            margin: 0;
            font-size: clamp(1.5rem, 4vw, 1.8rem);
        }
        
        .expenseContainer-header p { 
            margin: 8px 0 0;
            opacity: 0.9;
            font-size: clamp(0.9rem, 3vw, 1rem);
        }
        
        .expenseContainer-content {
            padding: 20px 16px;
        }
        
        /* Form Elements */
        .expenseContainer-input-group {
            margin-bottom: 16px;
        }
        
        .expenseContainer-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #2d3748;
            font-size: clamp(0.9rem, 3.5vw, 1rem);
        }
        
        .expenseContainer-input, 
        .expenseContainer-textarea {
            width: 100%;
            padding: 14px 16px;
            background: #f8f9fa;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.2s;
            box-sizing: border-box;
        }
        
        .expenseContainer-input:focus, 
        .expenseContainer-textarea:focus {
            outline: none;
            background: #edf2f7;
            box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.2);
        }
        
        /* Split Info Section */
        .expenseContainer-split-info {
            background: #f8f9fa;
            padding: 16px;
            border-radius: 12px;
            margin: 20px 0;
        }
        
        .expenseContainer-split-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            font-size: clamp(0.9rem, 3.5vw, 1rem);
        }
        
        /* Buttons */
        .expenseContainer-btn {
            padding: 14px;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            cursor: pointer;
            font-size: 16px;
            transition: all 0.2s;
            width: 100%;
            box-sizing: border-box;
        }
        
        .expenseContainer-member-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            margin-bottom: 16px;
        }
        
        .expenseContainer-btn-notes {
            background: #edf2f7;
            color: #4a5568;
            margin-bottom: 12px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        
        .expenseContainer-btn-notes:hover {
            background: #e2e8f0;
        }
        
        .expenseContainer-buttons {
            display: flex;
            gap: 12px;
            margin-top: 24px;
        }
        
        .expenseContainer-btn-cancel {
            background: #f1f5f9;
            color: #64748b;
        }
        
        .expenseContainer-btn-cancel:hover {
            background: #e2e8f0;
        }
        
        .expenseContainer-btn-save {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .expenseContainer-btn-save:hover {
            background: linear-gradient(135deg, #5a67d8 0%, #6b46c1 100%);
        }
        
        /* Member Options */
        .expenseContainer-member-options {
            display: none;
            margin-bottom: 16px;
        }
        
        .expenseContainer-member-option {
            display: block;
            width: 100%;
            padding: 14px;
            margin-bottom: 8px;
            background: #f1f5f9;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.2s;
            font-size: 16px;
        }
        
        .expenseContainer-member-option:hover {
            background: #e2e8f0;
        }
        
        /* Notes Section */
        .expenseContainer-notes-container {
            display: none;
            margin-top: 16px;
            background: #f8f9fa;
            padding: 16px;
            border-radius: 12px;
        }
        
        .expenseContainer-image-upload {
            padding: 20px;
            text-align: center;
            margin-top: 12px;
            cursor: pointer;
            background: #edf2f7;
            border-radius: 12px;
            transition: all 0.2s;
        }
        
        .expenseContainer-image-upload:hover {
            background: #e2e8f0;
        }
        
        /* Responsive Adjustments */
        @media (max-width: 480px) {
            body {
                padding: 12px;
                align-items: flex-start;
            }
            
            .expenseContainer {
                margin: 10px 0;
                border-radius: 12px;
            }
            
            .expenseContainer-header {
                padding: 20px 12px;
            }
            
            .expenseContainer-content {
                padding: 16px 12px;
            }
            
            .expenseContainer-input, 
            .expenseContainer-textarea,
            .expenseContainer-btn {
                padding: 12px 14px;
            }
            
            .expenseContainer-buttons {
                flex-direction: column;
                gap: 10px;
            }
            
            .expenseContainer-btn {
                width: 100%;
            }
        }











.group-body {
    padding: 1rem;
    height: calc(100% - 60px);
    overflow-y: auto;
}

.payment-list {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

.payment-item {
    background: white;
    border-radius: 8px;
    padding: 1rem;
    box-shadow: 0 1px 3px rgba(0,0,0,0.1);
}

.payment-header {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    margin-bottom: 0.5rem;
}

.payment-date {
    font-weight: bold;
    color: #333;
}

.payment-category {
    background: #f0f0f0;
    padding: 0.25rem 0.5rem;
    border-radius: 4px;
    font-size: 0.8rem;
}

.payment-amount {
    font-weight: bold;
    margin: 0.5rem 0;
    font-size: 1.2rem;
}

.payment-details {
    display: flex;
    flex-direction: column;
    gap: 0.25rem;
    color: #666;
    font-size: 0.9rem;
}

.payment-detail-line {
    display: flex;
    justify-content: space-between;
}

.payment-you-paid {
    color: #333;
}

.payment-you-lent {
    color: #ff6b6b;
}

.payment-image {
    width: 50px;
    height: 50px;
    object-fit: cover;
    border-radius: 4px;
    margin-right: 1rem;
}




.expenseContainer-image-upload {
    margin-top: 15px;
    border: 2px dashed #ccc;
    border-radius: 8px;
    padding: 20px;
    text-align: center;
    cursor: pointer;
    transition: all 0.3s;
}

.expenseContainer-image-upload:hover {
    border-color: #666;
}

.expenseContainer-image-label {
    display: block;
    cursor: pointer;
    color: #666;
}

.expenseContainer-image-label span {
    display: block;
    margin-bottom: 5px;
}

.expenseContainer-image-upload input[type="file"] {
    display: none;
}
</style>
</head>
<body>
<%
List<Group> userGroups = (List<Group>) request.getAttribute("UserGroup");
String contextPath = request.getContextPath();
%>


  <input type="checkbox" id="menu-toggle" style="display: none;">
    <label for="menu-toggle" class="overlay"></label>

    <header class="header">
        <button class="menu-btn" onclick="document.getElementById('menu-toggle').click()">☰</button>
        <h1 class="brand-name">SplitBill</h1>
        <div class="dashboard-title">Dashboard</div>
        <div class="user-profile">
            <button class="profile-btn">
                <svg class="icon" viewBox="0 0 24 24">
                    <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                </svg>
                <span>User Profile</span>
                <svg class="icon" viewBox="0 0 24 24">
                    <path d="M7 10l5 5 5-5z"/>
                </svg>
            </button>
            <div class="dropdown-menu">
                <a href="${contextPath}/profile" class="dropdown-item">
                    <svg class="icon" viewBox="0 0 24 24" style="width: 16px; height: 16px;">
                        <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                    </svg> Your Profile
                </a>
                <a href="#" class="dropdown-item">
                    <svg class="icon" viewBox="0 0 24 24" style="width: 16px; height: 16px;">
                        <path d="M15 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm-9-2V7H4v3H1v2h3v3h2v-3h3v-2H6zm9 4c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                    </svg> Invite Friends
                </a>
                <a href="${contextPath}/logout" class="dropdown-item">
                    <svg class="icon" viewBox="0 0 24 24" style="width: 16px; height: 16px;">
                        <path d="M17 7l-1.41 1.41L18.17 11H8v2h10.17l-2.58 2.59L17 17l5-5zM4 5h8V3H4c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h8v-2H4V5z"/>
                    </svg> Logout
                </a>
            </div>
        </div>
    </header>

    <input type="radio" name="sidebar-tab" id="recent-tab" checked>
    <input type="radio" name="sidebar-tab" id="groups-tab">
    <input type="radio" name="sidebar-tab" id="friends-tab">
    <input type="radio" name="sidebar-tab" id="invite-tab">

    <div class="main-layout">
        <aside class="sidebar">
            <label for="recent-tab" class="sidebar-tab">
                <svg class="icon" viewBox="0 0 24 24">
                    <path d="M3 13h8V3H3v10zm0 8h8v-6H3v6zm10 0h8V11h-8v10zm0-18v6h8V3h-8z"/>
                </svg> Recent Activity
            </label>

            <div class="sidebar-section">
                <div class="sidebar-section-title">
                    <span>Groups</span> <a href="/groups/add" class="add-btn">+</a>
                </div>
                <label for="groups-tab" class="sidebar-tab">
                    <svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                        <path d="M16 11c1.66 0 2.99-1.34 2.99-3S17.66 5 16 5c-1.66 0-3 1.34-3 3s1.34 3 3 3zm-8 0c1.66 0 2.99-1.34 2.99-3S9.66 5 8 5C6.34 5 5 6.34 5 8s1.34 3 3 3zm0 2c-2.33 0-7 1.17-7 3.5V19h14v-2.5c0-2.33-4.67-3.5-7-3.5zm8 0c-.29 0-.62.02-.97.05 1.16.84 1.97 1.97 1.97 3.45V19h6v-2.5c0-2.33-4.67-3.5-7-3.5z"/>
                    </svg> All Groups
                </label>

<c:choose>
    <c:when test="${empty UserGroup}">
        <button class="sidebar-tab" style="padding-left: 2.5rem; color: #999;">
            No groups yet
        </button>
    </c:when>
    <c:otherwise>
        <c:forEach items="${UserGroup}" var="group">
            <button type="button" class="sidebar-tab"
                style="padding-left: 2.5rem;"
                data-group-id="${group.id}"
                data-group-name="${fn:escapeXml(group.name)}"
                data-group-member-count="${fn:length(group.members)}"
               
                data-group-members="<c:forEach var='member' items='${group.members}'>${member.id}:${fn:escapeXml(member.name)},</c:forEach>"
               
               
               
               data-group-payments="
<c:forEach var='payment' items='${group.payments}'>
    ${payment.id}:
    ${payment.amount}:
    ${fn:escapeXml(payment.description)}:
    ${not empty payment.billimage ? 'data:image/jpeg;base64,' : ''}${not empty payment.billimage ? Base64.getEncoder().encodeToString(payment.billimage) : ''}:
    <c:forEach var='settlement' items='${payment.settlements}'>
        ${settlement.id}:${settlement.amount}:${settlement.paidBy.name}:${settlement.receivedBy.name}|
    </c:forEach>,
</c:forEach>"
               
               
               
               
                data-group-image="${not empty group.image ? 'data:image/jpeg;base64,' : ''}${not empty group.image ? Base64.getEncoder().encodeToString(group.image) : ''}"
                data-current-user-id="${currentUser.id}">
                <svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                    <path d="M10 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V8c0-1.1-.9-2-2-2h-8l-2-2z"/>
                </svg>
                ${fn:escapeXml(group.name)}
            </button>
        </c:forEach>
    </c:otherwise>
</c:choose>

            </div>

            <div class="sidebar-section">
                <div class="sidebar-section-title">
                    <span>Friends</span> <a href="#" class="add-btn">+</a>
                </div>
                <label for="friends-tab" class="sidebar-tab">
                    <svg class="icon" viewBox="0 0 24 24">
                        <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                    </svg> All Friends
                </label>
                <label for="friends-tab" class="sidebar-tab" style="padding-left: 2.5rem;">
                    <svg class="icon" viewBox="0 0 24 24">
                        <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 3c1.66 0 3 1.34 3 3s-1.34 3-3 3-3-1.34-3-3 1.34-3 3-3zm0 14.2c-2.5 0-4.71-1.28-6-3.22.03-1.99 4-3.08 6-3.08 1.99 0 5.97 1.09 6 3.08-1.29 1.94-3.5 3.22-6 3.22z"/>
                    </svg> Amit Gupta
                </label>
                <label for="friends-tab" class="sidebar-tab" style="padding-left: 2.5rem;">
                    <svg class="icon" viewBox="0 0 24 24">
                        <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 3c1.66 0 3 1.34 3 3s-1.34 3-3 3-3-1.34-3-3 1.34-3 3-3zm0 14.2c-2.5 0-4.71-1.28-6-3.22.03-1.99 4-3.08 6-3.08 1.99 0 5.97 1.09 6 3.08-1.29 1.94-3.5 3.22-6 3.22z"/>
                    </svg> Ani
                </label>
                <label for="friends-tab" class="sidebar-tab" style="padding-left: 2.5rem;">
                    <svg class="icon" viewBox="0 0 24 24">
                        <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 3c1.66 0 3 1.34 3 3s-1.34 3-3 3-3-1.34-3-3 1.34-3 3-3zm0 14.2c-2.5 0-4.71-1.28-6-3.22.03-1.99 4-3.08 6-3.08 1.99 0 5.97 1.09 6 3.08-1.29 1.94-3.5 3.22-6 3.22z"/>
                    </svg> Shubham Kumar
                </label>
            </div>

            <label for="invite-tab" class="sidebar-tab">
                <svg class="icon" viewBox="0 0 24 24">
                    <path d="M15 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm-9-2V7H4v3H1v2h3v3h2v-3h3v-2H6zm9 4c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                </svg> Invite Friends
            </label>
        </aside>

        <main class="main-content">
            <div id="recent-content" class="content-section">
                <h2>Recent Activity</h2>
                <p>All your recent expenses and activities will appear here.</p>
            </div>

            <div id="groups-content" class="content-section">
                <!-- Group content will be loaded here by JavaScript -->
            </div>

            <div id="friends-content" class="content-section">
                <h2>All Friends</h2>
                <p>Your friends list will appear here.</p>
            </div>

            <div id="invite-content" class="content-section">
                <h2>Invite Friends</h2>
                <form class="invite-form">
                    <div style="display: flex; gap: 0.5rem; margin-top: 1rem;">
                        <input type="email" placeholder="Enter an email address"
                            style="flex: 1; padding: 0.75rem; border: 1px solid #ddd; border-radius: 4px;">
                        <button type="submit"
                            style="background-color: #20c997; color: white; border: none; padding: 0 1.5rem; border-radius: 4px; cursor: pointer;">Send invite</button>
                    </div>
                </form>
                <div style="margin-top: 2rem;">
                    <p>Share via:</p>
                    <div style="display: flex; gap: 1rem; margin-top: 0.5rem;">
                        <button style="background-color: #4267B2; color: white; border: none; padding: 0.5rem 1rem; border-radius: 4px; cursor: pointer;">Facebook</button>
                        <button style="background-color: #1DA1F2; color: white; border: none; padding: 0.5rem 1rem; border-radius: 4px; cursor: pointer;">Twitter</button>
                    </div>
                </div>
            </div>
        </main>
    </div>
<script src="/js/dashboard.js"></script>
    
</body>
</html>