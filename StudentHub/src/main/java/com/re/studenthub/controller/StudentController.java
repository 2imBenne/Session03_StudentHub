package com.re.studenthub.controller;
import com.re.studenthub.model.Student;
import com.re.studenthub.service.StudentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/students")
public class StudentController {
    private final StudentService studentService;

    public StudentController(StudentService studentService) {
        this.studentService = studentService;
    }

    @GetMapping
    public String listStudents(@RequestParam(value = "search", required = false) String search,
                               @RequestParam(value = "faculty", required = false) String faculty,
                               @RequestParam(value = "sortBy", required = false) String sortBy,
                               Model model) {
        List<Student> students = studentService.getStudents(search, faculty, sortBy);

        model.addAttribute("students", students);
        model.addAttribute("resultCount", students.size());
        model.addAttribute("search", search);
        model.addAttribute("faculty", faculty);
        model.addAttribute("sortBy", sortBy);
        model.addAttribute("faculties", studentService.getFaculties());
        model.addAttribute("hasFilter", hasText(search) || hasText(faculty));
        return "student-list";
    }

    @GetMapping("/detail")
    public String studentDetail(@RequestParam("id") Long id, Model model) {
        Optional<Student> studentOptional = studentService.getStudentById(id);
        if (studentOptional.isEmpty()) {
            model.addAttribute("studentId", id);
            return "student-not-found";
        }

        model.addAttribute("student", studentOptional.get());
        return "student-detail";
    }

    private boolean hasText(String value) {
        return value != null && !value.isBlank();
    }
}
