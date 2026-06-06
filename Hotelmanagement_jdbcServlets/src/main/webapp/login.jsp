<%@ include file="header.jsp"%>

<div class="container" style="max-width: 450px; margin-top: 80px;">
	<div style="text-align: center; margin-bottom: 30px;">
		<i class="fa-solid fa-user-lock" style="font-size: 40px; color: var(--color-gold); margin-bottom: 15px; text-shadow: 0 0 10px rgba(212, 175, 55, 0.2);"></i>
		<h2 style="font-weight: 400; font-size: 26px; color: var(--text-primary);">Staff Portal Login</h2>
		<p style="font-size: 13px; color: var(--text-secondary); margin-top: 5px;">Authorization required to access console.</p>
	</div>

	<c:if test="${not empty error}">
		<div class="alert">${error}</div>
	</c:if>

	<form action="login" method="post" class="luxury-form">
		<div class="form-group">
			<label for="username">Username</label> 
			<input type="text" id="username" name="username" class="luxury-input" placeholder="Enter username" required>
		</div>

		<div class="form-group">
			<label for="password">Password</label> 
			<input type="password" id="password" name="password" class="luxury-input" placeholder="Enter password" required>
		</div>

		<button type="submit" class="btn btn-primary" style="margin-top: 15px; width: 100%; font-size: 14px; padding: 14px;">
			<i class="fa-solid fa-right-to-bracket" style="margin-right: 8px;"></i>Sign In
		</button>
	</form>
</div>

<div class="footer-spacer"></div>
</body>
</html>
