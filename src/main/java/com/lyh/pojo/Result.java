package com.lyh.pojo;

import lombok.Data;

/**
 * 后端统一响应结果
 */
@Data
public class Result {

    private Integer code; // 状态码: 200 成功; 500失败
    private String msg; // 状态信息
    private Object data; // 数据

    public static Result success() {
        Result result = new Result();
        result.code = 200;
        result.msg = "success";
        return result;
    }

    public static Result success(Object object) {
        Result result = new Result();
        result.data = object;
        result.code = 200;
        result.msg = "success";
        return result;
    }

    public static Result error(String msg) {
        Result result = new Result();
        result.msg = msg;
        result.code = 500;
        return result;
    }

}
