<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>The Aurelia | Luxury Hotel & Resort</title>
<!-- Google Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Playfair+Display:ital,wght@0,400..900;1,400..900&display=swap" rel="stylesheet">
<!-- FontAwesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

<style>
:root {
	--bg-primary: #030712;
	--bg-secondary: #0b1528;
	--color-gold: #d4af37;
	--color-gold-hover: #f3e5ab;
	--text-primary: #f3f4f6;
	--text-secondary: #9ca3af;
	--border-color: rgba(212, 175, 55, 0.2);
	--border-hover: rgba(212, 175, 55, 0.5);
	--shadow-luxury: 0 10px 40px rgba(0, 0, 0, 0.6), 0 0 20px rgba(212, 175, 55, 0.05);
	--glass-bg: rgba(11, 21, 40, 0.65);
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Inter', sans-serif;
}

h1, h2, h3, h4, .brand-name {
	font-family: 'Playfair Display', serif;
	font-weight: 600;
	letter-spacing: 0.5px;
}

body {
	background-color: var(--bg-primary);
	background-image: 
		radial-gradient(at 0% 0%, rgba(212, 175, 55, 0.07) 0px, transparent 50%),
		radial-gradient(at 100% 100%, rgba(11, 21, 40, 0.4) 0px, transparent 50%);
	background-size: cover;
	background-attachment: fixed;
	color: var(--text-primary);
	min-height: 100vh;
	display: flex;
	flex-direction: column;
}

nav {
	background: rgba(3, 7, 18, 0.85);
	backdrop-filter: blur(15px);
	-webkit-backdrop-filter: blur(15px);
	padding: 20px 60px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 1px solid var(--border-color);
	box-shadow: 0 4px 30px rgba(0, 0, 0, 0.5);
	position: sticky;
	top: 0;
	z-index: 1000;
}

.logo {
	display: flex;
	align-items: center;
	gap: 15px;
	text-decoration: none;
}

.logo-icon {
	font-size: 28px;
	color: var(--color-gold);
	text-shadow: 0 0 10px rgba(212, 175, 55, 0.3);
}

.brand-name {
	font-size: 26px;
	color: var(--text-primary);
	text-transform: uppercase;
	letter-spacing: 3px;
	transition: color 0.3s;
}

.brand-name span {
	color: var(--color-gold);
}

.nav-links {
	display: flex;
	gap: 35px;
	align-items: center;
}

.nav-links a {
	color: var(--text-primary);
	text-decoration: none;
	font-weight: 500;
	font-size: 14px;
	text-transform: uppercase;
	letter-spacing: 1.5px;
	transition: all 0.3s ease;
	position: relative;
	padding: 5px 0;
}

.nav-links a::after {
	content: '';
	position: absolute;
	bottom: 0;
	left: 0;
	width: 0;
	height: 1.5px;
	background-color: var(--color-gold);
	transition: width 0.3s ease;
}

.nav-links a:hover {
	color: var(--color-gold);
}

.nav-links a:hover::after {
	width: 100%;
}

.container {
	max-width: 1200px;
	width: 90%;
	margin: 50px auto;
	background: var(--glass-bg);
	padding: 45px;
	border-radius: 20px;
	border: 1px solid var(--border-color);
	box-shadow: var(--shadow-luxury);
	backdrop-filter: blur(12px);
	-webkit-backdrop-filter: blur(12px);
}

h2.section-title {
	font-size: 36px;
	color: var(--text-primary);
	border-bottom: 1px solid var(--border-color);
	padding-bottom: 15px;
	margin-bottom: 35px;
	text-align: center;
	position: relative;
}

h2.section-title::after {
	content: '';
	position: absolute;
	bottom: -1px;
	left: 50%;
	transform: translateX(-50%);
	width: 100px;
	height: 3px;
	background: var(--color-gold);
}

/* Luxury Tables */
table {
	width: 100%;
	border-collapse: separate;
	border-spacing: 0 10px;
	margin-top: 25px;
}

th {
	background-color: rgba(212, 175, 55, 0.08);
	color: var(--color-gold);
	font-weight: 600;
	text-transform: uppercase;
	font-size: 13px;
	letter-spacing: 1.5px;
	padding: 18px 20px;
	text-align: left;
	border-bottom: 1px solid var(--border-color);
}

td {
	padding: 18px 20px;
	background: rgba(255, 255, 255, 0.02);
	border-top: 1px solid rgba(255, 255, 255, 0.05);
	border-bottom: 1px solid rgba(255, 255, 255, 0.05);
	font-size: 14px;
	color: var(--text-primary);
	transition: background 0.3s;
}

td:first-child {
	border-left: 1px solid rgba(255, 255, 255, 0.05);
	border-top-left-radius: 8px;
	border-bottom-left-radius: 8px;
}

td:last-child {
	border-right: 1px solid rgba(255, 255, 255, 0.05);
	border-top-right-radius: 8px;
	border-bottom-right-radius: 8px;
}

tr:hover td {
	background: rgba(212, 175, 55, 0.05);
	border-color: rgba(212, 175, 55, 0.15);
}

/* Premium Buttons */
.btn {
	background: transparent;
	color: var(--color-gold);
	border: 1.5px solid var(--color-gold);
	padding: 10px 22px;
	border-radius: 6px;
	cursor: pointer;
	font-weight: 600;
	font-size: 13px;
	text-transform: uppercase;
	letter-spacing: 1px;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	text-decoration: none;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 8px;
	outline: none;
}

.btn:hover {
	background: var(--color-gold);
	color: var(--bg-primary);
	box-shadow: 0 0 15px rgba(212, 175, 55, 0.4);
}

