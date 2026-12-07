package com.lyh.service.impl;

import com.lyh.mapper.EmpExprMapper;
import com.lyh.pojo.Emp;
import com.lyh.service.EmpExprService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;

@Service
public class EmpExprServiceImpl implements EmpExprService {

    @Autowired
    private EmpExprMapper empExprMapper;


}
