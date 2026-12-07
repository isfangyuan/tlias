package com.lyh.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.lyh.mapper.StudentMapper;
import com.lyh.pojo.PageResult;
import com.lyh.pojo.Student;
import com.lyh.pojo.StudentQP;
import com.lyh.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class StudentServiceImpl implements StudentService {

    @Autowired
    private StudentMapper studentMapper;

    @Override
    public PageResult getByQueryParam(StudentQP studentQP) {
        // 设置分页参数
        PageHelper.startPage(studentQP.getPage(), studentQP.getPageSize());

        // 执行查询
        List<Student> studentList = studentMapper.getByQueryParam(studentQP);

        // 封装分页结果
        Page<Student> page = (Page<Student>) studentList;
        return new PageResult(page.getTotal(), page.getResult());
    }

    @Override
    public void insert(Student student) {
        studentMapper.insert(student);
    }

    @Override
    public Student findById(Integer id) {
        return studentMapper.findById(id);
    }

    @Override
    public void update(Student student) {
        studentMapper.update(student);
    }

    @Override
    public void deleteByIds(List<Integer> ids) {
        studentMapper.deleteByIds(ids);
    }

    @Override
    public void addViolation(Integer id, Integer score) {
        // 2. 校验扣分合法性（例如不能为负数）
        if (score == null || score < 0) {
            throw new IllegalArgumentException("扣分必须为正整数");
        }
        studentMapper.addViolation(id, score);
    }

}
