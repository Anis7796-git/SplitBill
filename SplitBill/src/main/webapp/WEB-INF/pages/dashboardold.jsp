<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Split Bill</title>
<!-- Font Awesome for icons -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
/* Reset and base styles */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
	background-color: #f5f7fa;
	color: #333;
	overflow-x: hidden;
	display: flex;
	flex-direction: column;
	min-height: 100vh;
}

/* Navbar styles */
.navbar {
	background: linear-gradient(135deg, #6e8efb, #a777e3);
	color: white;
	height: 70px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 0 30px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	position: fixed;
	width: 100%;
	top: 0;
	z-index: 1000;
	transform: translateY(-100%);
	opacity: 0;
}

.navbar.visible {
	transform: translateY(0);
	opacity: 1;
	transition: all 0.5s ease-out;
}

.logo {
	font-size: 24px;
	font-weight: bold;
	letter-spacing: 1px;
	display: flex;
	align-items: center;
}

.logo i {
	margin-right: 10px;
	font-size: 28px;
}

.nav-links {
	display: flex;
	list-style: none;
}

.nav-links li {
	margin-left: 30px;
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
}

.nav-links a i {
	margin-right: 8px;
	font-size: 18px;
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
	width: 30px;
	height: 21px;
	cursor: pointer;
}

.menu-toggle span {
	display: block;
	height: 3px;
	width: 100%;
	background: white;
	border-radius: 3px;
	transition: all 0.3s ease;
}

/* Notification badge */
.badge {
	position: absolute;
	top: -8px;
	right: -8px;
	background-color: #ff4757;
	color: white;
	border-radius: 50%;
	width: 18px;
	height: 18px;
	display: flex;
	justify-content: center;
	align-items: center;
	font-size: 10px;
	font-weight: bold;
}

/* Main content styles */
.main-content {
	margin-top: 70px;
	padding: 30px;
	flex: 1;
}

/* Tabs styling */
.tabs {
	display: flex;
	margin-bottom: 20px;
	border-bottom: 1px solid #ddd;
	position: relative;
}

.tab-btn {
	padding: 10px 20px;
	background: none;
	border: none;
	cursor: pointer;
	font-size: 16px;
	color: #666;
	position: relative;
	display: flex;
	align-items: center;
}

.tab-btn i {
	margin-right: 8px;
}

.tab-btn.active {
	color: #6e8efb;
	font-weight: bold;
}

.tab-btn.active::after {
	content: '';
	position: absolute;
	bottom: -1px;
	left: 0;
	width: 100%;
	height: 3px;
	background: #6e8efb;
}

.tab-content {
	display: none;
	padding: 20px;
	background: white;
	border-radius: 5px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
	animation: fadeIn 0.3s ease;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(10px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
.tab-content.active {
	display: block;
}

/* Mobile tabs */
.mobile-tabs-toggle {
	display: none;
	width: 100%;
	padding: 15px;
	background: #6e8efb;
	color: white;
	border: none;
	border-radius: 5px;
	margin-bottom: 10px;
	cursor: pointer;
	font-weight: bold;
	justify-content: space-between;
	align-items: center;
}

.mobile-tabs-menu {
	display: none;
	flex-direction: column;
	background: white;
	border-radius: 5px;
	overflow: hidden;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
	margin-bottom: 20px;
}

.mobile-tabs-menu.active {
	display: flex;
}

.mobile-tab-btn {
	padding: 15px;
	border: none;
	background: none;
	text-align: left;
	cursor: pointer;
	border-bottom: 1px solid #eee;
	display: flex;
	align-items: center;
}

.mobile-tab-btn i {
	margin-right: 10px;
	color: #6e8efb;
}

.mobile-tab-btn:last-child {
	border-bottom: none;
}

.mobile-tab-btn.active {
	background: #f5f7fa;
	font-weight: bold;
	color: #6e8efb;
}

/* Footer styling */
footer {
	background: #2c3e50;
	color: white;
	padding: 40px 0;
}

.footer-container {
	display: flex;
	justify-content: space-around;
	max-width: 1200px;
	margin: 0 auto;
	flex-wrap: wrap;
}

.footer-section {
	flex: 1;
	min-width: 250px;
	padding: 0 20px;
	margin-bottom: 20px;
}

.footer-section h3 {
	margin-bottom: 20px;
	font-size: 18px;
	position: relative;
	padding-bottom: 10px;
}

.footer-section h3::after {
	content: '';
	position: absolute;
	bottom: 0;
	left: 0;
	width: 50px;
	height: 2px;
	background: #6e8efb;
}

.footer-section p, .footer-section a {
	color: #ecf0f1;
	margin-bottom: 10px;
	display: block;
	text-decoration: none;
}

.footer-section a:hover {
	color: #6e8efb;
}

.social-links {
	display: flex;
	gap: 15px;
	margin-top: 20px;
}

.social-links a {
	color: white;
	font-size: 20px;
}

.copyright {
	text-align: center;
	padding-top: 20px;
	border-top: 1px solid #34495e;
	margin-top: 20px;
	color: #bdc3c7;
	font-size: 14px;
}

/* Responsive styles */
@media ( max-width : 768px) {
	.nav-links {
		position: fixed;
		top: 70px;
		left: -100%;
		width: 100%;
		height: calc(100vh - 70px);
		background: linear-gradient(135deg, #6e8efb, #a777e3);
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
	.tabs {
		display: none;
	}
	.mobile-tabs-toggle {
		display: flex;
	}
	.footer-container {
		flex-direction: column;
		padding: 0 20px;
	}
}
</style>
</head>
<body>
	<!-- Navbar -->
	<nav class="navbar">
		<div class="logo">
			<i class="fas fa-chart-line"></i> <span>Split Bill</span>
		</div>
		<ul class="nav-links">
			<li><a href="#"> <i class="fas fa-users"></i> <span>Groups</span>
					<span class="badge">3</span>
			</a></li>
			<li><a href="/friends"> <i class="fas fa-user-friends"></i>
					<span>Friends</span> <span class="badge">12</span>
			</a></li>

			<li><a href="#"> <i class="fas fa-bolt"></i> <span>Active</span>
			</a></li>
			<li><a href="#"> <i class="fas fa-user-circle"></i> <span>Account</span>
			</a></li>
		</ul>
		<div class="menu-toggle">
			<span></span> <span></span> <span></span>
		</div>
	</nav>

	<!-- Main Content -->
	<div class="main-content">
		<h1>Welcome to Your Dashboard</h1>

		<!-- Desktop Tabs Section -->
		<div class="tabs-container">
			<div class="tabs">
				<button class="tab-btn active" data-tab="all-groups">
					<i class="fas fa-users"></i> <span>All Groups</span>
				</button>
				<button class="tab-btn" data-tab="outstanding-balances">
					<i class="fas fa-scale-balanced"></i> <span>Outstanding
						Balances</span>
				</button>
				<button class="tab-btn" data-tab="groups-you-owe">
					<i class="fas fa-hand-holding-dollar"></i> <span>Groups You
						Owe</span>
				</button>
				<button class="tab-btn" data-tab="groups-owe-you">
					<i class="fas fa-money-bill-transfer"></i> <span>Groups That
						Owe You</span>
				</button>
			</div>

			<!-- Mobile Tabs Section -->
			<button class="mobile-tabs-toggle">
				<span>Select Tab</span> <i class="fas fa-chevron-down"></i>
			</button>

			<div class="mobile-tabs-menu">
				<button class="mobile-tab-btn active" data-tab="all-groups">
					<i class="fas fa-users"></i> <span>All Groups</span>
				</button>
				<button class="mobile-tab-btn" data-tab="outstanding-balances">
					<i class="fas fa-scale-balanced"></i> <span>Outstanding
						Balances</span>
				</button>
				<button class="mobile-tab-btn" data-tab="groups-you-owe">
					<i class="fas fa-hand-holding-dollar"></i> <span>Groups You
						Owe</span>
				</button>
				<button class="mobile-tab-btn" data-tab="groups-owe-you">
					<i class="fas fa-money-bill-transfer"></i> <span>Groups That
						Owe You</span>
				</button>
			</div>

			<!-- Tab Contents -->
			<div class="tab-content active" id="all-groups">
				<h2>All Your Groups</h2>
				<p>Here you can see all the groups you're a member of.</p>
				<p>Manage your groups and view their details.</p>
			</div>

			<div class="tab-content" id="outstanding-balances">
				<h2>Outstanding Balances</h2>
				<p>View all outstanding balances across all your groups.</p>
				<p>See who owes whom and settle up your debts.</p>
			</div>

			<div class="tab-content" id="groups-you-owe">
				<h2>Groups You Owe</h2>
				<p>These are the groups where you have outstanding payments.</p>
				<p>Make payments to clear your balances.</p>
			</div>

			<div class="tab-content" id="groups-owe-you">
				<h2>Groups That Owe You</h2>
				<p>These are the groups where others owe you money.</p>
				<p>Track pending payments coming to you.</p>
			</div>
		</div>
	</div>

	<!-- Footer -->
	<footer>
		<div class="footer-container">
			<div class="footer-section">
				<h3>About Us</h3>
				<p>SocialDash helps you connect with friends and manage your
					social networks all in one place.</p>
				<div class="social-links">
					<a href="#"><i class="fab fa-facebook"></i></a> <a href="#"><i
						class="fab fa-twitter"></i></a> <a href="#"><i
						class="fab fa-instagram"></i></a> <a href="#"><i
						class="fab fa-linkedin"></i></a>
				</div>
			</div>

			<div class="footer-section">
				<h3>Quick Links</h3>
				<a href="#">Home</a> <a href="#">Features</a> <a href="#">Pricing</a>
				<a href="#">FAQ</a>
			</div>

			<div class="footer-section">
				<h3>Contact</h3>
				<p>
					<i class="fas fa-map-marker-alt"></i> 123 Main St, City
				</p>
				<p>
					<i class="fas fa-phone"></i> (123) 456-7890
				</p>
				<p>
					<i class="fas fa-envelope"></i> info@socialdash.com
				</p>
			</div>
		</div>

		<div class="copyright">
			<p>&copy; 2023 SocialDash. All rights reserved.</p>
		</div>
	</footer>

	<script>
        // Navbar animation on page load
        document.addEventListener('DOMContentLoaded', function() {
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

            // Tab functionality
            const tabBtns = document.querySelectorAll('.tab-btn');
            const mobileTabBtns = document.querySelectorAll('.mobile-tab-btn');
            const tabContents = document.querySelectorAll('.tab-content');
            const mobileTabsToggle = document.querySelector('.mobile-tabs-toggle');
            const mobileTabsMenu = document.querySelector('.mobile-tabs-menu');
            
            // Desktop tab switching
            tabBtns.forEach(btn => {
                btn.addEventListener('click', () => {
                    // Remove active class from all buttons and contents
                    tabBtns.forEach(btn => btn.classList.remove('active'));
                    tabContents.forEach(content => content.classList.remove('active'));
                    
                    // Add active class to clicked button and corresponding content
                    btn.classList.add('active');
                    const tabId = btn.getAttribute('data-tab');
                    document.getElementById(tabId).classList.add('active');
                });
            });

            // Mobile tab switching
            mobileTabBtns.forEach(btn => {
                btn.addEventListener('click', () => {
                    // Remove active class from all buttons and contents
                    mobileTabBtns.forEach(btn => btn.classList.remove('active'));
                    tabContents.forEach(content => content.classList.remove('active'));
                    
                    // Add active class to clicked button and corresponding content
                    btn.classList.add('active');
                    const tabId = btn.getAttribute('data-tab');
                    document.getElementById(tabId).classList.add('active');
                    
                    // Close the mobile menu after selection
                    mobileTabsMenu.classList.remove('active');
                    mobileTabsToggle.querySelector('i').classList.remove('fa-chevron-up');
                    mobileTabsToggle.querySelector('i').classList.add('fa-chevron-down');
                });
            });

            // Mobile tabs menu toggle
            mobileTabsToggle.addEventListener('click', () => {
                mobileTabsMenu.classList.toggle('active');
                const icon = mobileTabsToggle.querySelector('i');
                if (mobileTabsMenu.classList.contains('active')) {
                    icon.classList.remove('fa-chevron-down');
                    icon.classList.add('fa-chevron-up');
                } else {
                    icon.classList.remove('fa-chevron-up');
                    icon.classList.add('fa-chevron-down');
                }
            });

            // Add scroll effect to navbar
            window.addEventListener('scroll', function() {
                const navbar = document.querySelector('.navbar');
                if (window.scrollY > 50) {
                    navbar.style.boxShadow = '0 2px 10px rgba(0, 0, 0, 0.1)';
                    navbar.style.height = '60px';
                } else {
                    navbar.style.boxShadow = '0 4px 15px rgba(0, 0, 0, 0.1)';
                    navbar.style.height = '70px';
                }
            });
        });
    </script>
</body>
</html>