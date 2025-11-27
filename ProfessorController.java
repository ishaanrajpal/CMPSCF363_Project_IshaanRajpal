package edu.suffolk.university.controller;

import edu.suffolk.university.model.Professor;
import edu.suffolk.university.repository.ProfessorRepository;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/professors")
@CrossOrigin(origins = "*")
// Controller that exposes API endpoints for creating and retrieving professors.
public class ProfessorController {

    private final ProfessorRepository professorRepository;

    public ProfessorController(ProfessorRepository professorRepository) {
        this.professorRepository = professorRepository;
    }

    @GetMapping
    public List<Professor> getAll() {
        return professorRepository.findAll();
    }

    @PostMapping
    public Professor create(@RequestBody Professor professor) {
        return professorRepository.save(professor);
    }
}
