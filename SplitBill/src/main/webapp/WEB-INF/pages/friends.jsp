<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Split Bill - Friends</title>
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* Reset and base styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
        }

        body {
            background-color: #f8fafc;
            color: #1e293b;
            overflow-x: hidden;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            line-height: 1.6;
        }

        /* Smooth scroll behavior */
        html {
            scroll-behavior: smooth;
        }

        /* Navbar styles */
        .navbar {
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            color: white;
            height: 70px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 30px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            transform: translateY(-100%);
            opacity: 0;
            transition: all 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
        }

        .navbar.visible {
            transform: translateY(0);
            opacity: 1;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 600;
            letter-spacing: 0.5px;
            display: flex;
            align-items: center;
            transition: transform 0.3s ease;
        }

        .logo:hover {
            transform: scale(1.05);
        }

        .logo i {
            margin-right: 10px;
            font-size: 1.4rem;
        }

        .nav-links {
            display: flex;
            list-style: none;
        }

        .nav-links li {
            margin-left: 25px;
            position: relative;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            padding: 5px 0;
            position: relative;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            font-size: 0.95rem;
        }

        .nav-links a i {
            margin-right: 8px;
            font-size: 1.1rem;
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            background: white;
            bottom: 0;
            left: 0;
            transition: width 0.3s ease;
        }

        .nav-links a:hover::after {
            width: 100%;
        }

        .menu-toggle {
            display: none;
            flex-direction: column;
            justify-content: space-between;
            width: 28px;
            height: 21px;
            cursor: pointer;
            transition: transform 0.3s ease;
        }

        .menu-toggle:hover {
            transform: scale(1.1);
        }

        .menu-toggle span {
            display: block;
            height: 3px;
            width: 100%;
            background: white;
            border-radius: 3px;
            transition: all 0.3s ease;
            transform-origin: left center;
        }

        .menu-toggle.active span:nth-child(1) {
            transform: rotate(45deg);
        }

        .menu-toggle.active span:nth-child(2) {
            opacity: 0;
        }

        .menu-toggle.active span:nth-child(3) {
            transform: rotate(-45deg);
        }

        /* Notification badge */
        .badge {
            position: absolute;
            top: -8px;
            right: -8px;
            background-color: #ef4444;
            color: white;
            border-radius: 50%;
            width: 18px;
            height: 18px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 0.6rem;
            font-weight: bold;
            animation: pulse 1.5s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.1); }
            100% { transform: scale(1); }
        }

        /* Main content styles */
        .main-content {
            margin-top: 70px;
            padding: 30px;
            flex: 1;
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        /* Friends page specific styles */
        .friends-navbar {
            background: transparent;
            margin-top: 20px;
            position: relative;
            z-index: 900;
            overflow: hidden;
        }

        .friends-tabs {
            display: flex;
            margin-bottom: 20px;
            position: relative;
            overflow-x: auto;
            padding-bottom: 5px;
            scrollbar-width: none; /* Firefox */
        }

        .friends-tabs::-webkit-scrollbar {
            display: none; /* Chrome, Safari, Opera */
        }

        .friends-tabs::before {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: rgba(203, 213, 225, 0.3);
            border-radius: 2px;
        }

        .friends-tab-btn {
            padding: 12px 25px;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 0.95rem;
            color: #64748b;
            position: relative;
            display: flex;
            align-items: center;
            transition: all 0.3s ease;
            border-radius: 8px 8px 0 0;
            margin-right: 5px;
            white-space: nowrap;
        }

        .friends-tab-btn i {
            margin-right: 10px;
            font-size: 1.1rem;
        }

        .friends-tab-btn.active {
            color: #6366f1;
            background: rgba(99, 102, 241, 0.1);
            font-weight: 500;
        }

        .friends-tab-btn.active::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: #6366f1;
            animation: tabUnderline 0.3s ease-out;
            border-radius: 3px 3px 0 0;
        }

        @keyframes tabUnderline {
            from { transform: scaleX(0); }
            to { transform: scaleX(1); }
        }

        /* Friends content container */
        .contactmain {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            padding: 20px;
            margin-top: 20px;
            animation: fadeInUp 0.5s ease;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .contactmain:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }

        @keyframes fadeInUp {
            from { 
                opacity: 0; 
                transform: translateY(20px); 
            }
            to { 
                opacity: 1; 
                transform: translateY(0); 
            }
        }

        .friend-row {
            display: flex;
            align-items: center;
            padding: 15px;
            border-bottom: 1px solid #e2e8f0;
            cursor: pointer;
            transition: all 0.3s ease;
            border-radius: 8px;
        }

        .friend-row:last-child {
            border-bottom: none;
        }

        .friend-row:hover {
            background: #f8fafc;
            transform: translateX(5px);
            box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.1), 0 1px 2px 0 rgba(0, 0, 0, 0.06);
        }

        .friend-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            margin-right: 15px;
            overflow: hidden;
            flex-shrink: 0;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .friend-avatar:hover {
            transform: scale(1.1);
            box-shadow: 0 4px 6px -1px rgba(99, 102, 241, 0.3), 0 2px 4px -1px rgba(99, 102, 241, 0.2);
        }

        .friend-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .friend-info {
            flex: 1;
            min-width: 0;
        }

        .friend-name {
            font-weight: 600;
            margin-bottom: 5px;
            color: #1e293b;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .friend-balance {
            font-size: 0.85rem;
            color: #64748b;
        }

        .positive-balance {
            color: #10b981;
        }

        .negative-balance {
            color: #ef4444;
        }

        .add-friends-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            color: white;
            border: none;
            border-radius: 8px;
            margin-top: 20px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px -1px rgba(99, 102, 241, 0.3), 0 2px 4px -1px rgba(99, 102, 241, 0.2);
        }

        .add-friends-btn i {
            margin-right: 10px;
            transition: transform 0.3s ease;
        }

        .add-friends-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 15px -3px rgba(99, 102, 241, 0.3), 0 4px 6px -2px rgba(99, 102, 241, 0.2);
        }

        .add-friends-btn:hover i {
            transform: scale(1.2);
        }

        /* Modal styles */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(15, 23, 42, 0.7);
            z-index: 1100;
            justify-content: center;
            align-items: center;
            opacity: 0;
            transition: opacity 0.3s ease;
            backdrop-filter: blur(5px);
        }

        .modal.active {
            display: flex;
            opacity: 1;
            animation: fadeIn 0.3s ease;
        }

        .modal-content {
            background: white;
            border-radius: 12px;
            width: 90%;
            max-width: 500px;
            transform: translateY(-20px);
            opacity: 0;
            transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }

        .modal.active .modal-content {
            transform: translateY(0);
            opacity: 1;
        }

        .modal-header {
            padding: 20px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            background: white;
            z-index: 1;
            border-radius: 12px 12px 0 0;
        }

        .modal-header h3 {
            font-size: 1.25rem;
            color: #1e293b;
            font-weight: 600;
        }

        .modal-body {
            padding: 20px;
        }

        .modal-footer {
            padding: 20px;
            border-top: 1px solid #e2e8f0;
            display: flex;
            justify-content: flex-end;
            position: sticky;
            bottom: 0;
            background: white;
            z-index: 1;
            border-radius: 0 0 12px 12px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #334155;
            font-size: 0.9rem;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            background: #f8fafc;
        }

        .form-control:focus {
            border-color: #6366f1;
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.2);
            outline: none;
            background: white;
        }

        textarea.form-control {
            min-height: 100px;
            resize: vertical;
        }

        select.form-control {
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%2364768b' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 15px center;
            background-size: 12px;
        }

        .btn {
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
            font-size: 0.95rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .btn i {
            margin-right: 8px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            color: white;
            box-shadow: 0 4px 6px -1px rgba(99, 102, 241, 0.3), 0 2px 4px -1px rgba(99, 102, 241, 0.2);
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            transform: translateY(-1px);
            box-shadow: 0 10px 15px -3px rgba(99, 102, 241, 0.3), 0 4px 6px -2px rgba(99, 102, 241, 0.2);
        }

        .btn-secondary {
            background: #f1f5f9;
            color: #475569;
            margin-right: 10px;
        }

        .btn-secondary:hover {
            background: #e2e8f0;
        }

        .btn-danger {
            background: #ef4444;
            color: white;
            box-shadow: 0 4px 6px -1px rgba(239, 68, 68, 0.3), 0 2px 4px -1px rgba(239, 68, 68, 0.2);
        }

        .btn-danger:hover {
            background: #dc2626;
            transform: translateY(-1px);
            box-shadow: 0 10px 15px -3px rgba(239, 68, 68, 0.3), 0 4px 6px -2px rgba(239, 68, 68, 0.2);
        }

        .btn-close {
            font-size: 1.5rem;
            font-weight: 300;
            line-height: 1;
            color: #64748b;
            background: transparent;
            padding: 0;
            width: 30px;
            height: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            transition: all 0.3s ease;
        }

        .btn-close:hover {
            background: #f1f5f9;
            color: #475569;
            transform: rotate(90deg);
        }

        /* User detail container */
        .user-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            padding: 20px;
            margin-top: 20px;
            display: none;
            animation: fadeInUp 0.5s ease;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .user-container:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }

        .user-container.active {
            display: block;
        }

        .user-header {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e2e8f0;
        }

        .user-avatar {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            margin-right: 20px;
            overflow: hidden;
            flex-shrink: 0;
            box-shadow: 0 4px 6px -1px rgba(99, 102, 241, 0.3), 0 2px 4px -1px rgba(99, 102, 241, 0.2);
            transition: transform 0.3s ease;
        }

        .user-avatar:hover {
            transform: scale(1.05);
        }

        .user-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .user-info h3 {
            font-size: 1.4rem;
            margin-bottom: 5px;
            color: #1e293b;
        }

        .user-info p {
            color: #64748b;
            font-size: 0.95rem;
        }

        .user-tabs {
            display: flex;
            margin-bottom: 20px;
            position: relative;
            overflow-x: auto;
            scrollbar-width: none;
        }

        .user-tabs::-webkit-scrollbar {
            display: none;
        }

        .user-tabs::before {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: rgba(203, 213, 225, 0.3);
            border-radius: 2px;
        }

        .user-tab-btn {
            padding: 12px 20px;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 0.9rem;
            color: #64748b;
            position: relative;
            display: flex;
            align-items: center;
            transition: all 0.3s ease;
            border-radius: 8px 8px 0 0;
            margin-right: 5px;
            white-space: nowrap;
        }

        .user-tab-btn i {
            margin-right: 10px;
            font-size: 1rem;
        }

        .user-tab-btn.active {
            color: #6366f1;
            background: rgba(99, 102, 241, 0.1);
            font-weight: 500;
        }

        .user-tab-btn.active::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: #6366f1;
            animation: tabUnderline 0.3s ease-out;
            border-radius: 3px 3px 0 0;
        }

        .user-tab-content {
            display: none;
            padding: 20px 0;
        }

        .user-tab-content.active {
            display: block;
            animation: fadeIn 0.5s ease;
        }

        .user-tab-content h4 {
            font-size: 1.1rem;
            margin-bottom: 15px;
            color: #1e293b;
        }

        .user-tab-content p {
            color: #64748b;
            margin-bottom: 20px;
            font-size: 0.95rem;
        }

        /* Back button */
        .back-btn {
            display: inline-flex;
            align-items: center;
            color: #6366f1;
            background: none;
            border: none;
            cursor: pointer;
            font-weight: 500;
            margin-bottom: 15px;
            transition: all 0.3s ease;
            padding: 8px 12px;
            border-radius: 8px;
        }

        .back-btn i {
            margin-right: 8px;
            transition: all 0.3s ease;
        }

        .back-btn:hover {
            color: #4f46e5;
            background: rgba(99, 102, 241, 0.1);
        }

        .back-btn:hover i {
            transform: translateX(-5px);
        }

        /* Mobile tabs */
        .mobile-friends-tabs-toggle {
            display: none;
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            color: white;
            border: none;
            border-radius: 8px;
            margin-bottom: 10px;
            cursor: pointer;
            font-weight: 500;
            justify-content: space-between;
            align-items: center;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px -1px rgba(99, 102, 241, 0.3), 0 2px 4px -1px rgba(99, 102, 241, 0.2);
        }

        .mobile-friends-tabs-toggle:hover {
            transform: translateY(-1px);
            box-shadow: 0 10px 15px -3px rgba(99, 102, 241, 0.3), 0 4px 6px -2px rgba(99, 102, 241, 0.2);
        }

        .mobile-friends-tabs-toggle i:last-child {
            transition: transform 0.3s ease;
        }

        .mobile-friends-tabs-menu {
            display: none;
            flex-direction: column;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            margin-bottom: 20px;
            animation: slideDown 0.3s ease-out;
        }

        @keyframes slideDown {
            from { 
                opacity: 0;
                transform: translateY(-10px);
            }
            to { 
                opacity: 1;
                transform: translateY(0);
            }
        }

        .mobile-friends-tabs-menu.active {
            display: flex;
        }

        .mobile-friends-tab-btn {
            padding: 15px;
            border: none;
            background: none;
            text-align: left;
            cursor: pointer;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            transition: all 0.2s ease;
        }

        .mobile-friends-tab-btn i {
            margin-right: 10px;
            color: #6366f1;
        }

        .mobile-friends-tab-btn:last-child {
            border-bottom: none;
        }

        .mobile-friends-tab-btn.active {
            background: #f8fafc;
            font-weight: 500;
            color: #6366f1;
        }

        .mobile-friends-tab-btn:hover {
            background: #f1f5f9;
        }

        /* Chart placeholder */
        .chart-placeholder {
            background: #f8fafc;
            height: 200px;
            display: flex;
            justify-content: center;
            align-items: center;
            border-radius: 8px;
            margin-bottom: 20px;
            border: 1px dashed #cbd5e1;
            transition: all 0.3s ease;
        }

        .chart-placeholder:hover {
            border-color: #6366f1;
            background: rgba(99, 102, 241, 0.05);
        }

        .chart-placeholder p {
            color: #94a3b8;
            font-size: 0.9rem;
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 40px 20px;
            color: #64748b;
        }

        .empty-state i {
            font-size: 3rem;
            color: #cbd5e1;
            margin-bottom: 20px;
            display: block;
        }

        .empty-state h4 {
            font-size: 1.2rem;
            margin-bottom: 10px;
            color: #475569;
        }

        .empty-state p {
            font-size: 0.95rem;
            max-width: 400px;
            margin: 0 auto 20px;
        }

        /* Responsive styles */
        @media (max-width: 768px) {
            .navbar {
                padding: 0 20px;
            }
            
            .nav-links {
                position: fixed;
                top: 70px;
                left: -100%;
                width: 100%;
                height: calc(100vh - 70px);
                background: linear-gradient(135deg, #6366f1, #8b5cf6);
                flex-direction: column;
                align-items: center;
                justify-content: flex-start;
                padding-top: 30px;
                transition: left 0.5s ease;
            }

            .nav-links.active {
                left: 0;
            }

            .nav-links li {
                margin: 15px 0;
            }

            .menu-toggle {
                display: flex;
            }

            .friends-tabs {
                display: none;
            }

            .mobile-friends-tabs-toggle {
                display: flex;
            }

            .main-content {
                padding: 20px;
            }
            
            .user-tab-btn {
                padding: 12px 15px;
                font-size: 0.85rem;
            }
            
            .user-tab-btn i {
                margin-right: 8px;
                font-size: 0.9rem;
            }
        }

        @media (max-width: 480px) {
            .modal-content {
                width: 95%;
            }
            
            .user-header {
                flex-direction: column;
                text-align: center;
            }
            
            .user-avatar {
                margin-right: 0;
                margin-bottom: 15px;
            }
            
            .modal-footer {
                flex-direction: column;
            }
            
            .btn-secondary {
                margin-right: 0;
                margin-bottom: 10px;
            }
        }
        
        /* Footer styling */
        footer {
            background: #1e293b;
            color: white;
            padding: 50px 0 20px;
            margin-top: 50px;
        }

        .footer-container {
            display: flex;
            justify-content: space-between;
            max-width: 1200px;
            margin: 0 auto;
            flex-wrap: wrap;
            padding: 0 30px;
        }

        .footer-section {
            flex: 1;
            min-width: 250px;
            padding: 0 20px;
            margin-bottom: 30px;
        }

        .footer-section h3 {
            margin-bottom: 20px;
            font-size: 1.1rem;
            position: relative;
            padding-bottom: 10px;
            color: #f8fafc;
        }

        .footer-section h3::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 40px;
            height: 2px;
            background: #6366f1;
            border-radius: 2px;
        }

        .footer-section p, .footer-section a {
            color: #cbd5e1;
            margin-bottom: 10px;
            display: block;
            text-decoration: none;
            font-size: 0.9rem;
            transition: all 0.3s ease;
        }

        .footer-section a:hover {
            color: #6366f1;
            transform: translateX(5px);
        }

        .social-links {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }

        .social-links a {
            color: white;
            font-size: 1.2rem;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .social-links a:hover {
            background: #6366f1;
            transform: translateY(-3px);
        }

        .copyright {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid #334155;
            margin-top: 20px;
            color: #94a3b8;
            font-size: 0.8rem;
        }




        /* Base Modal Styles */
.modal {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background-color: rgba(0, 0, 0, 0.5);
    display: flex;
    align-items: center;
    justify-content: center;
    opacity: 0;
    visibility: hidden;
    transition: all 0.3s ease;
    z-index: 1000;
}

.modal.active {
    opacity: 1;
    visibility: visible;
}

.modal-content {
    background: white;
    border-radius: 12px;
    width: 100%;
    max-width: 450px;
    max-height: 80vh;
    display: flex;
    flex-direction: column;
    transform: translateY(20px);
    transition: transform 0.3s ease;
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
}

.modal.active .modal-content {
    transform: translateY(0);
}

/* Header Styles */
.modal-header {
    padding: 20px;
    border-bottom: 1px solid #eee;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.modal-header h3 {
    margin: 0;
    font-size: 1.25rem;
    color: #333;
}

/* Body Styles */
.modal-body {
    padding: 20px;
    overflow-y: auto;
    flex-grow: 1;
}

/* Add Contact Header Button */
.add-contact-header {
    margin-bottom: 20px;
}

#addNewContactBtn {
    display: flex;
    align-items: center;
    justify-content: space-between;
    width: 100%;
    padding: 12px 20px;
    border-radius: 8px;
    font-weight: 500;
    transition: all 0.2s ease;
}

