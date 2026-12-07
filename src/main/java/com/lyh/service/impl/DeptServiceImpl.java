package com.lyh.service.impl;

import com.lyh.mapper.DeptMapper;
import com.lyh.pojo.Dept;
import com.lyh.service.DeptService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class DeptServiceImpl implements DeptService {

    @Autowired
    private DeptMapper deptMapper;

    public List<Dept> findAll() {
        return deptMapper.findAll();
    }

    /**
     * 根据id查询部门
     * @param id
     * @return
     */
    public Dept findById(Integer id) {
        return deptMapper.findById(id);
    }

    public void deleteById(Integer id) {
        deptMapper.deleteById(id);
    }

    public void insert(Dept dept) {
        // 新增部门时，设置创建时间和更新时间为当前时间
        dept.setCreateTime(LocalDateTime.now());
        dept.setUpdateTime(LocalDateTime.now());

        deptMapper.insert(dept);
    }

    /**
     * 更新部门
     * @param dept
     */
    public void update(Dept dept) {
        dept.setUpdateTime(LocalDateTime.now());
        deptMapper.update(dept);
    }
}
