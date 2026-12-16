# SSM Product Management

一个基于 SSM（Spring、Spring MVC、MyBatis）的商品信息管理课程练习项目，用于熟悉 Java Web 分层开发、MyBatis XML 映射以及 MySQL 基础 CRUD 操作。

> 项目定位：课程练习 / 基础实践，不是生产级商品管理平台。

## 技术栈

- Java
- Spring 6、Spring MVC
- MyBatis、MyBatis-Spring
- MySQL 8
- Maven（WAR 项目构建）
- JSP、JSTL

## 已实现功能

- 商品列表查询
- 根据商品 ID 查询商品
- 新增商品
- 编辑商品信息
- 删除商品
- 新增时未填写上架时间则使用当前系统时间

## 项目结构

```text
ssm-product-management/
├── src/
│   └── main/
│       ├── java/cn/edu/ncjs/
│       │   ├── controller/       # Spring MVC 控制器
│       │   ├── domain/           # 商品实体
│       │   ├── mapper/           # MyBatis Mapper 接口
│       │   └── service/          # 业务接口及实现
│       ├── resources/
│       │   ├── cn/edu/ncjs/mapper/ # MyBatis XML 映射文件
│       │   ├── product.sql        # 数据库初始化脚本
│       │   ├── spring.xml         # Spring 与 MyBatis 配置
│       │   ├── spring-mvc.xml     # Spring MVC 配置
│       │   └── jdbc.properties.example
│       └── webapp/                # JSP 页面及 web.xml
├── .gitignore
├── pom.xml
└── README.md
```

## 本地运行准备

1. 安装 JDK、Maven、MySQL，以及兼容 Jakarta Servlet 6.0 的 Servlet 容器（例如 Tomcat 10.1+）。
2. 在 MySQL 客户端执行 `src/main/resources/product.sql`，创建 `ssm_product_demo` 数据库及示例商品表。
3. 将 `src/main/resources/jdbc.properties.example` 复制为同目录下的 `jdbc.properties`，填写本机数据库用户名和密码。`jdbc.properties` 已加入 `.gitignore`，不要提交真实凭据。
4. 在项目根目录执行 `mvn clean package`，生成 WAR 包。
5. 将 `target/helloweb_ssm.war` 部署到兼容的 Tomcat，再通过浏览器访问应用首页，并进入商品管理页面。

## 数据库说明

初始化脚本会执行 `DROP TABLE IF EXISTS product`，重新运行前请确认该数据库中的同名表数据可以被删除。请勿在包含重要数据的数据库中直接执行。

## 说明与限制

- 本项目主要用于练习 SSM 分层结构和基础 CRUD，未实现登录认证、角色权限、分页、复杂查询等功能。
- 数据库连接配置使用本地 `jdbc.properties`；公开仓库只提供示例文件。
- 当前环境未在本次整理过程中完成 Maven 构建或 Tomcat 部署验证。首次运行如遇到依赖或容器兼容问题，需要结合本机 JDK、Tomcat 和 Maven 环境进一步排查。

## 部分展示
<img width="938" height="586" alt="image" src="https://github.com/user-attachments/assets/326f39b8-d3aa-40d9-9ebb-473045a1289a" />
<img width="1086" height="503" alt="image" src="https://github.com/user-attachments/assets/8d3a4d5d-b9d1-45ad-99ba-f5e7c70c98ea" />
<img width="972" height="613" alt="image" src="https://github.com/user-attachments/assets/cf5bc9dc-7275-4e8c-af9c-c1198e8c0e19" />