.plus-icon {
    font-size: 1.2rem;
    line-height: 1;
}

/* Contacts List Styles */
.contacts-list-container {
    max-height: 50vh;
    overflow-y: auto;
    margin: 0 -20px;
    padding: 0 20px;
}

.contact-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 12px 0;
    border-bottom: 1px solid #f0f0f0;
    transition: all 0.2s ease;
}

.contact-item:last-child {
    border-bottom: none;
}

.contact-info {
    display: flex;
    flex-direction: column;
    flex-grow: 1;
}

.contact-name {
    font-weight: 500;
    color: #333;
    margin-bottom: 4px;
}

.contact-detail {
    font-size: 0.875rem;
    color: #666;
}

.contact-actions {
    display: flex;
    gap: 8px;
}

/* Form Styles */
.contact-form {
    animation: fadeIn 0.3s ease;
}

.form-group {
    margin-bottom: 16px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    font-size: 0.875rem;
    color: #555;
}

.form-control {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #ddd;
    border-radius: 6px;
    transition: border-color 0.2s ease;
}

.form-control:focus {
    border-color: #4a90e2;
    outline: none;
}

/* Footer Styles */
.modal-footer {
    padding: 16px 20px;
    border-top: 1px solid #eee;
    display: flex;
    justify-content: flex-end;
    gap: 12px;
}

