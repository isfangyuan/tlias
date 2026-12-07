package com.lyh.aop;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.lyh.mapper.OperateLogMapper;
import com.lyh.pojo.OperateLog;
import com.lyh.utils.JwtUtil;
import jakarta.servlet.http.HttpServletRequest;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import java.time.LocalDateTime;
import java.util.Arrays;

@Slf4j
@Component
@Aspect
public class OperateLogAspect {

    @Autowired
    private OperateLogMapper operateLogMapper;

    @Around("execution(* com.lyh.controller.*.*(..)) && " +
            "(@annotation(org.springframework.web.bind.annotation.PostMapping) || " +
            "@annotation(org.springframework.web.bind.annotation.DeleteMapping) || " +
            "@annotation(org.springframework.web.bind.annotation.PutMapping))")
    public Object recordLog(ProceedingJoinPoint pjp) throws Throwable {
        long begin = System.currentTimeMillis();

        Object result = pjp.proceed();

        long end = System.currentTimeMillis();

        OperateLog operateLog = new OperateLog();

        ServletRequestAttributes attributes = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        if (attributes != null) {
            HttpServletRequest request = attributes.getRequest();
            String jwt = request.getHeader("token");
            if (jwt != null) {
                try {
                    Object idObj = JwtUtil.parseJWT(jwt).get("id");
                    if (idObj != null) {
                        operateLog.setOperateEmpId(Integer.valueOf(idObj.toString()));
                    }
                } catch (Exception e) {
                    log.error("解析JWT令牌获取操作人ID失败", e);
                }
            }
        }

        operateLog.setOperateTime(LocalDateTime.now());
        operateLog.setClassName(pjp.getTarget().getClass().getName());
        operateLog.setMethodName(pjp.getSignature().getName());

        String paramsStr = Arrays.toString(pjp.getArgs());
        operateLog.setMethodParams(paramsStr.length() > 1000 ? paramsStr.substring(0, 1000) : paramsStr);

        try {
            ObjectMapper objectMapper = new ObjectMapper();
            String returnValue = objectMapper.writeValueAsString(result);
            operateLog.setReturnValue(returnValue.length() > 2000 ? returnValue.substring(0, 2000) : returnValue);
        } catch (Exception e) {
            log.error("序列化返回值失败", e);
        }

        operateLog.setCostTime(end - begin);

        operateLogMapper.insert(operateLog);

        log.info("操作日志记录: 类名={}, 方法={}, 耗时={}ms",
                operateLog.getClassName(), operateLog.getMethodName(), operateLog.getCostTime());

        return result;
    }
}