package com.lyh;

import com.lyh.mapper.EmpMapper;
import com.lyh.pojo.Emp;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.util.List;

@SpringBootTest
class ServerApplicationTests {

    @Autowired
    private EmpMapper empMapper;

//    @Test
//    void testSelectAll() {
//        List<Emp> empList = empMapper.list(null);
//        empList.forEach(System.out::println);
//    }
}
