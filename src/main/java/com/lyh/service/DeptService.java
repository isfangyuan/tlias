package com.lyh.service;

import com.lyh.pojo.Dept;

import java.util.List;

public interface DeptService {
    /**
     * 查询所有部门
     * @return
     */
    public List<Dept> findAll();

    /**
     * 根据id查询部门
     * @param id
     * @return
     */
    Dept findById(Integer id);

    /**
     * 删除部门
     * @param id
     */
    void deleteById(Integer id);

    /**
     * 新增部门
     * @param dept
     */
    void insert(Dept dept);

    /**
     * 更新部门
     * @param dept
     */
    void update(Dept dept);
}
