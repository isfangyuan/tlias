package com.lyh.controller;

import com.lyh.pojo.QueryParam;
import com.lyh.pojo.PageResult;
import com.lyh.pojo.Result;
import com.lyh.service.EmpLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequestMapping("/log")
public class OperateLogController {

    @Autowired
    private EmpLogService empLogService;

    @GetMapping("/page")
    public Result page(QueryParam queryParam){
        log.info("查询请求参数： {}", queryParam);
        PageResult pageResult = empLogService.getAll(queryParam);
        return Result.success(pageResult);
    }
}
