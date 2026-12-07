package com.lyh.service;

import com.lyh.pojo.JobOption;
import com.lyh.pojo.clazzOption;

import java.util.List;
import java.util.Map;

public interface ReportService {

    /**
     * 统计各个职位的员工人数
     * @return
     */
    JobOption getEmpJobData();

    /**
     * 统计员工性别信息
     */
    List<Map> getEmpGenderData();

    // 统计学历信息
    List<Map> countDegreeData();

    /**
     * 统计各班级学生人数
     */
    clazzOption studentCountData();
}