.btn {
    padding: 10px 16px;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.2s ease;
    border: none;
    font-size: 0.875rem;
}

.btn-secondary {
    background-color: #f0f0f0;
    color: #333;
}

.btn-secondary:hover {
    background-color: #e0e0e0;
}

.btn-primary {
    background-color: #4a90e2;
    color: white;
}

.btn-primary:hover {
    background-color: #3a7bc8;
}

.btn-sm {
    padding: 6px 12px;
    font-size: 0.75rem;
}

.btn-outline-primary {
    background-color: transparent;
    border: 1px solid #4a90e2;
    color: #4a90e2;
}

.btn-outline-primary:hover {
    background-color: #f0f7ff;
}

.btn-outline-secondary {
    background-color: transparent;
    border: 1px solid #ddd;
    color: #666;
}

.btn-outline-secondary:hover {
    background-color: #f9f9f9;
}

/* Animations */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(10px); }
    to { opacity: 1; transform: translateY(0); }
}

/* Responsive Adjustments */
@media (max-width: 480px) {
    .modal-content {
        max-width: 90%;
        max-height: 90vh;
    }
    
    .contact-actions {
        flex-direction: column;
    }
}


.modal {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background-color: rgba(0, 0, 0, 0.5);
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 1000;
}

.modal-content {
    background: white;
    border-radius: 12px;
    width: 100%;
    max-width: 450px;
    max-height: 80vh;
    display: flex;
    flex-direction: column;
}

