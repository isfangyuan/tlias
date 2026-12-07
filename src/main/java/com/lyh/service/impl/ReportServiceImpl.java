package com.lyh.service.impl;

import com.lyh.mapper.EmpMapper;
import com.lyh.mapper.StudentMapper;
import com.lyh.pojo.JobOption;
import com.lyh.pojo.clazzOption;
import com.lyh.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class ReportServiceImpl implements ReportService {

    @Autowired
    private EmpMapper empMapper;

    @Autowired
    private StudentMapper studentMapper;

    @Override
    public JobOption getEmpJobData() {
        List<Map<String, Object>> list = empMapper.countEmpJobData();
        List<Object> jobList = list.stream().map(dataMap -> dataMap.get("pos")).toList();
        List<Object> dataList = list.stream().map(dataMap -> dataMap.get("total")).toList();
        return new JobOption(jobList, dataList);
    }

    @Override
    public List<Map> getEmpGenderData() {
        return empMapper.countEmpGenderData();
    }

    @Override
    public List<Map> countDegreeData() {
        return studentMapper.countDegreeData();
    }

    @Override
    public clazzOption studentCountData() {
        List<Map<String, Object>> list = studentMapper.studentCountData();
        List<Object> clazzList = list.stream().map(dataMap -> dataMap.get("clazzName")).toList();
        List<Object> dataList = list.stream().map(dataMap -> dataMap.get("total")).toList();
        return new clazzOption(clazzList, dataList);
    }

}
