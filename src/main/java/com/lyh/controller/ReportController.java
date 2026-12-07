package com.lyh.controller;

import com.lyh.pojo.Result;
import com.lyh.pojo.clazzOption;
import com.lyh.service.ReportService;
import com.lyh.service.StudentService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/report")
public class ReportController {

    @Autowired
    private ReportService reportService;

    // 统计各个职位的员工人数
    @GetMapping("/empJobData")
    public Result getEmpJobData() {
        log.info("统计各个职位的员工人数");
        return Result.success(reportService.getEmpJobData());
    }

    /**
     * 统计员工性别信息
     */
    @GetMapping("/empGenderData")
    public Result getEmpGenderData(){
        log.info("统计员工性别信息");
        List<Map> genderList = reportService.getEmpGenderData();
        return Result.success(genderList);
    }

    /**
     * 统计学生学历信息
     */
    @GetMapping("/studentDegreeData")
    public Result getStudentDegreeData(){
        log.info("统计学生学历信息");
        List<Map> degreeList = reportService.countDegreeData();
        return Result.success(degreeList);
    }

    /**
     * 统计各班级学生人数
     */
    @GetMapping("/studentCountData")
    public Result getStudentCountData(){
        log.info("统计各班级学生人数");
        clazzOption clazzOption = reportService.studentCountData();
        return Result.success(clazzOption);
    }
}
