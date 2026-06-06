<%@ include file="header.jsp"%>

<style>
@media print {
	nav, .btn, .footer-spacer {
		display: none !important;
	}
	.container {
		border: none !important;
		box-shadow: none !important;
		background: transparent !important;
		color: black !important;
		width: 100% !important;
		margin: 0 !important;
		padding: 0 !important;
	}
	h2, h3, h4, span, td, th, p {
		color: black !important;
	}
}

.success-badge {
	width: 80px;
	height: 80px;
	background: rgba(16, 185, 129, 0.1);
	border: 2px solid #10b981;
	color: #10b981;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 36px;
	margin: 0 auto 20px auto;
	box-shadow: 0 0 20px rgba(16, 185, 129, 0.2);
}

.info-table {
	margin-top: 30px;
	border: 1px solid var(--border-color);
	border-radius: 8px;
	overflow: hidden;
}

.info-table tr td {
	background: transparent;
	padding: 15px 25px;
	border: none;
	border-bottom: 1px solid rgba(255, 255, 255, 0.03);
}

.info-table tr:last-child td {
	border-bottom: none;
}

.info-table tr td:first-child {
	color: var(--color-gold);
	font-weight: 500;
	text-transform: uppercase;
	font-size: 12px;
	letter-spacing: 1.5px;
	width: 40%;
}

.info-table tr td:last-child {
	color: var(--text-primary);
	font-size: 15px;
	text-align: right;
}
</style>

<div class="container" style="max-width: 650px; text-align: center; margin-top: 40px;">
	<div class="success-badge">
		<i class="fa-solid fa-circle-check"></i>
	</div>
	
	<h2 style="color: var(--text-primary); font-size: 28px; margin-bottom: 10px; font-weight: 400;">Booking Confirmed!</h2>
	<p style="color: var(--text-secondary); font-size: 14.5px; margin-bottom: 30px;">Thank you for choosing The Aurelia. Your reservation details are listed below.</p>
	
	<table class="info-table">
		<tr>
			<td>Reservation ID</td>
			<td>#AUR-2026-${booking.bookingId}</td>
		</tr>
		<tr>
			<td>Guest Name</td>
			<td>${booking.customerName}</td>
		</tr>
		<tr>
			<td>Email Address</td>
			<td>${booking.customerEmail}</td>
		</tr>
		<tr>
			<td>Room Assigned</td>
			<td>Room ${booking.roomNumber} (${booking.roomType})</td>
		</tr>
		<tr>
			<td>Check-In Date</td>
			<td>${booking.checkIn}</td>
		</tr>
		<tr>
			<td>Check-Out Date</td>
			<td>${booking.checkOut}</td>
		</tr>
		<tr>
			<td>Total Duration</td>
			<td>${nights} Night(s)</td>
		</tr>
		<tr style="background: rgba(212, 175, 55, 0.05); font-weight: bold; border-top: 1px solid var(--border-color);">
			<td style="color: var(--color-gold); font-size: 14px;">Total Price Paid</td>
			<td style="color: var(--color-gold); font-size: 18px;">&#8377; ${booking.totalPrice}</td>
		</tr>
	</table>
	
	<div style="margin-top: 40px; display: flex; gap: 15px; justify-content: center;">
		<a href="home" class="btn"><i class="fa-solid fa-hotel" style="margin-right: 5px;"></i>Back to Rooms</a>
		<button onclick="window.print()" class="btn btn-primary"><i class="fa-solid fa-print" style="margin-right: 5px;"></i>Print Receipt</button>
	</div>
</div>

<div class="footer-spacer"></div>
</body>
</html>
