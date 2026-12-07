package com.lyh.mapper;

import com.lyh.pojo.Emp;
import com.lyh.pojo.EmpExpr;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Options;

import java.util.List;

@Mapper
public interface EmpExprMapper {

    /**
     * 批量插入员工工作经历信息
     */
    public void insertBatch(List<EmpExpr> exprList);

    // 根据员工ID删除员工工作经历信息
    void deleteByEmpIds(List<Integer> empIds);
}
