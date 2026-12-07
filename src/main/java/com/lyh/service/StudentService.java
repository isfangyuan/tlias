package com.lyh.service;

import com.lyh.pojo.PageResult;
import com.lyh.pojo.Student;
import com.lyh.pojo.StudentQP;

import java.util.List;
import java.util.Map;

public interface StudentService {

    // 根据参数查询学生信息
    PageResult getByQueryParam(StudentQP studentQP);

    // 插入学生信息
    void insert(Student student);

    // 根据ID查询学生信息
    Student findById(Integer id);

    // 更新学生信息
    void update(Student student);

    // 批量删除学生信息
    void deleteByIds(List<Integer> ids);

    // 增加违纪次数和扣分
    void addViolation(Integer id, Integer score);
}
