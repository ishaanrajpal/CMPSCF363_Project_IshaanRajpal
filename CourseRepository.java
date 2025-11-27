package edu.suffolk.university.repository;

import edu.suffolk.university.model.Course;
import org.springframework.data.jpa.repository.JpaRepository;

// Repository interface for handling database operations for Course entities.
public interface CourseRepository extends JpaRepository<Course, Long> {
}
