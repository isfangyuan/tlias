package com.lyh.controller;

import com.lyh.pojo.Emp;
import com.lyh.pojo.QueryParam;
import com.lyh.pojo.PageResult;
import com.lyh.pojo.Result;
import com.lyh.service.EmpService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/emps")
public class EmpController {

    @Autowired
    private EmpService empService;

    @GetMapping
    public Result page(QueryParam queryParam){

        log.info("查询请求参数： {}", queryParam);
        PageResult pageResult = empService.page(queryParam);
        return Result.success(pageResult);
    }

    @PostMapping
    public Result save(@RequestBody Emp emp){
        empService.save(emp);
        return Result.success();
    }

    @DeleteMapping
    public Result deleteByIds(@RequestParam List<Integer> ids){
        empService.deleteByIds(ids);
        return Result.success();
    }


    // 根据员工ID查询员工信息
    @GetMapping("/{id}")
    public Result getById(@PathVariable Integer id){
        log.info("根据id查询员工的详细信息，id={}", id);
        Emp emp = empService.getById(id);
        return Result.success(emp);
    }

    // 根据员工ID更新员工信息
    @PutMapping
    public Result updateById(@RequestBody Emp emp){
        log.info("更新员工信息，emp={}", emp);
        empService.updateById(emp);
        return Result.success();
    }

    // 查询所有员工信息
    @GetMapping("/list")
    public Result getAllEmps(){
        List<Emp> emps = empService.getAllEmps();
        return Result.success(emps);
    }
}
