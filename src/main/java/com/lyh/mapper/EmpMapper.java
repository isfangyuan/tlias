package com.lyh.mapper;

import com.lyh.pojo.Emp;
import com.lyh.pojo.QueryParam;
import org.apache.ibatis.annotations.*;

import java.util.List;
import java.util.Map;

@Mapper
public interface EmpMapper {

    // 分页查询员工数据
    List<Emp> list(QueryParam queryParam);

    //新增员工数据
    void insert(Emp emp);

    // 根据ID列表删除员工数据
    void deleteByIds(List<Integer> ids);

    // 根据ID查询员工信息
    Emp getById(Integer id);

    void updateById(Emp emp);

    /**
     * 统计各个职位的员工人数
     */
    @MapKey("pos")
    List<Map<String,Object>> countEmpJobData();

    /**
     * 统计员工性别信息
     */
    @MapKey("name")
    List<Map> countEmpGenderData();

    /**
     * 根据用户名和密码查询员工信息
     */
    @Select("select * from emp where username = #{username} and password = #{password}")
    Emp getUsernameAndPassword(Emp emp);

    @Select("select * from emp")
    List<Emp> getAllEmps();
}
