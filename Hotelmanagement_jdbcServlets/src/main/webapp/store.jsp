<%@ include file="header.jsp"%>

<div class="container">
	<h2>Available Games</h2>
	<div class="grid-container">
		<c:forEach items="${games}" var="item">
			<div class="card">
				<img
					src="${not empty item.imageUrl ? item.imageUrl : 'https://images.unsplash.com/photo-1550745165-9bc0b252726f?q=80&w=600&auto=format&fit=crop'}"
					alt="${item.name}">
				<div class="card-content">
					<h3 style="color: #b300ff; margin-bottom: 5px;">${item.name}</h3>
					<div class="card-details">
						<span><strong>&#8377; ${item.price}</strong></span> <span>Stock:
							${item.stock}</span>
					</div>
					<c:choose>
						<c:when test="${item.stock > 0}">
							<form action="cart" method="post" style="width: 100%;">
								<input type="hidden" name="action" value="add"> <input
									type="hidden" name="itemId" value="${item.id}">
								<button type="submit" class="btn" style="width: 100%;">Add
									to Cart</button>
							</form>
						</c:when>
						<c:otherwise>
							<span
								style="color: #ff0055; font-weight: bold; display: block; padding: 8px;">Out
								of Stock</span>
						</c:otherwise>
					</c:choose>
				</div>
			</div>
		</c:forEach>
	</div>

	<br>
	<br>
	<h2>Gaming Accessories</h2>
	<div class="grid-container">
		<c:forEach items="${accessories}" var="item">
			<div class="card">
				<img
					src="${not empty item.imageUrl ? item.imageUrl : 'https://images.unsplash.com/photo-1612287230202-1ff1d85d1bdf?q=80&w=600&auto=format&fit=crop'}"
					alt="${item.name}">
				<div class="card-content">
					<h3 style="color: #00e5ff; margin-bottom: 5px;">${item.name}</h3>
					<div class="card-details">
						<span><strong>&#8377; ${item.price}</strong></span> <span>Stock:
							${item.stock}</span>
					</div>
					<c:choose>
						<c:when test="${item.stock > 0}">
							<form action="cart" method="post" style="width: 100%;">
								<input type="hidden" name="action" value="add"> <input
									type="hidden" name="itemId" value="${item.id}">
								<button type="submit" class="btn"
									style="width: 100%; color: #00e5ff; border-color: #00e5ff;">Add
									to Cart</button>
							</form>
						</c:when>
						<c:otherwise>
							<span
								style="color: #ff0055; font-weight: bold; display: block; padding: 8px;">Out
								of Stock</span>
						</c:otherwise>
					</c:choose>
				</div>
			</div>
		</c:forEach>
	</div>
</div>
</body>
</html>
