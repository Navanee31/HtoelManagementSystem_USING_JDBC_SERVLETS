<%@ include file="header.jsp"%>

<style>
.tabs-header {
	display: flex;
	gap: 20px;
	border-bottom: 1px solid var(--border-color);
	margin-bottom: 30px;
}

.tab-btn {
	background: transparent;
	border: none;
	color: var(--text-secondary);
	font-size: 16px;
	font-weight: 600;
	padding: 12px 20px;
	cursor: pointer;
	border-bottom: 2px solid transparent;
	transition: all 0.3s;
	text-transform: uppercase;
	letter-spacing: 1.5px;
}

.tab-btn:hover {
	color: var(--color-gold);
}

.tab-btn.active {
	color: var(--color-gold);
	border-bottom-color: var(--color-gold);
}

.tab-content {
	display: none;
	animation: fadeIn 0.4s ease;
}

.tab-content.active {
	display: block;
}

@keyframes fadeIn {
	from { opacity: 0; transform: translateY(10px); }
	to { opacity: 1; transform: translateY(0); }
}

.dashboard-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 20px;
}

.status-indicator {
	font-size: 11px;
	font-weight: 600;
	text-transform: uppercase;
	padding: 4px 8px;
	border-radius: 4px;
	display: inline-block;
}

.status-confirmed {
	background: rgba(59, 130, 246, 0.15);
	color: #3b82f6;
	border: 1px solid rgba(59, 130, 246, 0.3);
}

.status-checked-in {
	background: rgba(16, 185, 129, 0.15);
	color: #10b981;
	border: 1px solid rgba(16, 185, 129, 0.3);
}

.status-checked-out {
	background: rgba(107, 114, 128, 0.15);
	color: #9ca3af;
	border: 1px solid rgba(107, 114, 128, 0.3);
}

.status-cancelled {
	background: rgba(239, 68, 68, 0.15);
	color: #ef4444;
	border: 1px solid rgba(239, 68, 68, 0.3);
}
</style>

