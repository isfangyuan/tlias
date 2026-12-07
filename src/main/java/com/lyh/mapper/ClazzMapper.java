package com.lyh.mapper;

import com.lyh.pojo.Clazz;
import com.lyh.pojo.QueryParam;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface ClazzMapper {

   // 根据参数查询班级信息
   public List<Clazz> getAll(QueryParam queryParam);

   // 新增班级信息
   public void insert(Clazz clazz);

   // 根据ID查询班级信息
   public Clazz findById(Integer id);

   // 更新班级信息
   public void update(Clazz clazz);

   // 根据ID删除班级
   void deleteById(Integer id);

   List<Clazz> findAll();
}
