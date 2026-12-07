package com.lyh.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Clazz {
    // ID, 主键（自增）
    private Integer id;
    // 班级名称（唯一）
    private String name;
    // 班级教室
    private String room;
    // 开课时间
    private LocalDate beginDate;
    // 结课时间
    private LocalDate endDate;
    // 班主任ID, 关联员工表
    private Integer masterId;
    // 学科（1:java, 2:前端, 3:大数据, 4:Python, 5:Go, 6:嵌入式）
    private Integer subject;
    // 创建时间
    private LocalDateTime createTime;
    // 修改时间
    private LocalDateTime updateTime;

    private String masterName; // 班主任姓名
    private String status; // 班级状态: 已结课；未开班；在读中
}
