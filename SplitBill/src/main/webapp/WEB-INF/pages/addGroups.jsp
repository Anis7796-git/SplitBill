<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SplitBill - New Group</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: #333;
	line-height: 1.6;
	min-height: 100vh;
	padding: 20px;
}

/* Header */
.header {
	background-color: white;
	padding: 1rem;
	box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
	border-radius: 8px;
	margin-bottom: 1.5rem;
	max-width: 600px;
	margin-left: auto;
	margin-right: auto;
}

.brand-name {
	font-size: 1.5rem;
	font-weight: 600;
	color: #444;
	text-align: center;
}

/* Main Content */
.main-content {
	max-width: 600px;
	margin: 0 auto;
}

.form-container {
	background: white;
	border-radius: 10px;
	padding: 1.5rem;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	/* Ensure container doesn't scroll */
	overflow: hidden;
	/* Limit height to viewport minus header and padding */
	max-height: calc(100vh - 120px);
	display: flex;
	flex-direction: column;
	flex: 1;
}

.form-content {
	overflow-y: auto;
	scrollbar-width: none; /* Firefox */
	-ms-overflow-style: none; /* IE and Edge */
	height: 100%; /* Fill parent container */
	scroll-behavior: smooth; /* Smooth scrolling */
}

.form-content::-webkit-scrollbar {
	display: none; /* Chrome, Safari, Opera */
}

.form-title {
	font-size: 1.3rem;
	margin-bottom: 1.2rem;
	color: #333;
	font-weight: 500;
	text-align: center;
}

.form-group {
	margin-bottom: 1.2rem;
}

.form-label {
	display: block;
	margin-bottom: 0.4rem;
	font-weight: 500;
	font-size: 0.95rem;
}

.form-input {
	width: 100%;
	padding: 0.6rem 0.8rem;
	border: 1px solid #ddd;
	border-radius: 5px;
	font-size: 0.95rem;
	transition: border-color 0.3s;
}

.form-input:focus {
	outline: none;
	border-color: #20c997;
}

.form-section-title {
	font-size: 1rem;
	margin: 1.5rem 0 0.8rem;
	color: #495057;
	font-weight: 500;
}

.member-list {
	list-style: none;
	margin: 0.8rem 0;
}

.member-item {
	display: flex;
	align-items: center;
	padding: 0.6rem 0;
	border-bottom: 1px solid #eee;
}

.member-info {
	flex: 1;
	display: flex;
	align-items: center;
	font-size: 0.9rem;
}

.member-inputs {
	display: flex;
	gap: 8px;
	flex: 1;
}

.member-name {
	flex: 1;
	min-width: 120px;
}

.member-email {
	flex: 2;
	min-width: 180px;
}

.remove-member {
	color: #dc3545;
	background: none;
	border: none;
	cursor: pointer;
	font-size: 1.1rem;
	margin-left: 0.8rem;
	padding: 0 0.3rem;
}

.add-person-btn {
	background: none;
	border: none;
	color: #20c997;
	font-size: 0.95rem;
	cursor: pointer;
	display: flex;
	align-items: center;
	margin-top: 0.8rem;
	padding: 0.3rem 0;
}

.add-person-btn svg {
	margin-right: 0.4rem;
	width: 16px;
	height: 16px;
}

.radio-group {
	display: flex;
	flex-wrap: wrap;
	gap: 0.8rem;
	margin-top: 0.5rem;
}

.radio-option {
	display: flex;
	align-items: center;
	font-size: 0.9rem;
}

.radio-option input {
	margin-right: 0.4rem;
}

.info-text {
	color: #6c757d;
	font-size: 0.85rem;
	margin-top: 0.4rem;
	line-height: 1.4;
}

.toggle-switch {
	position: relative;
	display: inline-block;
	width: 42px;
	height: 20px;
	margin-right: 8px;
}

.toggle-switch input {
	opacity: 0;
	width: 0;
	height: 0;
}

.toggle-slider {
	position: absolute;
	cursor: pointer;
	top: 0;
	left: 0;
	right: 0;
	bottom: 0;
	background-color: #ccc;
	transition: .4s;
	border-radius: 20px;
}

.toggle-slider:before {
	position: absolute;
	content: "";
	height: 14px;
	width: 14px;
	left: 3px;
	bottom: 3px;
	background-color: white;
	transition: .4s;
	border-radius: 50%;
}

input:checked+.toggle-slider {
	background-color: #20c997;
}

input:checked+.toggle-slider:before {
	transform: translateX(22px);
}

.toggle-container {
	display: flex;
	align-items: center;
	margin: 0.8rem 0;
	font-size: 0.9rem;
}

.advanced-settings {
	margin-top: 1.5rem;
	padding-top: 1rem;
	border-top: 1px solid #eee;
}

.save-btn {
	background-color: #20c997;
	color: white;
	border: none;
	padding: 0.6rem 1.2rem;
	border-radius: 5px;
	font-size: 0.95rem;
	cursor: pointer;
	margin-top: 1.2rem;
	transition: background-color 0.3s;
	width: 100%;
}

.save-btn:hover {
	background-color: #1ba085;
}

.profile-image-upload {
	display: flex;
	align-items: center;
	margin: 0.8rem 0;
}

.profile-image-preview {
	width: 50px;
	height: 50px;
	border-radius: 50%;
	background-color: #e9ecef;
	display: flex;
	align-items: center;
	justify-content: center;
	overflow: hidden;
	margin-right: 0.8rem;
}

.profile-image-preview img {
	width: 100%;
	height: 100%;
	object-fit: cover;
}

.upload-btn {
	background-color: #f8f9fa;
	border: 1px dashed #adb5bd;
	padding: 0.4rem 0.8rem;
	border-radius: 4px;
	cursor: pointer;
	font-size: 0.85rem;
}

