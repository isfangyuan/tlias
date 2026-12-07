package com.lyh.service;

import com.lyh.pojo.Emp;
import com.lyh.pojo.QueryParam;
import com.lyh.pojo.LoginInfo;
import com.lyh.pojo.PageResult;

import java.util.List;

public interface EmpService {

    PageResult page(QueryParam queryParam);

    void save(Emp emp);

    // 根据员工ID删除员工数据
    void deleteByIds(List<Integer> ids);

    // 根据员工ID查询员工信息
    Emp getById(Integer id);

    // 根据员工ID更新员工信息
    void updateById(Emp emp);

    // 查询所有员工信息
    List<Emp> getAllEmps();

    /**
     * 登录
     */
    LoginInfo login(Emp emp);

}
