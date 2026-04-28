<?php
	require_once 'connect.php'; // Include the connection file

	// Get the room_id from the URL (e.g., delete_room.php?room_id=1)
	if (isset($_REQUEST['room_id'])) {
		$room_id = $_REQUEST['room_id'];

		// Prepare the DELETE query using prepared statements
		$query = $conn->prepare("DELETE FROM `room` WHERE `room_id` = ?");
		$query->bind_param("i", $room_id); // "i" stands for integer, room_id is an integer
		$query->execute();

		// Check if the row was successfully deleted
		if ($query->affected_rows > 0) {
			// Redirect to room.php after successful deletion
			header("Location: room.php");
			exit(); // Ensure the script stops executing
		} else {
			// If no rows were deleted, show an error message
			echo "Error: Could not delete the room.";
		}

		$query->close(); // Close the prepared statement
	} else {
		// If no room_id is provided in the URL
		echo "Room ID is missing.";
	}

	$conn->close(); // Close the database connection
?>
