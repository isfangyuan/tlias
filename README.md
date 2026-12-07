# tlias-web-management

一个基于 **Spring Boot** 的智能学习辅助系统后端服务，提供员工管理、部门管理、班级管理、学员管理、报表统计、操作日志、文件上传以及基于 JWT 的登录鉴权等能力。

## 技术栈

| 技术 | 版本 / 说明 |
| --- | --- |
| JDK | 17 |
| Spring Boot | 4.0.7（spring-boot-starter-webmvc） |
| MyBatis | mybatis-spring-boot-starter 4.0.1 |
| MySQL | 8.0（mysql-connector-j） |
| PageHelper | 1.4.7（分页插件） |
| 阿里云 OSS | aliyun-sdk-oss 3.17.4（文件上传） |
| JWT | jjwt 0.9.1（登录令牌） |
| Spring AOP | spring-boot-starter-aop（操作日志、耗时记录） |
| Lombok | 编译期注解处理 |

## 功能模块

- **员工管理**：员工的新增、修改、删除、批量删除、按条件分页查询、详情查询。
- **部门管理**：部门的增删改查。
- **班级管理**：班级的增删改查、分页查询。
- **学员管理**：学员的增删改查、按条件查询、违纪扣分。
- **工作经历**：员工工作经历的维护。
- **登录鉴权**：基于 JWT 的登录，并通过拦截器统一校验 Token。
- **文件上传**：上传文件到阿里云 OSS。
- **操作日志**：通过 AOP 自动记录接口调用信息（类名、方法、参数、返回值、耗时）。
- **报表统计**：员工职位分布、员工性别分布、学员学历分布、各班级学员人数统计。
- **Cookie / Session**：演示接口（`/c1`、`/c2`、`/s1`、`/s2`）。

## 项目结构

```
service
├── pom.xml
├── tlias.sql                          # 数据库初始化脚本
└── src
    ├── main
    │   ├── java/com/lyh
    │   │   ├── ServerApplication.java  # 启动类
    │   │   ├── aop/                    # AOP 切面（操作日志、耗时记录）
    │   │   ├── config/                 # 拦截器、MVC 配置
    │   │   ├── controller/             # 控制器层
    │   │   ├── exception/              # 全局异常处理
    │   │   ├── filter/                 # 过滤器
    │   │   ├── interceptor/            # 拦截器（Token 校验）
    │   │   ├── mapper/                 # MyBatis 数据访问层
    │   │   ├── pojo/                   # 实体类
    │   │   ├── service/                # 业务接口
    │   │   │   └── impl/               # 业务实现
    │   │   └── utils/                  # 工具类（JWT、OSS 等）
    │   └── resources
    │       ├── application.yml         # 主配置文件
    │       ├── mapper/                 # MyBatis XML 映射文件
    │       └── static/                 # 静态资源（上传页面）
    └── test/java/com/lyh              # 测试类
```

## 快速开始

### 1. 环境要求

- JDK 17+
- Maven 3.6+
- MySQL 8.0+

### 2. 初始化数据库

执行项目根目录下的 `tlias.sql` 脚本，创建并导入数据库（数据库名为 `tlias`）：

```sql
CREATE DATABASE IF NOT EXISTS tlias DEFAULT CHARACTER SET utf8mb4;
-- 然后导入 tlias.sql
```

### 3. 修改配置

编辑 [application.yml](src/main/resources/application.yml)，按需修改数据库连接、OSS 等配置：

```yaml
spring:
  datasource:
    url: jdbc:mysql://127.0.0.1:3306/tlias
    username: root
    password: password   # 修改为你的数据库密码
```

### 4. 启动服务

```bash
# Windows
mvnw.cmd spring-boot:run

# Linux / macOS
./mvnw spring-boot:run
```

或者使用 IDE 直接运行 [ServerApplication.java](src/main/java/com/lyh/ServerApplication.java)。

启动成功后，服务默认运行在 `http://localhost:8080`。

## 配置说明

主要配置位于 [application.yml](src/main/resources/application.yml)：

| 配置项 | 说明 |
| --- | --- |
| `spring.datasource.*` | MySQL 连接信息 |
| `spring.servlet.multipart.*` | 上传文件大小限制（单文件 10MB，请求 100MB） |
| `mybatis.mapper-locations` | MyBatis 映射文件位置 |
| `mybatis.configuration.map-underscore-to-camel-case` | 下划线转驼峰 |
| `pagehelper.*` | 分页插件方言与合理化配置 |
| `aliyun.oss.*` | 阿里云 OSS 的 endpoint、bucket 等信息 |

## 接口概览

统一返回结构为 `Result`（`code`、`msg`、`data`）。除登录接口外，大部分接口需要通过请求头 `token` 携带 JWT 令牌访问。

### 登录

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| POST | `/login` | 登录，入参 `{username, password}`，成功返回含 token 的登录信息 |

### 员工 `/emps`

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/emps` | 分页查询（支持姓名、性别、入职时间等条件） |
| POST | `/emps` | 新增员工 |
| DELETE | `/emps?ids=1,2,3` | 批量删除 |
| GET | `/emps/{id}` | 查询员工详情 |
| PUT | `/emps` | 更新员工 |
| GET | `/emps/list` | 查询所有员工 |

### 部门 `/depts`

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/depts` | 查询所有部门 |
| GET | `/depts/{id}` | 查询部门详情 |
| DELETE | `/depts?id=1` | 删除部门 |
| POST | `/depts` | 新增部门 |
| PUT | `/depts` | 更新部门 |

### 班级 `/clazzs`

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/clazzs` | 分页查询 |
| GET | `/clazzs/{id}` | 查询班级详情 |
| POST | `/clazzs` | 新增班级 |
| PUT | `/clazzs` | 更新班级 |
| DELETE | `/clazzs/{id}` | 删除班级 |
| GET | `/clazzs/list` | 查询所有班级 |

### 学员 `/students`

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/students` | 按条件查询 |
| POST | `/students` | 新增学员 |
| GET | `/students/{id}` | 查询学员详情 |
| PUT | `/students` | 更新学员 |
| DELETE | `/students/{ids}` | 批量删除 |
| PUT | `/students/violation/{id}/{score}` | 增加违纪次数与扣分 |

### 报表 `/report`

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/report/empJobData` | 统计各职位员工人数 |
| GET | `/report/empGenderData` | 统计员工性别分布 |
| GET | `/report/studentDegreeData` | 统计学员学历分布 |
| GET | `/report/studentCountData` | 统计各班级学员人数 |

### 其他

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/log/page` | 分页查询操作日志 |
| POST | `/upload` | 上传文件到阿里云 OSS（multipart） |
| GET | `/c1`、`/c2` | Cookie 演示接口 |
| GET | `/s1`、`/s2` | Session 演示接口 |

## 注意事项

- 上传文件依赖阿里云 OSS，需在 `application.yml` 中正确配置 `endpoint`、`bucketName` 等信息，并保证运行环境已配置对应的 OSS 访问凭证（`AliyunOSSOperator` 使用）。
- 登录接口会记录到操作日志，Token 有效期由 `JwtUtil` 中的过期时间决定。
- 默认数据库密码为 `password`，请根据实际环境修改。
