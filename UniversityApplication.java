package edu.suffolk.university;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
// Main application class that starts the entire Spring Boot project.
public class UniversityApplication {
// The main method launches the embedded server and runs the API.

	public static void main(String[] args) {
		SpringApplication.run(UniversityApplication.class, args);
	}

}
