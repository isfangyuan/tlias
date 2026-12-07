package com.lyh.controller;

import com.lyh.pojo.Dept;
import com.lyh.pojo.Result;
import com.lyh.service.DeptService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 部门控制器
 */
@Slf4j
@RestController
@RequestMapping("/depts")
public class DeptController {

    @Autowired
    private DeptService deptService;

    /**
     * 获取所有部门
     */
    @GetMapping
    public Result list(){
        log.info("查询所有部门");
        List<Dept> deptList = deptService.findAll();
        return Result.success(deptList);
    }

    /**
     * 根据id查询部门
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    public Result get(@PathVariable Integer id){
        log.info("根据id查询部门, id={}", id);
        Dept dept = deptService.findById(id);
        return Result.success(dept);
    }

    /**
     * 删除部门
     * @param id
     */
    /**
     * 根据id删除部门 - delete http://localhost:8080/depts?id=1
     */
    @DeleteMapping
    public Result delete(Integer id){
        log.info("根据id删除部门, id={}", id);
        deptService.deleteById(id);
        return Result.success();
    }

    /**
     * 新增部门
     * @param dept
     */
    @PostMapping
    public Result insert(@RequestBody Dept dept){
        log.info("新增部门, dept={}", dept);
        deptService.insert(dept);
        return Result.success();
    }

    /**
     * 更新部门
     * @param dept
     */
    @PutMapping
    public Result update(@RequestBody Dept dept){
        log.info("更新部门, dept={}", dept);
        deptService.update(dept);
        return Result.success();
    }
}
