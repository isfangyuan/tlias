package com.lyh.service;

import com.lyh.pojo.EmpLog;
import com.lyh.pojo.QueryParam;
import com.lyh.pojo.PageResult;

public interface EmpLogService {
    //插入日志
    void insertLog(EmpLog empLog);

    //获取所有操作日志
    PageResult getAll(QueryParam queryParam);
}
