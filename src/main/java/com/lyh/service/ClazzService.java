package com.lyh.service;

import com.lyh.pojo.Clazz;
import com.lyh.pojo.PageResult;
import com.lyh.pojo.QueryParam;

import java.util.List;

public interface ClazzService {

    // 查询所有班级信息
    public PageResult getAll(QueryParam queryParam);

    // 新增班级信息
    public void insert(Clazz clazz);

    // 根据ID查询班级信息
    public Clazz findById(Integer id);

    // 更新班级信息
    public void update(Clazz clazz);

    // 根据ID删除班级
    void deleteById(Integer id);

    // 查询所有班级信息
    List<Clazz> findAll();
}
