
package com.campuscare.service;

import com.campuscare.model.Complaint;
import com.campuscare.repository.ComplaintRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ComplaintService {

    @Autowired
    private ComplaintRepository complaintRepository;

    public void submitComplaint(Complaint complaint) {
        complaintRepository.save(complaint);
    }

    public List<Complaint> getAllComplaints() {
        return complaintRepository.findAll();
    }

    public Complaint getComplaintById(Long id) {
        return complaintRepository.findById(id);
    }

    public void updateComplaint(Complaint complaint) {
        complaintRepository.update(complaint);
    }

    // Delete complaint
    public void deleteComplaint(Long id) {
        complaintRepository.delete(id);
    }
}