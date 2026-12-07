package com.campuscare.service;

import com.campuscare.model.Student;
import com.campuscare.repository.StudentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class StudentService {

    @Autowired
    private StudentRepository studentRepository;

    private final BCryptPasswordEncoder passwordEncoder =
            new BCryptPasswordEncoder();

    public boolean register(Student student) {

        if (studentRepository.findByEmail(student.getEmail()) != null) {
            return false;
        }

        student.setPassword(
                passwordEncoder.encode(student.getPassword())
        );

        studentRepository.save(student);

        return true;
    }

    public Student login(String email, String password) {

        Student student = studentRepository.findByEmail(email);

        if (student != null &&
                passwordEncoder.matches(password, student.getPassword())) {
            return student;
        }

        return null;
    }
}
