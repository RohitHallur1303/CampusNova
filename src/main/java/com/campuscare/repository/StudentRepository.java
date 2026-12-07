package com.campuscare.repository;

import com.campuscare.model.Student;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
@Transactional
public class StudentRepository {
    @PersistenceContext
    private EntityManager entityManager;

    public void save(Student student) {
        entityManager.persist(student);
    }
    public Student findByEmail(String email) {
        try {
            return entityManager.createQuery(
                            "SELECT s FROM Student s WHERE s.email = :email",
                            Student.class
                    ).setParameter("email", email)
                    .getSingleResult();

        } catch (Exception e) {
            return null;
        }
    }
}
