package edu.suffolk.university.repository;

import edu.suffolk.university.model.Professor;
import org.springframework.data.jpa.repository.JpaRepository;

// Repository interface that provides CRUD access for Professor entities.
public interface ProfessorRepository extends JpaRepository<Professor, Long> {
}
