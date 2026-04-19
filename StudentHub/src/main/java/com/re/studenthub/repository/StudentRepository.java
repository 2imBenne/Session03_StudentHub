package com.re.studenthub.repository;

import com.re.studenthub.model.Student;
import com.re.studenthub.model.StudentStatus;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Optional;

@Repository
public class StudentRepository {
    private final List<Student> students = new ArrayList<>();

    public StudentRepository() {
        students.add(new Student(1L, "Nguyễn Gia Huy", "SV2021001", "CNTT", 2021, 3.82, StudentStatus.DANG_HOC));
        students.add(new Student(2L, "Trần Minh Khang", "SV2021002", "CNTT", 2021, 3.45, StudentStatus.DANG_HOC));
        students.add(new Student(3L, "Lê Thảo Nguyên", "SV2020003", "KTPM", 2020, 3.91, StudentStatus.TOT_NGHIEP));
        students.add(new Student(4L, "Phạm Quốc Bảo", "SV2019004", "HTTT", 2019, 3.12, StudentStatus.BAO_LUU));
        students.add(new Student(5L, "Võ Khánh Linh", "SV2022005", "CNTT", 2022, 3.68, StudentStatus.DANG_HOC));
        students.add(new Student(6L, "Đặng Hoàng Anh", "SV2020006", "KHMT", 2020, 3.56, StudentStatus.TOT_NGHIEP));
    }

    public List<Student> findAll() {
        return Collections.unmodifiableList(students);
    }

    public Optional<Student> findById(Long id) {
        return students.stream()
                .filter(student -> student.getId().equals(id))
                .findFirst();
    }
}