<div class="container" style="max-width: 1250px;">
	<h2 class="section-title" style="text-align: left; margin-bottom: 25px;">Management Console</h2>

	<div class="tabs-header">
		<button class="tab-btn active" onclick="switchTab(event, 'rooms')">
			<i class="fa-solid fa-bed" style="margin-right: 8px;"></i>Rooms Directory
		</button>
		<button class="tab-btn" onclick="switchTab(event, 'bookings')">
			<i class="fa-solid fa-calendar-check" style="margin-right: 8px;"></i>Reservations Log
		</button>
	</div>

	<!-- TAB 1: Rooms Directory -->
	<div id="rooms" class="tab-content active">
		<div class="dashboard-header">
			<h3 style="color: var(--text-primary); font-weight: 400; font-size: 22px;">Rooms Directory</h3>
			<a href="edit_room.jsp" class="btn btn-primary btn-sm">
				<i class="fa-solid fa-circle-plus"></i> Add New Room
			</a>
		</div>

		<c:choose>
			<c:when test="${empty rooms}">
				<p style="color: var(--text-secondary); font-style: italic; text-align: center; padding: 40px 0;">No rooms registered in the system database.</p>
			</c:when>
			<c:otherwise>
				<table>
					<thead>
						<tr>
							<th>Room #</th>
							<th>Type</th>
							<th>Price / Night</th>
							<th>Status</th>
							<th>Description</th>
							<th style="text-align: right;">Actions</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach items="${rooms}" var="room">
							<tr>
								<td style="font-weight: 600; color: var(--color-gold);">Room ${room.roomNumber}</td>
								<td>${room.type}</td>
								<td>&#8377; ${room.price}</td>
								<td>
									<c:choose>
										<c:when test="${room.status == 'Available'}">
											<span class="status-indicator status-checked-in">Available</span>
										</c:when>
										<c:when test="${room.status == 'Booked'}">
											<span class="status-indicator status-confirmed">Booked</span>
										</c:when>
										<c:otherwise>
											<span class="status-indicator status-cancelled">Maintenance</span>
										</c:otherwise>
									</c:choose>
								</td>
								<td style="max-width: 300px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; color: var(--text-secondary);">${room.description}</td>
								<td style="text-align: right;">
									<div style="display: inline-flex; gap: 8px;">
										<a href="edit_room.jsp?id=${room.id}&roomNumber=${room.roomNumber}&type=${room.type}&price=${room.price}&status=${room.status}&imageUrl=${room.imageUrl}&description=${room.description}" class="btn btn-sm">
											<i class="fa-solid fa-pen-to-square"></i> Edit
										</a>
										<a href="manageRoom?action=delete&id=${room.id}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete Room ${room.roomNumber}?');">
											<i class="fa-solid fa-trash-can"></i> Delete
										</a>
									</div>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</c:otherwise>
		</c:choose>
	</div>

	<!-- TAB 2: Bookings Directory -->
	<div id="bookings" class="tab-content">
		<div class="dashboard-header">
			<h3 style="color: var(--text-primary); font-weight: 400; font-size: 22px;">Reservations Log</h3>
		</div>

		<c:choose>
			<c:when test="${empty bookings}">
				<p style="color: var(--text-secondary); font-style: italic; text-align: center; padding: 40px 0;">No guest reservations logged in the database.</p>
			</c:when>
			<c:otherwise>
				<table>
					<thead>
						<tr>
							<th>ID</th>
							<th>Room</th>
							<th>Guest Info</th>
							<th>Dates</th>
							<th>Total Paid</th>
							<th>Status</th>
							<th style="text-align: right;">Operations</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach items="${bookings}" var="booking">
							<tr>
								<td>#AUR-${booking.bookingId}</td>
								<td>
									<div style="font-weight: 600; color: var(--color-gold);">Room ${booking.roomNumber}</div>
									<div style="font-size: 11px; color: var(--text-secondary);">${booking.roomType}</div>
								</td>
								<td>
									<div>${booking.customerName}</div>
									<div style="font-size: 12px; color: var(--text-secondary);">${booking.customerEmail}</div>
								</td>
								<td>
									<div style="font-size: 13.5px;"><i class="fa-solid fa-arrow-right-to-bracket" style="color: #10b981; font-size: 11px; margin-right: 4px;"></i>${booking.checkIn}</div>
									<div style="font-size: 13.5px;"><i class="fa-solid fa-arrow-right-from-bracket" style="color: #ef4444; font-size: 11px; margin-right: 4px;"></i>${booking.checkOut}</div>
								</td>
								<td style="font-weight: 600;">&#8377; ${booking.totalPrice}</td>
								<td>
									<c:choose>
										<c:when test="${booking.status == 'Confirmed'}">
											<span class="status-indicator status-confirmed">Confirmed</span>
										</c:when>
										<c:when test="${booking.status == 'Checked-In'}">
											<span class="status-indicator status-checked-in">Checked-In</span>
										</c:when>
										<c:when test="${booking.status == 'Checked-Out'}">
											<span class="status-indicator status-checked-out">Checked-Out</span>
										</c:when>
										<c:otherwise>
											<span class="status-indicator status-cancelled">Cancelled</span>
										</c:otherwise>
									</c:choose>
								</td>
								<td style="text-align: right;">
									<div style="display: inline-flex; gap: 8px;">
										<c:choose>
											<c:when test="${booking.status == 'Confirmed'}">
												<a href="manageBooking?action=checkin&id=${booking.bookingId}" class="btn btn-sm" style="color: #10b981; border-color: #10b981;" onclick="return confirm('Check-in Guest: ${booking.customerName}?');">
													<i class="fa-solid fa-key"></i> Check-In
												</a>
												<a href="manageBooking?action=cancel&id=${booking.bookingId}" class="btn btn-danger btn-sm" onclick="return confirm('Cancel Reservation #AUR-${booking.bookingId}?');">
													<i class="fa-solid fa-circle-xmark"></i> Cancel
												</a>
											</c:when>
											<c:when test="${booking.status == 'Checked-In'}">
												<a href="manageBooking?action=checkout&id=${booking.bookingId}" class="btn btn-sm" style="color: #f59e0b; border-color: #f59e0b;" onclick="return confirm('Check-out Guest: ${booking.customerName}?');">
													<i class="fa-solid fa-right-to-bracket"></i> Check-Out
												</a>
											</c:when>
											<c:otherwise>
												<span style="font-size: 12px; color: var(--text-secondary); padding-right: 15px;">Archived</span>
											</c:otherwise>
										</c:choose>
									</div>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</c:otherwise>
		</c:choose>
	</div>
</div>

<script>
function switchTab(evt, tabName) {
    var i, tabcontent, tablinks;
    tabcontent = document.getElementsByClassName("tab-content");
    for (i = 0; i < tabcontent.length; i++) {
        tabcontent[i].classList.remove("active");
    }
    tablinks = document.getElementsByClassName("tab-btn");
    for (i = 0; i < tablinks.length; i++) {
        tablinks[i].classList.remove("active");
    }
    document.getElementById(tabName).classList.add("active");
    evt.currentTarget.classList.add("active");
}
</script>

<div class="footer-spacer"></div>
</body>
</html>
