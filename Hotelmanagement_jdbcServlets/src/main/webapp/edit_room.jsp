<%@ include file="header.jsp"%>

<div class="container" style="max-width: 600px; margin-top: 50px;">
	<h2 class="section-title" style="margin-bottom: 25px;">${empty param.id ? 'Add New Room' : 'Edit Room Settings'}</h2>
	
	<form action="manageRoom" method="post" class="luxury-form">
		<input type="hidden" name="action" value="${empty param.id ? 'save' : 'update'}"> 
		<input type="hidden" name="id" value="${param.id}"> 

		<div class="form-group">
			<label for="roomNumber">Room Number</label> 
			<input type="text" id="roomNumber" name="roomNumber" value="${param.roomNumber}" class="luxury-input" placeholder="e.g. 101" required>
		</div>

		<div class="form-group">
			<label for="type">Room Category</label> 
			<select id="type" name="type" class="luxury-input" required>
				<option value="Standard" ${param.type == 'Standard' ? 'selected' : ''}>Standard Room</option>
				<option value="Deluxe" ${param.type == 'Deluxe' ? 'selected' : ''}>Deluxe Room</option>
				<option value="Suite" ${param.type == 'Suite' ? 'selected' : ''}>Executive Suite</option>
			</select>
		</div>

		<div class="form-group">
			<label for="price">Price per Night (&#8377;)</label>
			<input type="number" id="price" step="0.01" name="price" value="${param.price}" min="0" class="luxury-input" placeholder="e.g. 2500.00" required>
		</div>

		<div class="form-group">
			<label for="status">Room Status</label> 
			<select id="status" name="status" class="luxury-input" required>
				<option value="Available" ${param.status == 'Available' ? 'selected' : ''}>Available</option>
				<option value="Booked" ${param.status == 'Booked' ? 'selected' : ''}>Booked</option>
				<option value="Maintenance" ${param.status == 'Maintenance' ? 'selected' : ''}>Under Maintenance</option>
			</select>
		</div>

		<div class="form-group">
			<label for="imageUrl">Room Image URL</label> 
			<input type="text" id="imageUrl" name="imageUrl" value="${param.imageUrl}" class="luxury-input" placeholder="https://images.unsplash.com/...">
		</div>

		<div class="form-group">
			<label for="description">Room Description</label>
			<textarea id="description" name="description" rows="4" class="luxury-input" placeholder="Enter amenities and key description details..." required>${param.description}</textarea>
		</div>

		<div style="display: flex; gap: 15px; margin-top: 15px; justify-content: flex-end;">
			<a href="admin" class="btn" style="border-color: rgba(255,255,255,0.2); color: var(--text-secondary);">Cancel</a>
			<button type="submit" class="btn btn-primary"><i class="fa-solid fa-floppy-disk" style="margin-right: 5px;"></i>Save Room</button>
		</div>
	</form>
</div>

<div class="footer-spacer"></div>
</body>
</html>
