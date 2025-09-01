package com.leetcode.app.problemservice.entity;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.LastModifiedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EntityListeners;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "problems")
@Data
@NoArgsConstructor
@AllArgsConstructor
@EntityListeners(AuditingEntityListener.class)
public class Problem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable= false)
    private String title;
   
    @Column(columnDefinition = "TEXT")
    private String description;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Difficulty difficulty;
    
    @Column(columnDefinition = "TEXT")
    private String defaultCode;

    @Column(columnDefinition = "TEXT")
    private String userCodeTemplate;

    @Column(columnDefinition = "TEXT")
    private String driverCodeTemplate;

    @Column(columnDefinition = "TEXT")
    private String userCodeTemplatePython;

    @Column(columnDefinition = "TEXT")
    private String driverCodeTemplatePython;

    @Column(columnDefinition = "TEXT")
    private String userCodeTemplateCsharp;

    @Column(columnDefinition = "TEXT")
    private String driverCodeTemplateCsharp;

    @Column(columnDefinition = "TEXT")
    private String userCodeTemplateJavascript;

    @Column(columnDefinition = "TEXT")
    private String driverCodeTemplateJavascript;

    @OneToMany(mappedBy = "problem", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<TestCase> testCases = new ArrayList<>();

    @CreatedDate
    @Column(name="created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @LastModifiedDate
    @Column(name="updated_at", nullable = false)
    private LocalDateTime updatedAt;

    public void addTestCase(TestCase testcase){
        testCases.add(testcase);
        testcase.setProblem(this);
    }

}
