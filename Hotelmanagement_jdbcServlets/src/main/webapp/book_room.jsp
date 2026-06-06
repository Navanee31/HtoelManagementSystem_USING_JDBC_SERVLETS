<%@ include file="header.jsp"%>

<div class="container" style="max-width: 700px; margin-top: 50px;">
	<h2 class="section-title" style="margin-bottom: 25px;">Reserve Your Stay</h2>

	<c:if test="${not empty error}">
		<div class="alert">${error}</div>
	</c:if>

	<!-- Room Preview Summary -->
	<div style="background: rgba(212, 175, 55, 0.05); border: 1px solid var(--border-color); border-radius: 8px; padding: 20px; margin-bottom: 30px; display: flex; gap: 20px; align-items: center;">
		<img src="${not empty room.imageUrl ? room.imageUrl : 'https://images.unsplash.com/photo-1611891487122-2075b96244e1?q=80&w=600&auto=format&fit=crop'}" alt="Room ${room.roomNumber}" style="width: 120px; height: 80px; object-fit: cover; border-radius: 6px; border: 1px solid var(--border-color);">
		<div>
			<h3 style="color: var(--color-gold); font-size: 20px; margin-bottom: 5px;">Room ${room.roomNumber}</h3>
			<p style="color: var(--text-secondary); font-size: 13px; margin-bottom: 8px;">Category: <strong>${room.type}</strong></p>
			<p style="font-size: 15px; color: var(--text-primary); font-weight: 600;">&#8377; ${room.price} <span style="font-size: 12px; font-weight: 400; color: var(--text-secondary);">/ Night</span></p>
		</div>
	</div>

	<!-- Booking Form -->
	<form action="book" method="post" class="luxury-form">
		<input type="hidden" name="roomId" value="${room.id}">

		<div class="form-group">
			<label for="customerName"><i class="fa-solid fa-user" style="margin-right: 5px;"></i>Full Name</label>
			<input type="text" id="customerName" name="customerName" class="luxury-input" placeholder="e.g. John Doe" required>
		</div>

		<div class="form-group">
			<label for="customerEmail"><i class="fa-solid fa-envelope" style="margin-right: 5px;"></i>Email Address</label>
			<input type="email" id="customerEmail" name="customerEmail" class="luxury-input" placeholder="e.g. john@example.com" required>
		</div>

		<div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
			<div class="form-group">
				<label for="checkIn"><i class="fa-solid fa-calendar-plus" style="margin-right: 5px;"></i>Check-In Date</label>
				<input type="date" id="checkIn" name="checkIn" class="luxury-input" onchange="calculatePrice()" required>
			</div>

			<div class="form-group">
				<label for="checkOut"><i class="fa-solid fa-calendar-minus" style="margin-right: 5px;"></i>Check-Out Date</label>
				<input type="date" id="checkOut" name="checkOut" class="luxury-input" onchange="calculatePrice()" required>
			</div>
		</div>

		<!-- Dynamic Price Calculation Panel -->
		<div id="priceBreakdown" style="display: none; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.05); border-radius: 8px; padding: 20px; margin-top: 10px;">
			<h4 style="color: var(--color-gold); font-size: 15px; margin-bottom: 12px; border-bottom: 1px solid rgba(255,255,255,0.05); padding-bottom: 6px;">Pricing Summary</h4>
			<div style="display: flex; justify-content: space-between; font-size: 13.5px; color: var(--text-secondary); margin-bottom: 8px;">
				<span>Rate per Night:</span>
				<span>&#8377; ${room.price}</span>
			</div>
			<div style="display: flex; justify-content: space-between; font-size: 13.5px; color: var(--text-secondary); margin-bottom: 12px;">
				<span>Duration:</span>
				<span id="calcNights">0 Night(s)</span>
			</div>
			<div style="display: flex; justify-content: space-between; font-size: 16px; color: var(--text-primary); font-weight: 600; border-top: 1px dashed rgba(255,255,255,0.1); padding-top: 10px;">
				<span>Total Price:</span>
				<span id="calcTotal" style="color: var(--color-gold);">&#8377; 0.00</span>
			</div>
		</div>

		<div style="display: flex; gap: 15px; margin-top: 15px; justify-content: flex-end;">
			<a href="home" class="btn" style="border-color: rgba(255,255,255,0.2); color: var(--text-secondary);">Cancel</a>
			<button type="submit" class="btn btn-primary"><i class="fa-solid fa-square-check" style="margin-right: 5px;"></i>Confirm Reservation</button>
		</div>
	</form>
</div>

<script>
window.onload = function() {
    var today = new Date().toISOString().split('T')[0];
    document.getElementById("checkIn").setAttribute('min', today);
    document.getElementById("checkOut").setAttribute('min', today);
};

function calculatePrice() {
    var checkInVal = document.getElementById("checkIn").value;
    var checkOutVal = document.getElementById("checkOut").value;
    var pricePerNight = ${room.price};
    
    // Auto-update check-out minimum boundary based on check-in selection
    if (checkInVal) {
        document.getElementById("checkOut").setAttribute('min', checkInVal);
    }
    
    if (checkInVal && checkOutVal) {
        var d1 = new Date(checkInVal);
        var d2 = new Date(checkOutVal);
        var timeDiff = d2.getTime() - d1.getTime();
        var daysDiff = Math.ceil(timeDiff / (1000 * 3600 * 24));
        
        if (daysDiff > 0) {
            document.getElementById("calcNights").innerText = daysDiff + " Night(s)";
            document.getElementById("calcTotal").innerText = "\u20B9 " + (daysDiff * pricePerNight).toFixed(2);
            document.getElementById("priceBreakdown").style.display = "block";
        } else {
            document.getElementById("priceBreakdown").style.display = "none";
        }
    } else {
        document.getElementById("priceBreakdown").style.display = "none";
    }
}
</script>

<div class="footer-spacer"></div>
</body>
</html>
