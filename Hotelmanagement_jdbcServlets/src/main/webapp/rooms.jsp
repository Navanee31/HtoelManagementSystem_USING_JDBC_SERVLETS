<%@ include file="header.jsp"%>

<div class="container">
	<h2 class="section-title">Rooms & Suites</h2>
	
	<c:if test="${not empty param.error}">
		<div class="alert">${param.error}</div>
	</c:if>

	<!-- Standard Rooms Section -->
	<div style="margin-bottom: 50px;">
		<h3 style="color: var(--color-gold); font-size: 24px; margin-bottom: 20px; border-left: 3px solid var(--color-gold); padding-left: 12px;">Standard Rooms</h3>
		<c:choose>
			<c:when test="${empty standardRooms}">
				<p style="color: var(--text-secondary); font-style: italic;">No standard rooms available currently.</p>
			</c:when>
			<c:otherwise>
				<div class="grid-container">
					<c:forEach items="${standardRooms}" var="room">
						<div class="card">
							<div class="card-img-container">
								<img src="${not empty room.imageUrl ? room.imageUrl : 'https://images.unsplash.com/photo-1611891487122-2075b96244e1?q=80&w=600&auto=format&fit=crop'}" alt="Room ${room.roomNumber}">
								<span class="card-tag">Room ${room.roomNumber}</span>
							</div>
							<div class="card-content">
								<div>
									<h4 class="room-title">Standard Oasis</h4>
									<p class="room-desc">${room.description}</p>
								</div>
								<div>
									<div class="card-details">
										<span class="room-price">&#8377; ${room.price} <span>/ Night</span></span>
										<c:choose>
											<c:when test="${room.status == 'Available'}">
												<span class="room-status-badge status-available">Available</span>
											</c:when>
											<c:when test="${room.status == 'Booked'}">
												<span class="room-status-badge status-booked">Booked</span>
											</c:when>
											<c:otherwise>
												<span class="room-status-badge status-maintenance">Maintenance</span>
											</c:otherwise>
										</c:choose>
									</div>
									<c:choose>
										<c:when test="${room.status == 'Available'}">
											<a href="book?roomId=${room.id}" class="btn btn-primary" style="width: 100%;">
												<i class="fa-solid fa-bell" style="margin-right: 5px;"></i>Book Now
											</a>
										</c:when>
										<c:otherwise>
											<button class="btn" style="width: 100%; border-color: rgba(255,255,255,0.1); color: var(--text-secondary); cursor: not-allowed;" disabled>
												Unavailable
											</button>
										</c:otherwise>
									</c:choose>
								</div>
							</div>
						</div>
					</c:forEach>
				</div>
			</c:otherwise>
		</c:choose>
	</div>

	<!-- Deluxe Rooms Section -->
	<div style="margin-bottom: 50px;">
		<h3 style="color: var(--color-gold); font-size: 24px; margin-bottom: 20px; border-left: 3px solid var(--color-gold); padding-left: 12px;">Deluxe Rooms</h3>
		<c:choose>
			<c:when test="${empty deluxeRooms}">
				<p style="color: var(--text-secondary); font-style: italic;">No deluxe rooms available currently.</p>
			</c:when>
			<c:otherwise>
				<div class="grid-container">
					<c:forEach items="${deluxeRooms}" var="room">
						<div class="card">
							<div class="card-img-container">
								<img src="${not empty room.imageUrl ? room.imageUrl : 'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?q=80&w=600&auto=format&fit=crop'}" alt="Room ${room.roomNumber}">
								<span class="card-tag">Room ${room.roomNumber}</span>
							</div>
							<div class="card-content">
								<div>
									<h4 class="room-title">Deluxe Sanctuary</h4>
									<p class="room-desc">${room.description}</p>
								</div>
								<div>
									<div class="card-details">
										<span class="room-price">&#8377; ${room.price} <span>/ Night</span></span>
										<c:choose>
											<c:when test="${room.status == 'Available'}">
												<span class="room-status-badge status-available">Available</span>
											</c:when>
											<c:when test="${room.status == 'Booked'}">
												<span class="room-status-badge status-booked">Booked</span>
											</c:when>
											<c:otherwise>
												<span class="room-status-badge status-maintenance">Maintenance</span>
											</c:otherwise>
										</c:choose>
									</div>
									<c:choose>
										<c:when test="${room.status == 'Available'}">
											<a href="book?roomId=${room.id}" class="btn btn-primary" style="width: 100%;">
												<i class="fa-solid fa-bell" style="margin-right: 5px;"></i>Book Now
											</a>
										</c:when>
										<c:otherwise>
											<button class="btn" style="width: 100%; border-color: rgba(255,255,255,0.1); color: var(--text-secondary); cursor: not-allowed;" disabled>
												Unavailable
											</button>
										</c:otherwise>
									</c:choose>
								</div>
							</div>
						</div>
					</c:forEach>
				</div>
			</c:otherwise>
		</c:choose>
	</div>

	<!-- Suites Section -->
	<div style="margin-bottom: 20px;">
		<h3 style="color: var(--color-gold); font-size: 24px; margin-bottom: 20px; border-left: 3px solid var(--color-gold); padding-left: 12px;">Executive Suites</h3>
		<c:choose>
			<c:when test="${empty suites}">
				<p style="color: var(--text-secondary); font-style: italic;">No suites available currently.</p>
			</c:when>
			<c:otherwise>
				<div class="grid-container">
					<c:forEach items="${suites}" var="room">
						<div class="card">
							<div class="card-img-container">
								<img src="${not empty room.imageUrl ? room.imageUrl : 'https://images.unsplash.com/photo-1582719508461-905c673771fd?q=80&w=600&auto=format&fit=crop'}" alt="Room ${room.roomNumber}">
								<span class="card-tag">Room ${room.roomNumber}</span>
							</div>
							<div class="card-content">
								<div>
									<h4 class="room-title">Royal Aurelia Suite</h4>
									<p class="room-desc">${room.description}</p>
								</div>
								<div>
									<div class="card-details">
										<span class="room-price">&#8377; ${room.price} <span>/ Night</span></span>
										<c:choose>
											<c:when test="${room.status == 'Available'}">
												<span class="room-status-badge status-available">Available</span>
											</c:when>
											<c:when test="${room.status == 'Booked'}">
												<span class="room-status-badge status-booked">Booked</span>
											</c:when>
											<c:otherwise>
												<span class="room-status-badge status-maintenance">Maintenance</span>
											</c:otherwise>
										</c:choose>
									</div>
									<c:choose>
										<c:when test="${room.status == 'Available'}">
											<a href="book?roomId=${room.id}" class="btn btn-primary" style="width: 100%;">
												<i class="fa-solid fa-bell" style="margin-right: 5px;"></i>Book Now
											</a>
										</c:when>
										<c:otherwise>
											<button class="btn" style="width: 100%; border-color: rgba(255,255,255,0.1); color: var(--text-secondary); cursor: not-allowed;" disabled>
												Unavailable
											</button>
										</c:otherwise>
									</c:choose>
								</div>
							</div>
						</div>
					</c:forEach>
				</div>
			</c:otherwise>
		</c:choose>
	</div>
</div>

<div class="footer-spacer"></div>
</body>
</html>