.btn-primary {
	background: var(--color-gold);
	color: var(--bg-primary);
}

.btn-primary:hover {
	background: var(--color-gold-hover);
	box-shadow: 0 0 20px rgba(212, 175, 55, 0.6);
}

.btn-danger {
	color: #ef4444;
	border-color: #ef4444;
}

.btn-danger:hover {
	background: #ef4444;
	color: white;
	box-shadow: 0 0 15px rgba(239, 68, 68, 0.4);
}

.btn-sm {
	padding: 6px 14px;
	font-size: 11px;
	border-radius: 4px;
}

/* Room Grid Layout */
.grid-container {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
	gap: 30px;
	margin-top: 20px;
}

.card {
	background: rgba(11, 21, 40, 0.4);
	border-radius: 12px;
	border: 1px solid var(--border-color);
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	overflow: hidden;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	box-shadow: 0 4px 20px rgba(0,0,0,0.3);
}

.card:hover {
	transform: translateY(-8px);
	border-color: var(--color-gold);
	box-shadow: 0 12px 30px rgba(212, 175, 55, 0.15);
}

.card-img-container {
	position: relative;
	height: 200px;
	overflow: hidden;
}

.card img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: transform 0.6s ease;
}

.card:hover img {
	transform: scale(1.08);
}

.card-tag {
	position: absolute;
	top: 15px;
	right: 15px;
	background: rgba(3, 7, 18, 0.8);
	border: 1px solid var(--color-gold);
	color: var(--color-gold);
	padding: 4px 10px;
	border-radius: 4px;
	font-size: 11px;
	font-weight: 600;
	text-transform: uppercase;
	letter-spacing: 1px;
}

.card-content {
	padding: 24px;
	flex-grow: 1;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
}

.room-title {
	font-size: 22px;
	color: var(--text-primary);
	margin-bottom: 8px;
}

.room-desc {
	color: var(--text-secondary);
	font-size: 13.5px;
	line-height: 1.6;
	margin-bottom: 20px;
	flex-grow: 1;
}

.card-details {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 20px;
	padding-top: 15px;
	border-top: 1px solid rgba(255, 255, 255, 0.05);
}

.room-price {
	font-size: 18px;
	color: var(--color-gold);
	font-weight: 600;
}

.room-price span {
	font-size: 12px;
	color: var(--text-secondary);
	font-weight: 400;
}

.room-status-badge {
	font-size: 11px;
	text-transform: uppercase;
	letter-spacing: 0.5px;
	font-weight: 600;
	padding: 4px 8px;
	border-radius: 4px;
}

.status-available {
	background: rgba(16, 185, 129, 0.15);
	color: #10b981;
	border: 1px solid rgba(16, 185, 129, 0.3);
}

.status-booked {
	background: rgba(239, 68, 68, 0.15);
	color: #ef4444;
	border: 1px solid rgba(239, 68, 68, 0.3);
}

.status-maintenance {
	background: rgba(245, 158, 11, 0.15);
	color: #f59e0b;
	border: 1px solid rgba(245, 158, 11, 0.3);
}

/* Premium Forms */
form.luxury-form {
	display: flex;
	flex-direction: column;
	gap: 20px;
	max-width: 500px;
	margin: 0 auto;
}

.form-group {
	display: flex;
	flex-direction: column;
	gap: 8px;
}

.form-group label {
	font-size: 13px;
	font-weight: 500;
	color: var(--color-gold);
	text-transform: uppercase;
	letter-spacing: 1px;
}

.luxury-input, select.luxury-input, textarea.luxury-input {
	padding: 14px 16px;
	background: rgba(3, 7, 18, 0.5);
	border: 1px solid var(--border-color);
	border-radius: 6px;
	color: white;
	font-size: 14px;
	transition: all 0.3s;
	outline: none;
	width: 100%;
}

.luxury-input:focus, select.luxury-input:focus, textarea.luxury-input:focus {
	border-color: var(--color-gold);
	box-shadow: 0 0 10px rgba(212, 175, 55, 0.2);
	background: rgba(3, 7, 18, 0.8);
}

/* Alert styling */
.alert {
	padding: 16px;
	background: rgba(239, 68, 68, 0.15);
	border: 1px solid #ef4444;
	color: #fca5a5;
	border-radius: 6px;
	margin-bottom: 25px;
	text-align: center;
	font-size: 14px;
}

.alert-success {
	background: rgba(16, 185, 129, 0.15);
	border: 1px solid #10b981;
	color: #a7f3d0;
}

/* Footer layout spacer */
.footer-spacer {
	margin-top: auto;
}
</style>
</head>
<body>
	<nav>
		<a href="index.jsp" class="logo">
			<i class="fa-solid fa-hotel logo-icon"></i>
			<div class="brand-name">The <span>Aurelia</span></div>
		</a>
		<div class="nav-links">
			<c:choose>
				<c:when test="${not empty sessionScope.admin}">
					<a href="admin"><i class="fa-solid fa-gauge" style="margin-right: 5px;"></i>Dashboard</a>
					<a href="logout"><i class="fa-solid fa-right-from-bracket" style="margin-right: 5px;"></i>Logout</a>
				</c:when>
				<c:otherwise>
					<a href="home"><i class="fa-solid fa-bed" style="margin-right: 5px;"></i>Rooms</a>
					<a href="login.jsp"><i class="fa-solid fa-user-tie" style="margin-right: 5px;"></i>Staff Portal</a>
				</c:otherwise>
			</c:choose>
		</div>
	</nav>