package com.campuscare.controller;

import com.campuscare.model.Complaint;
import com.campuscare.service.ComplaintService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class ComplaintController {

    @Autowired
    private ComplaintService complaintService;

    // Show complaint submission form
    @GetMapping("/complaint/new")
    public String showComplaintForm(Model model) {

        model.addAttribute("complaint", new Complaint());

        return "complaint-form";
    }

    // Submit a new complaint
    @PostMapping("/complaint/submit")
    public String submitComplaint(
            @ModelAttribute("complaint") Complaint complaint) {

        complaintService.submitComplaint(complaint);

        return "redirect:/complaint/success?id=" + complaint.getId();
    }

    // Show submission success page with complaint ID
    @GetMapping("/complaint/success")
    public String complaintSuccess(
            @RequestParam(value = "id", required = false) Long id,
            Model model) {

        model.addAttribute("complaintId", id);

        return "complaint-success";
    }

    // Show student complaint list
    @GetMapping("/complaints")
    public String showComplaints(Model model) {

        List<Complaint> complaints =
                complaintService.getAllComplaints();

        model.addAttribute("complaints", complaints);

        return "complaint-list";
    }

    // Show admin dashboard
    @GetMapping("/admin/complaints")
    public String showAdminDashboard(Model model) {

        List<Complaint> complaints =
                complaintService.getAllComplaints();

        model.addAttribute("complaints", complaints);

        return "admin-dashboard";
    }

    // Update complaint status from Admin Dashboard
    @PostMapping("/admin/complaint/update")
    public String updateComplaintStatus(
            @RequestParam("id") Long id,
            @RequestParam("status") String status) {

        Complaint complaint =
                complaintService.getComplaintById(id);

        if (complaint != null &&
                (status.equals("Pending") ||
                        status.equals("In Progress") ||
                        status.equals("Resolved"))) {

            complaint.setStatus(status);

            complaintService.updateComplaint(complaint);
        }

        return "redirect:/admin/complaints";
    }

    // Delete complaint from Admin Dashboard
    @PostMapping("/admin/complaint/delete")
    public String deleteComplaint(
            @RequestParam("id") Long id) {

        complaintService.deleteComplaint(id);

        return "redirect:/admin/complaints";
    }

    // Delete complaint from Student View
    @PostMapping("/complaint/delete")
    public String deleteStudentComplaint(
            @RequestParam("id") Long id) {

        complaintService.deleteComplaint(id);

        return "redirect:/complaints";
    }

    // Show complaint tracking page
    @GetMapping("/complaint/track")
    public String showTrackingPage() {

        return "complaint-tracking";
    }

    // Search complaint by ID
    @PostMapping("/complaint/track")
    public String trackComplaint(
            @RequestParam("id") Long id,
            Model model) {

        Complaint complaint =
                complaintService.getComplaintById(id);

        if (complaint != null) {

            model.addAttribute("complaint", complaint);

        } else {

            model.addAttribute("error",
                    "No complaint found with this ID. Please check and try again.");
        }

        return "complaint-tracking";
    }
}