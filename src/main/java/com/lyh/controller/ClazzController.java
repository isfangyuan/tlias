package com.lyh.controller;

import com.lyh.pojo.Clazz;
import com.lyh.pojo.PageResult;
import com.lyh.pojo.QueryParam;
import com.lyh.pojo.Result;
import com.lyh.service.ClazzService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/clazzs")
public class ClazzController {

    @Autowired
    private ClazzService clazzService;

    @GetMapping
    public Result getAll(QueryParam queryParam){
        PageResult pageResult = clazzService.getAll(queryParam);
        return Result.success(pageResult);
    }

    @GetMapping("/{id}")
    public Result findById(@PathVariable Integer id){
        log.info("根据ID查询班级信息，ID：{}", id);
        Clazz clazz = clazzService.findById(id);
        return Result.success(clazz);
    }

    @PostMapping
    public Result insert(@RequestBody Clazz clazz){
        clazzService.insert(clazz);
        return Result.success();
    }

    @PutMapping
    public Result update(@RequestBody Clazz clazz){
        log.info("更新班级信息，班级信息：{}", clazz);
        clazzService.update(clazz);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result deleteById(@PathVariable Integer id){
        log.info("根据ID删除班级信息，ID：{}", id);
        clazzService.deleteById(id);
        return Result.success();
    }

    @GetMapping("/list")
    public Result findAll(){
        List<Clazz> clazzList = clazzService.findAll();
        return Result.success(clazzList);
    }
}
