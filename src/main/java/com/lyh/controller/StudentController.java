package com.lyh.controller;

import com.lyh.pojo.Result;
import com.lyh.pojo.Student;
import com.lyh.pojo.StudentQP;
import com.lyh.service.StudentService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/students")
public class StudentController {

    @Autowired
    private StudentService studentService;

    @GetMapping
    public Result getAll(StudentQP studentQP) {
        log.info("根据查询参数查询学生信息，查询参数：{}", studentQP);
        return Result.success(studentService.getByQueryParam(studentQP));
    }

    @PostMapping
    public Result insert(@RequestBody Student student) {
        log.info("插入学生信息，学生信息：{}", student);
        studentService.insert(student);
        return Result.success();
    }

    @GetMapping("/{id}")
    public Result findById(@PathVariable Integer id) {
        log.info("根据ID查询学生信息，ID：{}", id);
        return Result.success(studentService.findById(id));
    }

    @PutMapping
    public Result update(@RequestBody Student student) {
        log.info("更新学生信息: {}", student);
        studentService.update(student);
        return Result.success();
    }

    @DeleteMapping("/{ids}")
    public Result deleteByIds(@PathVariable List<Integer> ids) {
        log.info("根据ID列表删除学生信息，ID列表：{}", ids);
        studentService.deleteByIds(ids);
        return Result.success();
    }

    @PutMapping("/violation/{id}/{score}")
    public Result addViolation(@PathVariable Integer id, @PathVariable Integer score) {
        log.info("增加违纪次数和扣分，ID：{}，扣分：{}", id, score);
        studentService.addViolation(id, score);
        return Result.success();
    }
}
