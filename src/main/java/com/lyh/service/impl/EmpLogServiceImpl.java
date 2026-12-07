package com.lyh.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.lyh.mapper.EmpLogMapper;
import com.lyh.mapper.OperateLogMapper;
import com.lyh.pojo.EmpLog;
import com.lyh.pojo.QueryParam;
import com.lyh.pojo.OperateLog;
import com.lyh.pojo.PageResult;
import com.lyh.service.EmpLogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class EmpLogServiceImpl implements EmpLogService {

    @Autowired
    private EmpLogMapper empLogMapper;

    @Autowired
    private OperateLogMapper operateLogMapper;

    @Transactional(propagation = Propagation.REQUIRES_NEW)
    @Override
    public void insertLog(EmpLog empLog) {
        empLogMapper.insert(empLog);
    }

    @Override
    public PageResult getAll(QueryParam queryParam) {
        // 分页查询
        PageHelper.startPage(queryParam.getPage(), queryParam.getPageSize());
        // 执行查询
        List<OperateLog> list = operateLogMapper.getAll();
        // 分页查询结果
        Page<OperateLog> p = (Page<OperateLog>) list;
        // 返回分页查询结果
        return new PageResult(p.getTotal(), p.getResult());
    }
}

