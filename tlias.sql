/*
 Navicat Premium Dump SQL

 Source Server         : lyh
 Source Server Type    : MySQL
 Source Server Version : 80034 (8.0.34)
 Source Host           : localhost:3306
 Source Schema         : tlias

 Target Server Type    : MySQL
 Target Server Version : 80034 (8.0.34)
 File Encoding         : 65001

 Date: 21/09/2026 21:31:16
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for clazz
-- ----------------------------
DROP TABLE IF EXISTS `clazz`;
CREATE TABLE `clazz`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '班级名称',
  `room` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '班级教室',
  `begin_date` date NOT NULL COMMENT '开课时间',
  `end_date` date NOT NULL COMMENT '结课时间',
  `master_id` int UNSIGNED NULL DEFAULT NULL COMMENT '班主任ID, 关联员工表ID',
  `subject` tinyint UNSIGNED NOT NULL COMMENT '学科, 1:java, 2:前端, 3:大数据, 4:Python, 5:Go, 6: 嵌入式',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '班级表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of clazz
-- ----------------------------
INSERT INTO `clazz` VALUES (1, 'JavaEE就业163期', '212', '2026-01-01', '2026-06-22', 10, 1, '2026-07-22 13:59:24', '2026-07-22 13:59:24');
INSERT INTO `clazz` VALUES (2, '前端就业90期', '210', '2026-01-01', '2026-07-22', 3, 2, '2026-07-22 13:59:24', '2026-07-22 13:59:24');
INSERT INTO `clazz` VALUES (3, 'JavaEE就业165期', '108', '2026-01-01', '2026-07-22', 6, 1, '2026-07-22 13:59:24', '2026-07-22 13:59:24');
INSERT INTO `clazz` VALUES (4, 'JavaEE就业166期', '105', '2026-01-01', '2026-07-22', 20, 1, '2026-07-22 13:59:24', '2026-07-22 13:59:24');
INSERT INTO `clazz` VALUES (5, '大数据就业58期', '209', '2026-01-01', '2026-07-22', 7, 3, '2026-07-22 13:59:24', '2026-07-22 13:59:24');
INSERT INTO `clazz` VALUES (6, 'JavaEE就业167期', '325', '2026-08-01', '2026-08-22', 9, 1, '2026-07-22 13:59:24', '2026-07-22 13:59:24');
INSERT INTO `clazz` VALUES (7, 'C++硬件', '119', '2026-07-27', '2026-07-31', 18, 6, NULL, '2026-07-25 13:38:38');

-- ----------------------------
-- Table structure for dept
-- ----------------------------
DROP TABLE IF EXISTS `dept`;
CREATE TABLE `dept`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `NAME` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '部门名称',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `NAME`(`NAME` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dept
-- ----------------------------
INSERT INTO `dept` VALUES (1, '学工部', '2026-07-14 16:28:03', '2026-07-14 16:28:03');
INSERT INTO `dept` VALUES (2, '教研部', '2026-07-14 16:28:03', '2026-07-14 16:28:03');
INSERT INTO `dept` VALUES (3, '咨询部', '2026-07-14 16:28:03', '2026-07-14 16:28:03');
INSERT INTO `dept` VALUES (4, '就业部', '2026-07-14 16:28:03', '2026-07-14 16:28:03');
INSERT INTO `dept` VALUES (5, '人事部', '2026-07-14 16:28:03', '2026-07-14 16:28:03');

-- ----------------------------
-- Table structure for emp
-- ----------------------------
DROP TABLE IF EXISTS `emp`;
CREATE TABLE `emp`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `username` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `PASSWORD` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '123456' COMMENT '密码',
  `NAME` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '姓名',
  `gender` tinyint UNSIGNED NOT NULL COMMENT '性别, 1:男, 2:女',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '手机号',
  `job` tinyint UNSIGNED NULL DEFAULT NULL COMMENT '职位, 1 班主任, 2 讲师 , 3 学工主管, 4 教研主管, 5 咨询师',
  `salary` int UNSIGNED NULL DEFAULT NULL COMMENT '薪资',
  `image` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像',
  `entry_date` date NULL DEFAULT NULL COMMENT '入职日期',
  `dept_id` int UNSIGNED NULL DEFAULT NULL COMMENT '部门ID',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE,
  UNIQUE INDEX `phone`(`phone` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 48 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '员工表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of emp
-- ----------------------------
INSERT INTO `emp` VALUES (1, 'shinaian', '123456', '施耐庵', 1, '12345678900', 6, 9999, 'https://picsum.photos/200', '2026-01-01', 2, '2023-10-20 16:35:33', '2026-07-16 11:13:54');
INSERT INTO `emp` VALUES (2, 'songjiang', '123456', '宋江', 1, '13309090002', 2, 8600, 'https://picsum.photos/200', '2015-01-01', 2, '2023-10-20 16:35:33', '2023-10-20 16:35:37');
INSERT INTO `emp` VALUES (3, 'lujunyi', '123456', '卢俊义', 1, '13309090003', 2, 8900, 'https://picsum.photos/200', '2008-05-01', 2, '2023-10-20 16:35:33', '2023-10-20 16:35:39');
INSERT INTO `emp` VALUES (4, 'wuyong', '123456', '吴用', 1, '13309090004', 2, 9200, 'https://picsum.photos/200', '2007-01-01', 2, '2023-10-20 16:35:33', '2023-10-20 16:35:41');
INSERT INTO `emp` VALUES (5, 'gongsunsheng', '123456', '公孙胜', 1, '13309090005', 2, 9500, 'https://picsum.photos/200', '2012-12-05', 2, '2023-10-20 16:35:33', '2023-10-20 16:35:43');
INSERT INTO `emp` VALUES (6, 'huosanniang', '123456', '扈三娘', 2, '13309090006', 3, 6500, 'https://picsum.photos/200', '2013-09-05', 1, '2023-10-20 16:35:33', '2023-10-20 16:35:45');
INSERT INTO `emp` VALUES (7, 'chaijin', '123456', '柴进', 1, '13309090007', 1, 4700, 'https://picsum.photos/200', '2005-08-01', 1, '2023-10-20 16:35:33', '2023-10-20 16:35:47');
INSERT INTO `emp` VALUES (8, 'likui', '123456', '李逵', 1, '13309090008', 1, 4800, 'https://picsum.photos/200', '2014-11-09', 1, '2023-10-20 16:35:33', '2023-10-20 16:35:49');
INSERT INTO `emp` VALUES (9, 'wusong', '123456', '武松', 1, '13309090009', 1, 4900, 'https://picsum.photos/200', '2011-03-11', 1, '2023-10-20 16:35:33', '2023-10-20 16:35:51');
INSERT INTO `emp` VALUES (10, 'linchong', '123456', '林冲', 1, '13309090010', 1, 5000, 'https://picsum.photos/200', '2013-09-05', 1, '2023-10-20 16:35:33', '2023-10-20 16:35:53');
INSERT INTO `emp` VALUES (11, 'huyanzhuo', '123456', '呼延灼', 1, '13309090011', 2, 9700, 'https://picsum.photos/200', '2007-02-01', 2, '2023-10-20 16:35:33', '2023-10-20 16:35:55');
INSERT INTO `emp` VALUES (12, 'xiaoliguang', '123456', '小李广', 1, '13309090012', 2, 10000, 'https://picsum.photos/200', '2008-08-18', 2, '2023-10-20 16:35:33', '2023-10-20 16:35:57');
INSERT INTO `emp` VALUES (13, 'yangzhi', '123456', '杨志', 1, '13309090013', 1, 5300, 'https://picsum.photos/200', '2012-11-01', 1, '2023-10-20 16:35:33', '2023-10-20 16:35:59');
INSERT INTO `emp` VALUES (14, 'shijin', '123456', '史进', 1, '13309090014', 2, 10600, 'https://picsum.photos/200', '2002-08-01', 2, '2023-10-20 16:35:33', '2023-10-20 16:36:01');
INSERT INTO `emp` VALUES (15, 'sunerniang', '123456', '孙二娘', 2, '13309090015', 2, 10900, 'https://picsum.photos/200', '2011-05-01', 2, '2023-10-20 16:35:33', '2023-10-20 16:36:03');
INSERT INTO `emp` VALUES (16, 'luzhishen', '123456', '鲁智深', 1, '13309090016', 2, 9600, 'https://picsum.photos/200', '2010-01-01', 2, '2023-10-20 16:35:33', '2023-10-20 16:36:05');
INSERT INTO `emp` VALUES (17, 'liying', '12345678', '李应', 1, '13309090017', 1, 5800, 'https://picsum.photos/200', '2015-03-21', 1, '2023-10-20 16:35:33', '2023-10-20 16:36:07');
INSERT INTO `emp` VALUES (18, 'shiqian', '123456', '时迁', 1, '13309090018', 2, 10200, 'https://picsum.photos/200', '2015-01-01', 2, '2023-10-20 16:35:33', '2023-10-20 16:36:09');
INSERT INTO `emp` VALUES (19, 'gudasao', '123456', '顾大嫂', 2, '13309090019', 2, 10500, 'https://picsum.photos/200', '2008-01-01', 2, '2023-10-20 16:35:33', '2023-10-20 16:36:11');
INSERT INTO `emp` VALUES (20, 'ruanxiaoer', '123456', '阮小二', 1, '13309090020', 2, 10800, 'https://picsum.photos/200', '2018-01-01', 2, '2023-10-20 16:35:33', '2023-10-20 16:36:13');
INSERT INTO `emp` VALUES (21, 'ruanxiaowu', '123456', '阮小五', 1, '13309090021', 5, 5200, 'https://picsum.photos/200', '2015-01-01', 3, '2023-10-20 16:35:33', '2023-10-20 16:36:15');
INSERT INTO `emp` VALUES (22, 'ruanxiaoqi', '123456', '阮小七', 1, '13309090022', 5, 5500, 'https://picsum.photos/200', '2016-01-01', 3, '2023-10-20 16:35:33', '2023-10-20 16:36:17');
INSERT INTO `emp` VALUES (23, 'ruanji', '123456', '阮籍', 1, '13309090023', 5, 5800, 'https://picsum.photos/200', '2012-01-01', 3, '2023-10-20 16:35:33', '2023-10-20 16:36:19');
INSERT INTO `emp` VALUES (24, 'tongwei', '123456', '童威', 1, '13309090024', 5, 5000, 'https://picsum.photos/200', '2006-01-01', 3, '2023-10-20 16:35:33', '2023-10-20 16:36:21');
INSERT INTO `emp` VALUES (25, 'tongmeng', '123456', '童猛', 1, '13309090025', 5, 4800, 'https://picsum.photos/200', '2002-01-01', 3, '2023-10-20 16:35:33', '2023-10-20 16:36:23');
INSERT INTO `emp` VALUES (26, 'yanshun', '123456', '燕顺', 1, '13309090026', 5, 5400, 'https://picsum.photos/200', '2011-01-01', 3, '2023-10-20 16:35:33', '2023-11-08 22:12:46');
INSERT INTO `emp` VALUES (27, 'lijun', '123456', '李俊', 1, '13309090027', 2, 6600, 'https://picsum.photos/200', '2004-01-01', 2, '2023-10-20 16:35:33', '2023-11-16 17:56:59');
INSERT INTO `emp` VALUES (28, 'lizhong', '123456', '李忠', 1, '13309090028', 5, 5000, 'https://picsum.photos/200', '2007-01-01', 3, '2023-10-20 16:35:33', '2023-11-17 16:34:22');
INSERT INTO `emp` VALUES (30, 'liyun', '123456', '李云', 1, '13309090030', NULL, NULL, 'https://picsum.photos/200', '2020-03-01', NULL, '2023-10-20 16:35:33', '2023-10-20 16:36:31');
INSERT INTO `emp` VALUES (36, 'linghuchong', '123456', '令狐冲', 1, '18809091212', 2, 6800, 'https://picsum.photos/200', '2023-10-19', 2, '2023-10-20 20:44:54', '2023-11-09 09:41:04');

-- ----------------------------
-- Table structure for emp_expr
-- ----------------------------
DROP TABLE IF EXISTS `emp_expr`;
CREATE TABLE `emp_expr`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `emp_id` int UNSIGNED NULL DEFAULT NULL COMMENT '员工ID',
  `BEGIN` date NULL DEFAULT NULL COMMENT '开始时间',
  `END` date NULL DEFAULT NULL COMMENT '结束时间',
  `company` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '公司名称',
  `job` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '职位',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '工作经历' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of emp_expr
-- ----------------------------
INSERT INTO `emp_expr` VALUES (12, 1, '2026-07-16', '2026-08-29', '中科院', 'java');
INSERT INTO `emp_expr` VALUES (13, 1, '2026-07-23', '2026-08-26', '先进院', 'web');

-- ----------------------------
-- Table structure for emp_log
-- ----------------------------
DROP TABLE IF EXISTS `emp_log`;
CREATE TABLE `emp_log`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `operate_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日志信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '员工日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of emp_log
-- ----------------------------
INSERT INTO `emp_log` VALUES (2, '2026-07-15 14:35:19', 'Emp(id=null, username=广泛的, password=null, name=分隔, gender=1, phone=18888888888, job=null, salary=null, image=, entryDate=null, deptId=null, createTime=2026-07-15T14:35:19.317243700, updateTime=2026-07-15T14:35:19.317243700, deptName=null, exprList=[EmpExpr(id=null, empId=null, begin=2026-07-10, end=2026-08-19, company=士大夫, job=法人股), EmpExpr(id=null, empId=null, begin=2026-07-30, end=2026-08-28, company=地方, job=感觉很难)])');
INSERT INTO `emp_log` VALUES (3, '2026-07-15 19:52:49', 'Emp(id=45, username=fgfgdf, password=null, name=dfgfd, gender=1, phone=14785296311, job=2, salary=9999, image=https://isfangyuan.oss-cn-beijing.aliyuncs.com/2026/07/5202e65a-4906-4612-88b6-5e056efd2b85.jpeg, entryDate=2026-07-16, deptId=4, createTime=2026-07-15T19:52:48.893463, updateTime=2026-07-15T19:52:48.893463, deptName=null, exprList=[EmpExpr(id=null, empId=45, begin=2026-07-22, end=2026-08-26, company=tuyjhj, job=hjghjghj)])');
INSERT INTO `emp_log` VALUES (4, '2026-07-15 20:03:55', 'Emp(id=46, username=rfg, password=null, name=fgfg, gender=1, phone=18878947895, job=2, salary=1234, image=https://isfangyuan.oss-cn-beijing.aliyuncs.com/2026/07/639cb813-1d2a-48b9-ae54-92ec0e3bf73c.jpg, entryDate=2026-07-14, deptId=3, createTime=2026-07-15T20:03:54.909028400, updateTime=2026-07-15T20:03:54.910051800, deptName=null, exprList=[])');
INSERT INTO `emp_log` VALUES (5, '2026-07-16 10:32:25', 'Emp(id=47, username=dfdg, password=null, name=fgdf, gender=1, phone=12211111111, job=1, salary=1200, image=https://isfangyuan.oss-cn-beijing.aliyuncs.com/2026/07/9a2dd19c-45aa-4633-9370-1e490cbdd911.jpg, entryDate=2026-07-16, deptId=2, createTime=2026-07-16T10:32:24.548527900, updateTime=2026-07-16T10:32:24.548527900, deptName=null, exprList=[EmpExpr(id=null, empId=47, begin=2026-07-09, end=2026-08-19, company=14142, job=4242), EmpExpr(id=null, empId=47, begin=2026-07-23, end=2026-08-27, company=4124, job=245242)])');

-- ----------------------------
-- Table structure for operate_log
-- ----------------------------
DROP TABLE IF EXISTS `operate_log`;
CREATE TABLE `operate_log`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `operate_emp_id` int UNSIGNED NULL DEFAULT NULL COMMENT '操作人ID',
  `operate_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作的类名',
  `method_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '操作的方法名',
  `method_params` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '方法参数',
  `return_value` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '返回值, 存储json格式',
  `cost_time` int NULL DEFAULT NULL COMMENT '方法执行耗时, 单位:ms',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of operate_log
-- ----------------------------
INSERT INTO `operate_log` VALUES (1, 2, '2026-07-21 15:53:14', 'com.lyh.controller.DeptController', 'delete', '[14]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 263);
INSERT INTO `operate_log` VALUES (2, 2, '2026-07-21 15:53:26', 'com.lyh.controller.DeptController', 'insert', '[Dept(id=null, name=兵部, createTime=2026-07-21T15:53:26.432913200, updateTime=2026-07-21T15:53:26.432913200)]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 7);
INSERT INTO `operate_log` VALUES (3, NULL, '2026-07-22 15:12:15', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=songjiang, password=1234656, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":500,\"msg\":\"用户名或密码错误~\",\"data\":null}', 976);
INSERT INTO `operate_log` VALUES (4, NULL, '2026-07-22 15:12:29', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=songjiang, password=1234566, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":500,\"msg\":\"用户名或密码错误~\",\"data\":null}', 4);
INSERT INTO `operate_log` VALUES (5, NULL, '2026-07-22 15:12:49', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=songjiang, password=123456, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":{\"id\":2,\"username\":\"songjiang\",\"name\":\"宋江\",\"token\":\"eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwidXNlcm5hbWUiOiJzb25namlhbmciLCJleHAiOjE3ODQ3NDc1Njh9.8RYPIRUIprsIC7VasN9Sp4NO3Gl_sYX0aIb1cVWp2Y4\"}}', 69);
INSERT INTO `operate_log` VALUES (6, 2, '2026-07-22 15:25:11', 'com.lyh.controller.DeptController', 'delete', '[15]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 10);
INSERT INTO `operate_log` VALUES (7, NULL, '2026-07-25 12:39:53', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=songjiang, password=123456, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":{\"id\":2,\"username\":\"songjiang\",\"name\":\"宋江\",\"token\":\"eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MiwidXNlcm5hbWUiOiJzb25namlhbmciLCJleHAiOjE3ODQ5OTc1OTN9.L0bDeZmktZxIpM6g9Ymp5k7BfUvZ_0YsgvvNDC2Yank\"}}', 961);
INSERT INTO `operate_log` VALUES (8, 2, '2026-07-25 13:00:39', 'com.lyh.controller.ClazzController', 'insert', '[Clazz(id=null, name=javaweb, room=101, beginDate=2026-07-24, endDate=2026-07-31, masterId=5, subject=1, createTime=2026-07-25T13:00:38.248193300, updateTime=2026-07-25T13:00:38.248193300, masterName=null, status=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 654);
INSERT INTO `operate_log` VALUES (9, 2, '2026-07-25 13:06:27', 'com.lyh.controller.ClazzController', 'insert', '[Clazz(id=null, name=JavaScript, room=202, beginDate=2026-07-01, endDate=2026-07-31, masterId=10, subject=2, createTime=null, updateTime=null, masterName=null, status=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 636);
INSERT INTO `operate_log` VALUES (10, 2, '2026-07-25 13:38:19', 'com.lyh.controller.ClazzController', 'update', '[Clazz(id=7, name=C++硬件, room=119, beginDate=2026-07-24, endDate=2026-07-31, masterId=18, subject=6, createTime=null, updateTime=null, masterName=null, status=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 43);
INSERT INTO `operate_log` VALUES (11, 2, '2026-07-25 13:38:31', 'com.lyh.controller.ClazzController', 'update', '[Clazz(id=7, name=C++硬件, room=119, beginDate=2026-07-27, endDate=2026-07-31, masterId=18, subject=6, createTime=null, updateTime=2026-07-25T13:38:19, masterName=null, status=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 18);
INSERT INTO `operate_log` VALUES (12, 2, '2026-07-25 13:38:39', 'com.lyh.controller.ClazzController', 'update', '[Clazz(id=7, name=C++硬件, room=119, beginDate=2026-07-27, endDate=2026-07-31, masterId=18, subject=6, createTime=null, updateTime=2026-07-25T13:38:30, masterName=null, status=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 14);
INSERT INTO `operate_log` VALUES (13, 2, '2026-07-25 14:27:17', 'com.lyh.controller.ClazzController', 'deleteById', '[8]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 631);
INSERT INTO `operate_log` VALUES (14, NULL, '2026-07-27 12:36:36', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=linchong, password=123456, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":{\"id\":10,\"username\":\"linchong\",\"name\":\"林冲\",\"token\":\"eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsInVzZXJuYW1lIjoibGluY2hvbmciLCJleHAiOjE3ODUxNzAxOTZ9.cN2vVD_yEKE246l24B_dJSekTKjLGr2WrHmVB8u3y00\"}}', 1001);
INSERT INTO `operate_log` VALUES (15, 10, '2026-07-27 13:22:09', 'com.lyh.controller.StudentController', 'insert', '[Student(id=null, name=万维网, no=1234567890, gender=1, phone=18878945612, idCard=622621101001011010, isCollege=1, address=甘肃省, degree=6, graduationDate=2026-07-01, clazzId=7, violationCount=null, violationScore=null, createTime=null, updateTime=null, clazzName=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 587);
INSERT INTO `operate_log` VALUES (16, 10, '2026-07-27 13:31:57', 'com.lyh.controller.StudentController', 'update', '[Student(id=19, name=秦婉儿, no=1234567890, gender=2, phone=18878945612, idCard=622621101001011010, isCollege=0, address=甘肃省陇南市, degree=5, graduationDate=2026-07-01, clazzId=7, violationCount=0, violationScore=0, createTime=2026-07-27T13:22:08, updateTime=2026-07-27T13:22:08, clazzName=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 689);
INSERT INTO `operate_log` VALUES (17, 10, '2026-07-27 13:32:25', 'com.lyh.controller.StudentController', 'update', '[Student(id=19, name=秦婉儿, no=1234567890, gender=2, phone=18878945612, idCard=622621101001011010, isCollege=0, address=甘肃省陇南市, degree=5, graduationDate=2026-07-01, clazzId=4, violationCount=0, violationScore=0, createTime=2026-07-27T13:22:08, updateTime=2026-07-27T13:31:56, clazzName=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 9);
INSERT INTO `operate_log` VALUES (18, 10, '2026-07-27 13:50:32', 'com.lyh.controller.StudentController', 'deleteByIds', '[[1, 2, 3]]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 572);
INSERT INTO `operate_log` VALUES (19, 10, '2026-07-27 13:51:31', 'com.lyh.controller.StudentController', 'deleteByIds', '[[13]]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 10);
INSERT INTO `operate_log` VALUES (20, 10, '2026-07-27 14:27:44', 'com.lyh.controller.StudentController', 'addViolation', '[4, 6]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 628);
INSERT INTO `operate_log` VALUES (21, 10, '2026-07-27 14:27:53', 'com.lyh.controller.StudentController', 'addViolation', '[4, 1]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 18);
INSERT INTO `operate_log` VALUES (22, 10, '2026-07-27 14:27:59', 'com.lyh.controller.StudentController', 'addViolation', '[4, 5]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 16);
INSERT INTO `operate_log` VALUES (23, 10, '2026-07-27 14:28:07', 'com.lyh.controller.StudentController', 'addViolation', '[5, 12]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 10);
INSERT INTO `operate_log` VALUES (24, 10, '2026-07-27 14:28:12', 'com.lyh.controller.StudentController', 'addViolation', '[5, 3]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 16);
INSERT INTO `operate_log` VALUES (25, 10, '2026-07-27 15:53:57', 'com.lyh.controller.StudentController', 'update', '[Student(id=19, name=秦婉儿, no=1234567890, gender=2, phone=18878945612, idCard=622621101001011010, isCollege=0, address=甘肃省陇南市, degree=5, graduationDate=2026-07-01, clazzId=7, violationCount=0, violationScore=0, createTime=2026-07-27T13:22:08, updateTime=2026-07-27T13:32:25, clazzName=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":null}', 57);
INSERT INTO `operate_log` VALUES (26, NULL, '2026-08-31 20:14:14', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=lingchong, password=123456, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":500,\"msg\":\"用户名或密码错误~\",\"data\":null}', 1031);
INSERT INTO `operate_log` VALUES (27, NULL, '2026-08-31 20:15:11', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=linchong, password=dsfasdf, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":500,\"msg\":\"用户名或密码错误~\",\"data\":null}', 6);
INSERT INTO `operate_log` VALUES (28, NULL, '2026-08-31 20:15:54', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=linchong, password=1245787, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":500,\"msg\":\"用户名或密码错误~\",\"data\":null}', 4);
INSERT INTO `operate_log` VALUES (29, NULL, '2026-08-31 20:16:41', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=linchong, password=123456, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":{\"id\":10,\"username\":\"linchong\",\"name\":\"林冲\",\"token\":\"eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsInVzZXJuYW1lIjoibGluY2hvbmciLCJleHAiOjE3ODgyMjE4MDB9.qfMZDVIMjKcP5XGu62i9hY7xmWX2nHvqDJJ9TDH2AUU\"}}', 88);
INSERT INTO `operate_log` VALUES (30, NULL, '2026-09-12 11:06:17', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=linchong, password=123456, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":{\"id\":10,\"username\":\"linchong\",\"name\":\"林冲\",\"token\":\"eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsInVzZXJuYW1lIjoibGluY2hvbmciLCJleHAiOjE3ODkyMjU1NzZ9.zGZgdlLO96uEbKiZWE84QKWaFPbWuewRymZlv23fcss\"}}', 948);
INSERT INTO `operate_log` VALUES (31, 10, '2026-09-12 11:08:18', 'com.lyh.controller.UploadController', 'upload', '[org.springframework.web.multipart.support.StandardMultipartHttpServletRequest$StandardMultipartFile@c17d88]', '{\"code\":200,\"msg\":\"success\",\"data\":\"https://isfangyuan.oss-cn-beijing.aliyuncs.com/2026/09/aa32eb8c-4e71-4a90-994a-b13b2bbdc5e3.jpg\"}', 1020);
INSERT INTO `operate_log` VALUES (32, 10, '2026-09-12 11:08:31', 'com.lyh.controller.UploadController', 'upload', '[org.springframework.web.multipart.support.StandardMultipartHttpServletRequest$StandardMultipartFile@267e3991]', '{\"code\":200,\"msg\":\"success\",\"data\":\"https://isfangyuan.oss-cn-beijing.aliyuncs.com/2026/09/bc7a8d3e-ca84-4196-9330-cb37167a3c9a.jpg\"}', 237);
INSERT INTO `operate_log` VALUES (33, NULL, '2026-09-15 18:34:41', 'com.lyh.controller.LoginController', 'login', '[Emp(id=null, username=linchong, password=123456, name=null, gender=null, phone=null, job=null, salary=null, image=null, entryDate=null, deptId=null, createTime=null, updateTime=null, deptName=null, exprList=null)]', '{\"code\":200,\"msg\":\"success\",\"data\":{\"id\":10,\"username\":\"linchong\",\"name\":\"林冲\",\"token\":\"eyJhbGciOiJIUzI1NiJ9.eyJpZCI6MTAsInVzZXJuYW1lIjoibGluY2hvbmciLCJleHAiOjE3ODk1MTE2ODF9.vrc67SP4bPGZq7-MqSI6--kAu8wtTX-RKwx07f14_Lg\"}}', 1111);

-- ----------------------------
-- Table structure for student
-- ----------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '姓名',
  `no` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学号',
  `gender` tinyint UNSIGNED NOT NULL COMMENT '性别, 1: 男, 2: 女',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '手机号',
  `id_card` char(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '身份证号',
  `is_college` tinyint UNSIGNED NOT NULL COMMENT '是否来自于院校, 1:是, 0:否',
  `address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系地址',
  `degree` tinyint UNSIGNED NULL DEFAULT NULL COMMENT '最高学历, 1:初中, 2:高中, 3:大专, 4:本科, 5:硕士, 6:博士',
  `graduation_date` date NULL DEFAULT NULL COMMENT '毕业时间',
  `clazz_id` int UNSIGNED NOT NULL COMMENT '班级ID, 关联班级表ID',
  `violation_count` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '违纪次数',
  `violation_score` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '违纪扣分',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `no`(`no` ASC) USING BTREE,
  UNIQUE INDEX `phone`(`phone` ASC) USING BTREE,
  UNIQUE INDEX `id_card`(`id_card` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of student
-- ----------------------------
INSERT INTO `student` VALUES (4, '萧远山', '2022000004', 1, '18800003211', '110120000300200004', 1, '北京市昌平区建材城西路4号', 3, '2026-07-22', 1, 3, 12, '2026-07-22 14:01:06', '2026-07-27 14:27:58');
INSERT INTO `student` VALUES (5, '阿朱', '2022000005', 2, '18800160002', '110120000300200005', 1, '北京市昌平区建材城西路5号', 4, '2026-07-22', 1, 2, 15, '2026-07-22 14:01:06', '2026-07-27 14:28:11');
INSERT INTO `student` VALUES (6, '阿紫', '2022000006', 2, '18800000034', '110120000300200006', 1, '北京市昌平区建材城西路6号', 4, '2026-07-22', 2, 0, 0, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (7, '游坦之', '2022000007', 1, '18800000067', '110120000300200007', 1, '北京市昌平区建材城西路7号', 4, '2026-07-22', 2, 0, 0, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (8, '康敏', '2022000008', 2, '18800000077', '110120000300200008', 1, '北京市昌平区建材城西路8号', 5, '2026-07-22', 2, 0, 0, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (9, '徐长老', '2022000009', 1, '18800000341', '110120000300200009', 1, '北京市昌平区建材城西路9号', 3, '2026-07-22', 2, 0, 0, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (10, '云中鹤', '2022000010', 1, '18800006571', '110120000300200010', 1, '北京市昌平区建材城西路10号', 2, '2026-07-22', 2, 0, 0, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (11, '钟万仇', '2022000011', 1, '18800000391', '110120000300200011', 1, '北京市昌平区建材城西路11号', 4, '2026-07-22', 1, 0, 0, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (12, '崔百泉', '2022000012', 1, '18800000781', '110120000300200018', 1, '北京市昌平区建材城西路12号', 4, '2026-07-22', 3, 6, 17, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (14, '天山童姥', '2022000014', 2, '18800009201', '110120000300200014', 1, '北京市昌平区建材城西路14号', 4, '2026-07-22', 1, 0, 0, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (15, '刘竹庄', '2022000015', 1, '18800009401', '110120000300200015', 1, '北京市昌平区建材城西路15号', 3, '2026-07-22', 4, 0, 0, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (16, '李春来', '2022000016', 1, '18800008501', '110120000300200016', 1, '北京市昌平区建材城西路16号', 4, '2026-07-22', 4, 0, 0, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (17, '王语嫣', '2022000017', 2, '18800007601', '110120000300200017', 1, '北京市昌平区建材城西路17号', 2, '2026-07-22', 4, 0, 0, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (18, '郑成功', '2024001101', 1, '13309092345', '110110110110110110', 0, '北京市昌平区回龙观街道88号', 5, '2026-07-22', 3, 2, 7, '2026-07-22 14:01:06', '2026-07-22 14:01:06');
INSERT INTO `student` VALUES (19, '秦婉儿', '1234567890', 2, '18878945612', '622621101001011010', 0, '甘肃省陇南市', 5, '2026-07-01', 7, 0, 0, '2026-07-27 13:22:08', '2026-07-27 15:53:56');

SET FOREIGN_KEY_CHECKS = 1;