/* Hide the checkbox */
.toggle-checkbox {
    position: absolute;
    opacity: 0;
}

/* Initially show contacts list and hide form */
.contacts-list-container {
    display: block;
}

.new-contact-container {
    display: none;
}

/* When checkbox is checked, show form and hide list */
.toggle-checkbox:checked ~ .contacts-list-container {
    display: none;
}

.toggle-checkbox:checked ~ .new-contact-container {
    display: block;
    animation: fadeIn 0.3s ease;
}

/* Image upload styles */
.image-upload-container {
    margin-top: 10px;
}

.image-preview {
    width: 100px;
    height: 100px;
    border-radius: 50%;
    background-color: #f5f5f5;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 10px;
    overflow: hidden;
    position: relative;
}

.image-preview img {
    max-width: 100%;
    max-height: 100%;
    object-fit: cover;
    display: none; /* Hidden until image is selected */
}

.image-preview .default-text {
    color: #999;
    font-size: 0.8rem;
    text-align: center;
}

/* Show image preview when file is selected */
#newContactImage:focus + .image-upload-container .image-preview img,
#newContactImage:valid + .image-upload-container .image-preview img {
    display: block;
}

#newContactImage:focus + .image-upload-container .image-preview .default-text,
#newContactImage:valid + .image-upload-container .image-preview .default-text {
    display: none;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(10px); }
    to { opacity: 1; transform: translateY(0); }
}

    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="logo">
            <i class="fas fa-money-bill-wave"></i>
            <span>SplitBill</span>
        </div>
        <ul class="nav-links">
            <li>
                <a href="#">
                    <i class="fas fa-users"></i>
                    <span>Groups</span>
                    <span class="badge">3</span>
                </a>
            </li>
            <li>
                <a href="#">
                    <i class="fas fa-user-friends"></i>
                    <span>Friends</span>
                    <span class="badge">12</span>
                </a>
            </li>
            <li>
                <a href="#">
                    <i class="fas fa-bolt"></i>
                    <span>Active</span>
                </a>
            </li>
            <li>
                <a href="#">
                    <i class="fas fa-user-circle"></i>
                    <span>Account</span>
                </a>
            </li>
        </ul>
        <div class="menu-toggle">
            <span></span>
            <span></span>
            <span></span>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="main-content">
        <button class="back-btn" id="mainBackBtn" style="display: none;">
            <i class="fas fa-arrow-left"></i> Back to Friends
        </button>

        <!-- Friends Tabs -->
        <div class="friends-navbar">
            <div class="friends-tabs">
                <button class="friends-tab-btn active" data-tab="all-friends">
                    <i class="fas fa-user-friends"></i> All Friends
                </button>
                <button class="friends-tab-btn" data-tab="outstanding">
                    <i class="fas fa-scale-balanced"></i> Outstanding Balances
                </button>
                <button class="friends-tab-btn" data-tab="you-owe">
                    <i class="fas fa-hand-holding-dollar"></i> You Owe
                </button>
                <button class="friends-tab-btn" data-tab="owes-you">
                    <i class="fas fa-money-bill-transfer"></i> Owes You
                </button>
            </div>

            <!-- Mobile Tabs Toggle -->
            <button class="mobile-friends-tabs-toggle">
                <span><i class="fas fa-user-friends"></i> All Friends</span>
                <i class="fas fa-chevron-down"></i>
            </button>

            <div class="mobile-friends-tabs-menu">
                <button class="mobile-friends-tab-btn active" data-tab="all-friends">
                    <i class="fas fa-user-friends"></i> All Friends
                </button>
                <button class="mobile-friends-tab-btn" data-tab="outstanding">
                    <i class="fas fa-scale-balanced"></i> Outstanding Balances
                </button>
                <button class="mobile-friends-tab-btn" data-tab="you-owe">
                    <i class="fas fa-hand-holding-dollar"></i> You Owe
                </button>
                <button class="mobile-friends-tab-btn" data-tab="owes-you">
                    <i class="fas fa-money-bill-transfer"></i> Owes You
                </button>
            </div>
        </div>

        <!-- Friends List Container -->
        <div class="contactmain" id="friendsContainer">
            <!-- All Friends Tab Content -->
            <div id="all-friends" class="friends-tab-content active">
                <div class="friend-row" data-user-id="1">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="John Doe">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">John Doe</div>
                        <div class="friend-balance negative-balance">You owe ₹1,250</div>
                    </div>
                </div>
                
                <div class="friend-row" data-user-id="2">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Jane Smith">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Jane Smith</div>
                        <div class="friend-balance positive-balance">Owes you ₹750</div>
                    </div>
                </div>
                
                <div class="friend-row" data-user-id="3">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/men/67.jpg" alt="Robert Johnson">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Robert Johnson</div>
                        <div class="friend-balance">Settled up</div>
                    </div>
                </div>
                
                <div class="friend-row" data-user-id="4">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/women/28.jpg" alt="Emily Davis">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Emily Davis</div>
                        <div class="friend-balance positive-balance">Owes you ₹2,100</div>
                    </div>
                </div>
                
                <div class="friend-row" data-user-id="5">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/men/75.jpg" alt="Michael Wilson">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Michael Wilson</div>
                        <div class="friend-balance">Settled up</div>
                    </div>
                </div>
                
                <div class="friend-row" data-user-id="6">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/women/63.jpg" alt="Sarah Brown">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Sarah Brown</div>
                        <div class="friend-balance negative-balance">You owe ₹500</div>
                    </div>
                </div>
                
                <button class="add-friends-btn" id="addFriendsBtn">
                    <i class="fas fa-user-plus"></i> Add More Friends
                </button>
            </div>

            <!-- Outstanding Balances Tab Content -->
            <div id="outstanding" class="friends-tab-content">
                <div class="friend-row" data-user-id="1">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="John Doe">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">John Doe</div>
                        <div class="friend-balance negative-balance">You owe ₹1,250</div>
                    </div>
                </div>
                
                <div class="friend-row" data-user-id="2">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Jane Smith">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Jane Smith</div>
                        <div class="friend-balance positive-balance">Owes you ₹750</div>
                    </div>
                </div>
                
                <div class="friend-row" data-user-id="4">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/women/28.jpg" alt="Emily Davis">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Emily Davis</div>
                        <div class="friend-balance positive-balance">Owes you ₹2,100</div>
                    </div>
                </div>
                
                <div class="friend-row" data-user-id="6">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/women/63.jpg" alt="Sarah Brown">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Sarah Brown</div>
                        <div class="friend-balance negative-balance">You owe ₹500</div>
                    </div>
                </div>
                
                <button class="add-friends-btn" id="addFriendsBtnOutstanding">
                    <i class="fas fa-user-plus"></i> Add More Friends
                </button>
            </div>

            <!-- You Owe Tab Content -->
            <div id="you-owe" class="friends-tab-content">
                <div class="friend-row" data-user-id="1">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="John Doe">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">John Doe</div>
                        <div class="friend-balance negative-balance">You owe ₹1,250</div>
                    </div>
                </div>
                
                <div class="friend-row" data-user-id="6">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/women/63.jpg" alt="Sarah Brown">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Sarah Brown</div>
                        <div class="friend-balance negative-balance">You owe ₹500</div>
                    </div>
                </div>
                
                <button class="add-friends-btn" id="addFriendsBtnYouOwe">
                    <i class="fas fa-user-plus"></i> Add More Friends
                </button>
            </div>

            <!-- Owes You Tab Content -->
            <div id="owes-you" class="friends-tab-content">
                <div class="friend-row" data-user-id="2">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Jane Smith">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Jane Smith</div>
                        <div class="friend-balance positive-balance">Owes you ₹750</div>
                    </div>
                </div>
                
                <div class="friend-row" data-user-id="4">
                    <div class="friend-avatar">
                        <img src="https://randomuser.me/api/portraits/women/28.jpg" alt="Emily Davis">
                    </div>
                    <div class="friend-info">
                        <div class="friend-name">Emily Davis</div>
                        <div class="friend-balance positive-balance">Owes you ₹2,100</div>
                    </div>
                </div>
                
                <button class="add-friends-btn" id="addFriendsBtnOwesYou">
                    <i class="fas fa-user-plus"></i> Add More Friends
                </button>
            </div>
        </div>

        <!-- User Detail Container -->
        <div class="user-container" id="userContainer">
            <div class="user-header">
                <div class="user-avatar">
                    <img id="userDetailAvatar" src="" alt="User Avatar">
                </div>
                <div class="user-info">
                    <h3 id="userDetailName"></h3>
                    <p id="userDetailPhone"></p>
                </div>
            </div>

            <div class="user-tabs">
                <button class="user-tab-btn active" data-tab="settle-up">
                    <i class="fas fa-hand-holding-dollar"></i> Settle Up
                </button>
                <button class="user-tab-btn" data-tab="remind">
                    <i class="fas fa-bell"></i> Remind
                </button>
                <button class="user-tab-btn" data-tab="history">
                    <i class="fas fa-history"></i> History
                </button>
                <button class="user-tab-btn" data-tab="charts">
                    <i class="fas fa-chart-pie"></i> Charts
                </button>
            </div>

            <div id="settle-up" class="user-tab-content active">
                <h4>Settle Up with <span id="settleUserName"></span></h4>
                <p>Current balance: <span id="settleBalance" class="balance-display"></span></p>
                
                <div class="form-group">
                    <label for="settleAmount">Amount (₹)</label>
                    <input type="number" id="settleAmount" class="form-control" placeholder="Enter amount">
                </div>
                
                <div class="form-group">
                    <label for="settleNote">Note (Optional)</label>
                    <input type="text" id="settleNote" class="form-control" placeholder="What's this for?">
                </div>
                
                <div class="form-group">
                    <label for="settleMethod">Payment Method</label>
                    <select id="settleMethod" class="form-control">
                        <option value="" disabled selected>Select payment method</option>
                        <option value="cash">Cash</option>
                        <option value="bank">Bank Transfer</option>
                        <option value="upi">UPI</option>
                        <option value="other">Other</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="settleDate">Date</label>
                    <input type="date" id="settleDate" class="form-control">
                </div>
                
                <button class="btn btn-primary">
                    <i class="fas fa-check-circle"></i> Record Payment
                </button>
            </div>

            <div id="remind" class="user-tab-content">
                <h4>Remind <span id="remindUserName"></span></h4>
                <p>Current balance: <span id="remindBalance" class="balance-display"></span></p>
                
                <div class="form-group">
                    <label for="remindMessage">Message</label>
                    <textarea id="remindMessage" class="form-control" rows="4" placeholder="Write a friendly reminder...">Hi there! Just a friendly reminder about the ₹<span id="remindAmount"></span> you owe me. Let me know if you need more time. Thanks!</textarea>
                </div>
                
                <div class="form-group">
                    <label for="remindMethod">Send via</label>
                    <select id="remindMethod" class="form-control">
                        <option value="app">SplitBill App</option>
                        <option value="sms">SMS</option>
                        <option value="email">Email</option>
                        <option value="whatsapp">WhatsApp</option>
                    </select>
                </div>
                
                <button class="btn btn-primary">
                    <i class="fas fa-paper-plane"></i> Send Reminder
                </button>
            </div>

            <div id="history" class="user-tab-content">
                <h4>Transaction History with <span id="historyUserName"></span></h4>
                <p>All your past transactions with this friend</p>
                
                <div class="empty-state">
                    <i class="fas fa-file-invoice-dollar"></i>
                    <h4>No Transactions Yet</h4>
                    <p>You haven't had any transactions with this friend yet. Once you do, they'll appear here.</p>
                </div>
            </div>

            <div id="charts" class="user-tab-content">
                <h4>Expense Charts with <span id="chartsUserName"></span></h4>
                <p>Visual representation of your shared expenses.</p>
                
                <div class="chart-placeholder">
                    <p>Chart visualization would appear here</p>
                </div>
                
                <div class="form-group">
                    <label for="chartPeriod">Time Period</label>
                    <select id="chartPeriod" class="form-control">
                        <option value="all">All Time</option>
                        <option value="year">This Year</option>
                        <option value="month">This Month</option>
                        <option value="week">This Week</option>
                    </select>
                </div>
            </div>
        </div>

      <div class="modal" id="addContactModal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Add New Contact to Splitwise</h3>
            <a href="#" class="btn btn-secondary" id="closeAddContactModal">&times;</a>
        </div>
        <div class="modal-body">
            <!-- This hidden checkbox will control our state -->
            <input type="checkbox" id="showAddForm" class="toggle-checkbox" hidden>
            
            <!-- Add Contact Button Section - acts as the label for our checkbox -->
            <div class="add-contact-header">
                <label for="showAddForm" class="btn btn-primary" id="addNewContactBtn">
                    <span>Add Contact</span>
                    <span class="plus-icon">+</span>
                </label>
            </div>
            
            <!-- Scrollable Contacts List - shown when checkbox is unchecked -->
            <div class="contacts-list-container">
                <div class="contacts-list">
                    <div class="contact-item">
                        <div class="contact-info">
                            <span class="contact-name">John Doe</span>
                            <span class="contact-detail">john@example.com</span>
                        </div>
                        <div class="contact-actions">
                            <a href="#" class="btn btn-sm btn-outline-primary add-btn">Add</a>
                            <a href="#" class="btn btn-sm btn-outline-secondary edit-btn">Edit</a>
                        </div>
                    </div>
                    
                    <div class="contact-item">
                        <div class="contact-info">
                            <span class="contact-name">Jane Smith</span>
                            <span class="contact-detail">(555) 123-4567</span>
                        </div>
                        <div class="contact-actions">
                            <a href="#" class="btn btn-sm btn-outline-primary add-btn">Add</a>
                            <a href="#" class="btn btn-sm btn-outline-secondary edit-btn">Edit</a>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- New Contact Form Container - shown when checkbox is checked -->
          <div class="new-contact-container">
    <form action="/addcontact" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label for="newContactName">Name</label>
            <input type="text" name="name" id="newContactName" class="form-control" placeholder="Enter full name" required>
        </div>
        <div class="form-group">
            <label for="newContactPhoneEmail">Phone or Email</label>
            <input type="text" name="phoneOrEmail" id="newContactPhoneEmail" class="form-control" placeholder="Enter phone or email" required>
        </div>
        <div class="form-group">
            <label for="newContactImage">Profile Image</label>
            <div class="image-upload-container">
                <div class="image-preview" id="imagePreview">
                    <img src="" alt="Image Preview" id="contactImagePreview">
                    <span class="default-text">No image selected</span>
                </div>
                <label for="newContactImage" class="btn btn-outline-secondary">Choose Image</label>
                <input type="file" name="image" id="newContactImage" accept="image/*" hidden>
            </div>
        </div>
        
        <!-- Back button - unchecks the checkbox to return to list view -->
        <a href="/friends" class="btn btn-secondary" id="cancelAddContact">Back</a>
        <button type="submit" class="btn btn-primary" id="submitAddContact">Submit</button>
    </form>
