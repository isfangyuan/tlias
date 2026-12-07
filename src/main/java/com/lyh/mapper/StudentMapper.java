package com.lyh.mapper;

import com.lyh.pojo.Student;
import com.lyh.pojo.StudentQP;
import org.apache.ibatis.annotations.MapKey;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;
import java.util.Map;

@Mapper
public interface StudentMapper {

    // 根据参数查询学生信息
    public List<Student> getByQueryParam(StudentQP studentQP);

    // 插入学生信息
    public void insert(Student student);

    // 根据ID查询学生信息
    public Student findById(Integer id);

    // 更新学生信息
    public void update(Student student);

    // 批量删除学生信息
    public void deleteByIds(List<Integer> ids);

    // 增加违纪次数和扣分
    public void addViolation(Integer id, Integer score);

    // 统计学历信息
    @MapKey("name")
    public List<Map> countDegreeData();

    // 统计班级人数
    public List<Map<String, Object>> studentCountData();
}