.upload-btn:hover {
	background-color: #e9ecef;
}

/* Icons */
.icon {
	width: 18px;
	height: 18px;
	fill: currentColor;
}

/* Responsive */
@media ( max-width : 600px) {
	body {
		padding: 10px;
	}
	.header {
		padding: 0.8rem;
	}
	.form-container {
		padding: 1.2rem;
		max-height: calc(100vh - 100px);
	}
	.member-inputs {
		flex-direction: column;
		gap: 5px;
	}
	.member-name, .member-email {
		width: 100%;
		min-width: auto;
	}
	.radio-group {
		gap: 0.5rem;
	}
}
</style>
</head>

<body>
	<!-- Header -->
	<header class="header">
		<div>
			<h1 class="brand-name">SplitBill</h1>
		</div>
	</header>

	<!-- Main Content -->
	<main class="main-content">
		<div class="form-container">
			<div class="form-content">
				<h1 class="form-title">START A NEW GROUP</h1>
				<form action="/groups/addGroup" method="POST" enctype="multipart/form-data" id="groupForm">
					<!-- Group Name -->
					<div class="form-group">
						<label for="group-name" class="form-label">My group shall be called...</label> 
						<input type="text" name="groupName" id="group-name" class="form-input" placeholder="Enter group name" value="Biloli">
					</div>

					<!-- Group Members -->
					<h2 class="form-section-title">GROUP MEMBERS</h2>
					<p class="info-text">
						Lots of people to add? Send your friends an <strong>invite link.</strong>
					</p>

					<!-- Hidden input for JSON members data -->
					<input type="hidden" name="membersJson" id="membersJson">
					
					<ul id="memberList">
						<!-- Initial member item -->
						<li class="member-item">
							<div class="member-inputs">
								<input type="text" class="form-input member-name" placeholder="Name" value="Anis Shalith">
								<input type="email" class="form-input member-email" placeholder="Email address (optional)" value="anis.sk6834@gmail.com">
							</div>
							<button type="button" class="remove-member" onclick="removeMember(this)">×</button>
						</li>
					</ul>

					<button type="button" class="add-person-btn" onclick="addMemberField()">
						<svg class="icon" viewBox="0 0 24 24">
							<path d="M19 13h-6v6h-2v-6H5v-2h6V5h2v6h6v2z" />
						</svg>
						Add a person
					</button>

					<!-- Group Type -->
					<h2 class="form-section-title">GROUP TYPE</h2>
					<div class="radio-group">
						<label class="radio-option"> 
							<input type="radio" name="type" value="HOME" checked> Home
						</label> 
						<label class="radio-option"> 
							<input type="radio" name="type" value="TRIP"> Trip
						</label> 
						<label class="radio-option"> 
							<input type="radio" name="type" value="COUPLE"> Couple
						</label> 
						<label class="radio-option"> 
							<input type="radio" name="type" value="OTHER"> Other
						</label>
					</div>

					<!-- Profile Image -->
					<div class="profile-image-upload">
						<div class="profile-image-preview">
							<svg class="icon" viewBox="0 0 24 24" style="width: 24px; height: 24px;">
								<path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z" />
							</svg>
						</div>
						<label class="upload-btn"> 
							Upload group image 
							<input type="file" name="profileImage" accept="image/*" style="display: none;">
						</label>
					</div>

					<!-- Simplify Debts -->
					<div class="toggle-container">
						<label class="toggle-switch"> 
							<input type="checkbox" name="simplifyDebts" checked> 
							<span class="toggle-slider"></span>
						</label> 
						<span>SIMPLIFY GROUP DEBTS?</span>
					</div>

					<button type="submit" class="save-btn">Save</button>
				</form>
			</div>
		</div>
	</main>

	<script>
		// Track member count
		let memberCount = 1;
		
		// Add new member field
		function addMemberField() {
			memberCount++;
			const memberList = document.getElementById('memberList');
			
			const newMember = document.createElement('li');
			newMember.className = 'member-item';
			newMember.innerHTML = `
				<div class="member-inputs">
					<input type="text" class="form-input member-name" placeholder="Name">
					<input type="email" class="form-input member-email" placeholder="Email address (optional)">
				</div>
				<button type="button" class="remove-member" onclick="removeMember(this)">×</button>
			`;
			
			memberList.appendChild(newMember);
		}

		// Remove member field
		function removeMember(button) {
			const memberItem = button.closest('.member-item');
			memberItem.remove();
		}

		// Profile image upload preview
		const profileImageInput = document.querySelector('.profile-image-upload input[type="file"]');
		const profileImagePreview = document.querySelector('.profile-image-preview');
		
		profileImageInput.addEventListener('change', function(e) {
			const file = e.target.files[0];
			if (file) {
				const reader = new FileReader();
				reader.onload = function(event) {
					profileImagePreview.innerHTML = `<img src="${event.target.result}" alt="Group Image">`;
				};
				reader.readAsDataURL(file);
			}
		});
		
		// Form submission handler
		document.getElementById('groupForm').addEventListener('submit', function(e) {
			// Prevent default form submission
			e.preventDefault();
			
			// Collect all member data
			const memberItems = document.querySelectorAll('.member-item');
			const members = [];
			
			memberItems.forEach(item => {
				const name = item.querySelector('.member-name').value;
				const email = item.querySelector('.member-email').value;
				
				if (name) { // Only add if name is provided
					members.push({
						name: name,
						email: email || null
					});
				}
			});
			
			// Set the JSON data in the hidden field
			document.getElementById('membersJson').value = JSON.stringify(members);
			
			// Submit the form programmatically
			this.submit();
		});
	</script>
</body>
</html>