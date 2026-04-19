package com.re.studenthub.service;
import com.re.studenthub.model.DashboardStats;
import com.re.studenthub.model.Student;

import java.util.List;
import java.util.Optional;


public interface StudentService {
    List<Student> getStudents(String search, String faculty, String sortBy);

    Optional<Student> getStudentById(Long id);

    List<String> getFaculties();

    DashboardStats getDashboardStats();
}
