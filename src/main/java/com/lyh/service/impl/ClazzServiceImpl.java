package com.lyh.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.lyh.mapper.ClazzMapper;
import com.lyh.pojo.Clazz;
import com.lyh.pojo.PageResult;
import com.lyh.pojo.QueryParam;
import com.lyh.service.ClazzService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class ClazzServiceImpl implements ClazzService {

    @Autowired
    private ClazzMapper clazzMapper;

    @Override
    public PageResult getAll(QueryParam queryParam) {
        // 设置分页参数
        PageHelper.startPage(queryParam.getPage(), queryParam.getPageSize());

        // 执行查询
        List<Clazz> clazzList = clazzMapper.getAll(queryParam);

        // 封装分页结果
        Page<Clazz> page = (Page<Clazz>) clazzList;
        return new PageResult(page.getTotal(), page.getResult());
    }


    @Override
    public void insert(Clazz clazz) {
        // 设置创建时间和修改时间
//        clazz.setCreateTime(LocalDateTime.now());
//        clazz.setUpdateTime(LocalDateTime.now());
        clazzMapper.insert(clazz);
    }

    @Override
    public Clazz findById(Integer id) {
        return clazzMapper.findById(id);
    }

    @Override
    public void update(Clazz clazz) {
        clazzMapper.update(clazz);
    }

    @Override
    public void deleteById(Integer id) {
        clazzMapper.deleteById(id);
    }

    @Override
    public List<Clazz> findAll() {
        return clazzMapper.findAll();
    }
}
