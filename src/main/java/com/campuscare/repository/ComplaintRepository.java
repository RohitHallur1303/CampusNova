package com.campuscare.repository;

import com.campuscare.model.Complaint;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class ComplaintRepository {

    @PersistenceContext
    private EntityManager entityManager;

    public void save(Complaint complaint) {
        entityManager.persist(complaint);
    }

    public List<Complaint> findAll() {
        return entityManager.createQuery(
                "SELECT c FROM Complaint c ORDER BY c.id ASC",
                Complaint.class
        ).getResultList();
    }

    public Complaint findById(Long id) {
        return entityManager.find(Complaint.class, id);
    }

    public void update(Complaint complaint) {
        entityManager.merge(complaint);
    }
    // Delete complaint
    public void delete(Long id) {
        Complaint complaint = entityManager.find(Complaint.class, id);

        if (complaint != null) {
            entityManager.remove(complaint);
        }
    }
}
