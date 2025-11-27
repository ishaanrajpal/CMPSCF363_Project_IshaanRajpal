package edu.suffolk.university.repository;

import edu.suffolk.university.model.Enrollment;
import org.springframework.data.jpa.repository.JpaRepository;

// Repository used to manage Enrollment records and connect students to courses.
public interface EnrollmentRepository extends JpaRepository<Enrollment, Long> {
}
