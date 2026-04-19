package com.re.studenthub.service.impl;

import com.re.studenthub.model.DashboardStats;
import com.re.studenthub.model.Student;
import com.re.studenthub.model.StudentStatus;
import com.re.studenthub.repository.StudentRepository;
import com.re.studenthub.service.StudentService;
import org.springframework.stereotype.Service;

import java.text.Collator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class StudentServiceImpl implements StudentService {

    private final StudentRepository studentRepository;
    private final Collator vietnameseCollator;

    public StudentServiceImpl(StudentRepository studentRepository) {
        this.studentRepository = studentRepository;
        this.vietnameseCollator = Collator.getInstance(new Locale("vi", "VN"));
        this.vietnameseCollator.setStrength(Collator.PRIMARY);
    }

    @Override
    public List<Student> getStudents(String search, String faculty, String sortBy) {
        List<Student> result = studentRepository.findAll().stream()
                .filter(student -> matchesSearch(student, search))
                .filter(student -> matchesFaculty(student, faculty))
                .collect(Collectors.toList());

        if ("name".equalsIgnoreCase(sortBy)) {
            result.sort((s1, s2) -> vietnameseCollator.compare(s1.getFullName(), s2.getFullName()));
        } else if ("gpa".equalsIgnoreCase(sortBy)) {
            result.sort((s1, s2) -> Double.compare(s2.getGpa(), s1.getGpa()));
        }

        return result;
    }

    @Override
    public Optional<Student> getStudentById(Long id) {
        return studentRepository.findById(id);
    }

    @Override
    public List<String> getFaculties() {
        return studentRepository.findAll().stream()
                .map(Student::getFaculty)
                .distinct()
                .sorted(vietnameseCollator)
                .collect(Collectors.toList());
    }

    @Override
    public DashboardStats getDashboardStats() {
        List<Student> students = studentRepository.findAll();
        int total = students.size();

        double averageGpa = students.stream()
                .mapToDouble(Student::getGpa)
                .average()
                .orElse(0.0);

        Student topStudent = students.stream()
                .max((s1, s2) -> Double.compare(s1.getGpa(), s2.getGpa()))
                .orElse(null);

        Map<String, Double> statusPercentages = new LinkedHashMap<>();
        for (StudentStatus status : StudentStatus.values()) {
            long count = students.stream()
                    .filter(student -> student.getStatus() == status)
                    .count();
            double percentage = total == 0 ? 0.0 : (count * 100.0) / total;
            statusPercentages.put(status.getDisplayName(), percentage);
        }

        return new DashboardStats(total, averageGpa, topStudent, statusPercentages);
    }

    private boolean matchesSearch(Student student, String search) {
        if (search == null || search.isBlank()) {
            return true;
        }
        return normalize(student.getFullName()).contains(normalize(search));
    }

    private boolean matchesFaculty(Student student, String faculty) {
        if (faculty == null || faculty.isBlank()) {
            return true;
        }
        return normalize(student.getFaculty()).equals(normalize(faculty));
    }

    private String normalize(String value) {
        return value == null ? "" : value.trim().toLowerCase(Locale.ROOT);
    }
}