</div>
        </div>
    </div>
</div>

        <!-- Edit Contact Modal -->
        <div class="modal" id="editContactModal">
            <div class="modal-content">
                <div class="modal-header">
                    <h3>Edit Contact Information</h3>
                    <button class="btn-close" id="closeEditContactModal">&times;</button>
                </div>
                <div class="modal-body">
                    <div class="form-group">
                        <label for="editContactName">Full Name</label>
                        <input type="text" id="editContactName" class="form-control">
                    </div>
                    <div class="form-group">
                        <label for="editContactEmail">Email Address</label>
                        <input type="email" id="editContactEmail" class="form-control">
                    </div>
                    <div class="form-group">
                        <label for="editContactPhone">Phone Number</label>
                        <input type="tel" id="editContactPhone" class="form-control">
                    </div>
                    <div class="form-group">
                        <label for="editContactImage">Profile Image URL</label>
                        <input type="text" id="editContactImage" class="form-control" placeholder="Enter image URL">
                    </div>
                </div>
                <div class="modal-footer">
                    <button class="btn btn-secondary" id="cancelEditContact">
                        <i class="fas fa-times"></i> Cancel
                    </button>
                    <button class="btn btn-primary" id="submitEditContact">
                        <i class="fas fa-save"></i> Save Changes
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <div class="footer-container">
            <div class="footer-section">
                <h3>About SplitBill</h3>
                <p>SplitBill helps you easily split expenses with friends and track who owes whom.</p>
                <div class="social-links">
                    <a href="#"><i class="fab fa-facebook-f"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
            
            <div class="footer-section">
                <h3>Quick Links</h3>
                <a href="#">Home</a>
                <a href="#">Features</a>
                <a href="#">Pricing</a>
                <a href="#">FAQ</a>
                <a href="#">Privacy Policy</a>
            </div>
            
            <div class="footer-section">
                <h3>Contact Us</h3>
                <p><i class="fas fa-map-marker-alt"></i> 123 Finance Street, Mumbai, India</p>
                <p><i class="fas fa-phone"></i> +91 9876543210</p>
                <p><i class="fas fa-envelope"></i> support@splitbill.com</p>
            </div>
        </div>
        
        <div class="copyright">
            <p>&copy; 2023 SplitBill. All rights reserved.</p>
        </div>
    </footer>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Navbar animation on page load
            const navbar = document.querySelector('.navbar');
            
            // Animate navbar in
            setTimeout(() => {
                navbar.classList.add('visible');
            }, 100);

            // Mobile menu toggle
            const menuToggle = document.querySelector('.menu-toggle');
            const navLinks = document.querySelector('.nav-links');

            menuToggle.addEventListener('click', () => {
                navLinks.classList.toggle('active');
                menuToggle.classList.toggle('active');
            });

            // Close mobile menu when clicking a link
            document.querySelectorAll('.nav-links a').forEach(link => {
                link.addEventListener('click', () => {
                    navLinks.classList.remove('active');
                    menuToggle.classList.remove('active');
                });
            });

            // Friends tab functionality
            const friendsTabBtns = document.querySelectorAll('.friends-tab-btn');
            const mobileFriendsTabBtns = document.querySelectorAll('.mobile-friends-tab-btn');
            const friendsTabContents = document.querySelectorAll('.friends-tab-content');
            const mobileFriendsTabsToggle = document.querySelector('.mobile-friends-tabs-toggle');
            const mobileFriendsTabsMenu = document.querySelector('.mobile-friends-tabs-menu');
            
            // Desktop tab switching
            friendsTabBtns.forEach(btn => {
                btn.addEventListener('click', () => {
                    // Remove active class from all buttons and contents
                    friendsTabBtns.forEach(btn => btn.classList.remove('active'));
                    friendsTabContents.forEach(content => content.classList.remove('active'));
                    
                    // Add active class to clicked button and corresponding content
                    btn.classList.add('active');
                    const tabId = btn.getAttribute('data-tab');
                    document.getElementById(tabId).classList.add('active');
                    
                    // Update mobile toggle text
                    const tabText = btn.textContent.trim();
                    mobileFriendsTabsToggle.querySelector('span').innerHTML = `<i class="${btn.querySelector('i').className}"></i> ${tabText}`;
                });
            });

            // Mobile tab switching
            mobileFriendsTabBtns.forEach(btn => {
                btn.addEventListener('click', function() {
                    // Remove active class from all buttons and contents
                    mobileFriendsTabBtns.forEach(btn => btn.classList.remove('active'));
                    friendsTabContents.forEach(content => content.classList.remove('active'));
                    
                    // Add active class to clicked button and corresponding content
                    btn.classList.add('active');
                    const tabId = btn.getAttribute('data-tab');
                    document.getElementById(tabId).classList.add('active');
                    
                    // Update mobile toggle text
                    const tabText = btn.textContent.trim();
                    mobileFriendsTabsToggle.querySelector('span').innerHTML = `<i class="${btn.querySelector('i').className}"></i> ${tabText}`;
                    
                    // Close the mobile menu after selection
                    mobileFriendsTabsMenu.classList.remove('active');
                    mobileFriendsTabsToggle.querySelector('i:last-child').className = 'fas fa-chevron-down';
                });
            });

            // Mobile tabs menu toggle
            mobileFriendsTabsToggle.addEventListener('click', function() {
                mobileFriendsTabsMenu.classList.toggle('active');
                const icon = this.querySelector('i:last-child');
                if (mobileFriendsTabsMenu.classList.contains('active')) {
                    icon.classList.replace('fa-chevron-down', 'fa-chevron-up');
                } else {
                    icon.classList.replace('fa-chevron-up', 'fa-chevron-down');
                }
            });

            // User tabs functionality
            const userTabBtns = document.querySelectorAll('.user-tab-btn');
            const userTabContents = document.querySelectorAll('.user-tab-content');
            
            userTabBtns.forEach(btn => {
                btn.addEventListener('click', () => {
                    // Remove active class from all buttons and contents
                    userTabBtns.forEach(btn => btn.classList.remove('active'));
                    userTabContents.forEach(content => content.classList.remove('active'));
                    
                    // Add active class to clicked button and corresponding content
                    btn.classList.add('active');
                    const tabId = btn.getAttribute('data-tab');
                    document.getElementById(tabId).classList.add('active');
                });
            });

            // Friend row click handler
            const friendRows = document.querySelectorAll('.friend-row');
            const friendsContainer = document.getElementById('friendsContainer');
            const userContainer = document.getElementById('userContainer');
            const mainBackBtn = document.getElementById('mainBackBtn');
            
            friendRows.forEach(row => {
                row.addEventListener('click', function() {
                    const userId = this.getAttribute('data-user-id');
                    const userAvatar = this.querySelector('.friend-avatar img').src;
                    const userName = this.querySelector('.friend-name').textContent;
                    const userBalance = this.querySelector('.friend-balance').textContent;
                    const isPositive = this.querySelector('.friend-balance').classList.contains('positive-balance');
                    const isNegative = this.querySelector('.friend-balance').classList.contains('negative-balance');
                    
                    // Set user details in the user container
                    document.getElementById('userDetailAvatar').src = userAvatar;
                    document.getElementById('userDetailName').textContent = userName;
                    document.getElementById('userDetailPhone').textContent = "+91 98765" + Math.floor(10000 + Math.random() * 90000);
                    
                    // Update all tabs with user name
                    document.getElementById('settleUserName').textContent = userName;
                    document.getElementById('remindUserName').textContent = userName;
                    document.getElementById('historyUserName').textContent = userName;
                    document.getElementById('chartsUserName').textContent = userName;
                    
                    // Update balance in relevant tabs
                    const balanceElements = [
                        document.getElementById('settleBalance'),
                        document.getElementById('remindBalance')
                    ];
                    
                    balanceElements.forEach(el => {
                        el.textContent = userBalance;
                        el.className = 'balance-display';
                        if (isPositive) el.classList.add('positive-balance');
                        if (isNegative) el.classList.add('negative-balance');
                    });
                    
                    // Update remind message with amount
                    const amountMatch = userBalance.match(/₹(\d+,\d+|\d+)/);
                    if (amountMatch) {
                        document.getElementById('remindAmount').textContent = amountMatch[1];
                    }
                    
                    // Show user container and hide friends container
                    friendsContainer.style.display = 'none';
                    userContainer.classList.add('active');
                    mainBackBtn.style.display = 'inline-flex';
                    
                    // Reset to first tab
                    userTabBtns.forEach(btn => btn.classList.remove('active'));
                    userTabContents.forEach(content => content.classList.remove('active'));
                    document.querySelector('.user-tab-btn').classList.add('active');
                    document.querySelector('.user-tab-content').classList.add('active');
                    
                    // Scroll to top smoothly
                    window.scrollTo({ top: 0, behavior: 'smooth' });
                });
            });

            // Back button handler
            mainBackBtn.addEventListener('click', function() {
                friendsContainer.style.display = 'block';
                userContainer.classList.remove('active');
                this.style.display = 'none';
                
                // Scroll to top smoothly
                window.scrollTo({ top: 0, behavior: 'smooth' });
            });

            // Add contact modal functionality
            const addContactModal = document.getElementById('addContactModal');
            const addFriendsBtns = document.querySelectorAll('.add-friends-btn, #addFriendsBtnOutstanding, #addFriendsBtnYouOwe, #addFriendsBtnOwesYou');
            const closeAddContactModal = document.getElementById('closeAddContactModal');
            const cancelAddContact = document.getElementById('cancelAddContact');
            const submitAddContact = document.getElementById('submitAddContact');
            
            // Open add contact modal
            addFriendsBtns.forEach(btn => {
                btn.addEventListener('click', function(e) {
                    e.preventDefault();
                    addContactModal.classList.add('active');
                    document.body.style.overflow = 'hidden';
                    
                    // Reset form
                    document.getElementById('contactName').value = '';
                    document.getElementById('contactEmail').value = '';
                    document.getElementById('contactPhone').value = '';
                });
            });
            
            // Close add contact modal
            function closeAddModal() {
                addContactModal.classList.remove('active');
                document.body.style.overflow = 'auto';
            }
            
            closeAddContactModal.addEventListener('click', closeAddModal);
            cancelAddContact.addEventListener('click', closeAddModal);
            
            // Submit add contact form
            submitAddContact.addEventListener('click', function() {
                const contactName = document.getElementById('contactName').value.trim();
                const contactEmail = document.getElementById('contactEmail').value.trim();
                const contactPhone = document.getElementById('contactPhone').value.trim();
                
                if (contactName && (contactEmail || contactPhone)) {
                    // Close add modal
                    closeAddModal();
                    
                    // Set values in verify modal
                    document.getElementById('verifyContactName').textContent = contactName;
                    
                    if (contactEmail) {
                        document.getElementById('verifyContactInfo').textContent = `Email: ${contactEmail}`;
                    } else {
                        document.getElementById('verifyContactInfo').textContent = `Phone: ${contactPhone}`;
                    }
                    
                    // Generate random avatar for demo
                    const randomGender = Math.random() > 0.5 ? 'men' : 'women';
                    const randomId = Math.floor(Math.random() * 100);
                    const avatarUrl = `https://randomuser.me/api/portraits/${randomGender}/${randomId}.jpg`;
                    document.getElementById('verifyContactAvatar').querySelector('img').src = avatarUrl;
                    
                    // Also set in edit modal for consistency
                    document.getElementById('editContactName').value = contactName;
                    document.getElementById('editContactEmail').value = contactEmail;
                    document.getElementById('editContactPhone').value = contactPhone;
                    document.getElementById('editContactImage').value = avatarUrl;
                    
                    // Open verify modal
                    document.getElementById('verifyContactModal').classList.add('active');
                } else {
                    alert('Please fill in at least name and email or phone number');
                }
            });

            // Verify contact modal functionality
            const verifyContactModal = document.getElementById('verifyContactModal');
            const closeVerifyContactModal = document.getElementById('closeVerifyContactModal');
            const editContactBtn = document.getElementById('editContactBtn');
            const finishContactBtn = document.getElementById('finishContactBtn');
            
            // Close verify contact modal
            closeVerifyContactModal.addEventListener('click', function() {
                verifyContactModal.classList.remove('active');
                document.body.style.overflow = 'auto';
            });
            
            // Edit contact button
            editContactBtn.addEventListener('click', function() {
                verifyContactModal.classList.remove('active');
                document.getElementById('editContactModal').classList.add('active');
            });
            
            // Finish contact button
            finishContactBtn.addEventListener('click', function() {
                verifyContactModal.classList.remove('active');
                document.body.style.overflow = 'auto';
                
                // In a real app, you would add the contact to your list here
                const contactName = document.getElementById('editContactName').value;
                
                // Show success notification
                const notification = document.createElement('div');
                notification.className = 'notification';
                notification.innerHTML = `
                    <div style="position: fixed; bottom: 20px; right: 20px; background: #10b981; color: white; padding: 15px 25px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); display: flex; align-items: center; z-index: 2000; animation: slideIn 0.3s ease-out;">
                        <i class="fas fa-check-circle" style="margin-right: 10px;"></i>
                        <span>${contactName} has been added to your contacts!</span>
                    </div>
                `;
                document.body.appendChild(notification);
                
                // Remove notification after 3 seconds
                setTimeout(() => {
                    notification.style.animation = 'fadeOut 0.3s ease-out';
                    setTimeout(() => notification.remove(), 300);
                }, 3000);
            });

            // Edit contact modal functionality
            const editContactModal = document.getElementById('editContactModal');
            const closeEditContactModal = document.getElementById('closeEditContactModal');
            const cancelEditContact = document.getElementById('cancelEditContact');
            const submitEditContact = document.getElementById('submitEditContact');
            
            // Close edit contact modal
            closeEditContactModal.addEventListener('click', function() {
                editContactModal.classList.remove('active');
                document.body.style.overflow = 'auto';
            });
            
            cancelEditContact.addEventListener('click', function() {
                editContactModal.classList.remove('active');
                verifyContactModal.classList.add('active');
            });
            
            // Submit edit contact form
            submitEditContact.addEventListener('click', function() {
                const contactName = document.getElementById('editContactName').value.trim();
                const contactEmail = document.getElementById('editContactEmail').value.trim();
                const contactPhone = document.getElementById('editContactPhone').value.trim();
                const contactImage = document.getElementById('editContactImage').value.trim();
                
                if (contactName && (contactEmail || contactPhone)) {
                    // Update verify modal with new values
                    document.getElementById('verifyContactName').textContent = contactName;
                    
                    if (contactEmail) {
                        document.getElementById('verifyContactInfo').textContent = `Email: ${contactEmail}`;
                    } else {
                        document.getElementById('verifyContactInfo').textContent = `Phone: ${contactPhone}`;
                    }
                    
                    if (contactImage) {
                        document.getElementById('verifyContactAvatar').querySelector('img').src = contactImage;
                    }
                    
                    // Close edit modal and reopen verify modal
                    editContactModal.classList.remove('active');
                    verifyContactModal.classList.add('active');
                } else {
                    alert('Please fill in at least name and email or phone number');
                }
            });

            // Add scroll effect to navbar
            let lastScroll = 0;
            window.addEventListener('scroll', function() {
                const currentScroll = window.scrollY;
                
                if (currentScroll <= 0) {
                    navbar.style.boxShadow = 'none';
                    navbar.style.height = '70px';
                    return;
                }
                
                if (currentScroll > lastScroll && currentScroll > 70) {
                    // Scroll down
                    navbar.style.transform = 'translateY(-100%)';
                } else if (currentScroll < lastScroll) {
                    // Scroll up
                    navbar.style.transform = 'translateY(0)';
                    navbar.style.boxShadow = '0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06)';
                }
                
                lastScroll = currentScroll;
            });

            // Close modals when clicking outside
            document.querySelectorAll('.modal').forEach(modal => {
                modal.addEventListener('click', function(e) {
                    if (e.target === this) {
                        this.classList.remove('active');
                        document.body.style.overflow = 'auto';
                    }
                });
            });

            // Add animation for friend rows when they come into view
            const observerOptions = {
                threshold: 0.1
            };

            const observer = new IntersectionObserver((entries, observer) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                        observer.unobserve(entry.target);
                    }
                });
            }, observerOptions);

            document.querySelectorAll('.friend-row').forEach(row => {
                row.style.opacity = '0';
                row.style.transform = 'translateY(20px)';
                row.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(row);
            });

            // Set today's date as default for settle up date
            document.getElementById('settleDate').valueAsDate = new Date();
        });
    </script>
</body>
</html>