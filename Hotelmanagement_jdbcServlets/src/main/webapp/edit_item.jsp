<%@ include file="header.jsp"%>

<div class="container" style="max-width: 600px;">
	<h2>${empty param.id ? 'Add New Item' : 'Edit Item'}</h2>
	<br>
	<form action="manageItem" method="post">
		<input type="hidden" name="action"
			value="${empty param.id ? 'save' : 'update'}"> <input
			type="hidden" name="id" value="${param.id}"> <label>Item
			Name:</label> <input type="text" name="name" value="${param.name}" required>

		<label>Type:</label> <select name="type" required>
			<option value="Game" ${param.type == 'Game' ? 'selected' : ''}>Game</option>
			<option value="Accessory"
				${param.type == 'Accessory' ? 'selected' : ''}>Accessory</option>
		</select> <label>Image URL (Optional):</label> <input type="text"
			name="imageUrl" value="${param.imageUrl}" placeholder="https://...">

		<label>Stock:</label> <input type="number" name="stock"
			value="${param.stock}" min="0" required> <label>Price:</label>
		<input type="number" step="0.01" name="price" value="${param.price}"
			min="0" required>

		<button type="submit" class="btn btn-checkout"
			style="margin-top: 20px;">Save Item</button>
		<a href="admin" class="btn"
			style="text-align: center; border: none; color: #aaa;">Cancel</a>
	</form>
</div>
</body>
</html>
