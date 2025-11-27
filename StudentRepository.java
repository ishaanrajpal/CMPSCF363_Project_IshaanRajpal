package edu.suffolk.university.repository;

import edu.suffolk.university.model.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

// Repository that handles all database operations for Student entities.
@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {
}
