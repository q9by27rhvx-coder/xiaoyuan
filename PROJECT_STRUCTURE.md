# 校园综合智慧管理系统 - 源代码结构说明

## 项目概述

本项目为"深圳北理莫斯科大学校园智慧助手AI实战编程大赛"参赛作品。
系统涵盖三大核心模块：
1. **学生时间与任务管理模块**
2. **组织OA与任务流转模块**
3. **学生个人档案中心模块**

支持中文、英文、俄文三语切换，采用 Docker 一键部署。

---

## 技术栈

- **前端**: React 18 + Vite + Tailwind CSS + i18next
- **后端**: Node.js + Express + SQLite3
- **容器化**: Docker + Docker Compose + Nginx
- **安全**: JWT认证 + AES加密 + Helmet安全头

---

## 目录结构

```
xiaoyuan/
├── README.md                   # 项目部署说明文档
├── PROJECT_STRUCTURE.md        # 本文件：源代码结构说明
├── docker-compose.yml          # Docker Compose 配置文件
├── Dockerfile                  # 前端服务 Dockerfile
├── nginx.conf                  # Nginx 配置文件
├── .env.example                # 环境变量模板
├── .gitignore                  # Git 忽略文件配置
├── package.json                # 前端依赖配置
├── vite.config.js              # Vite 构建配置
├── tailwind.config.js          # Tailwind CSS 配置
├── index.html                  # 前端入口 HTML
│
├── src/                        # 前端源代码
│   ├── main.jsx               # React 应用入口
│   ├── App.jsx                # 根组件
│   ├── index.css              # 全局样式
│   ├── i18n.js                # 国际化配置
│   │
│   ├── api/                   # API 接口层
│   │   └── mockApi.js         # 模拟 API 接口
│   │
│   ├── context/               # React Context
│   │   └── AuthContext.jsx    # 认证上下文
│   │
│   ├── layout/                # 布局组件
│   │   └── Layout.jsx         # 主布局组件
│   │
│   ├── locales/               # 多语言文件
│   │   ├── zh.json            # 中文翻译
│   │   ├── en.json            # 英文翻译
│   │   └── ru.json            # 俄文翻译
│   │
│   └── pages/                 # 页面组件
│       ├── Login.jsx          # 登录页面
│       ├── TaskManagement.jsx # 任务管理页面
│       ├── Profile.jsx        # 个人档案页面
│       ├── OAFlow.jsx         # OA任务流转页面
│       ├── AdminDashboard.jsx # 管理员后台
│       └── AIAssistant.jsx    # AI助手页面
│
├── backend/                    # 后端源代码
│   ├── index.js               # 后端主入口
│   ├── db.js                  # 数据库初始化
│   ├── check-db.js            # 数据库检查工具
│   ├── update_db.js           # 数据库升级脚本
│   ├── update_db_phase2.js    # 数据库升级脚本(阶段2)
│   ├── profileRoutes.js       # 个人档案路由
│   ├── package.json           # 后端依赖配置
│   ├── Dockerfile             # 后端服务 Dockerfile
│   │
│   ├── data/                  # 数据目录
│   │   └── database.sqlite    # SQLite 数据库文件
│   │
│   ├── logs/                  # 日志目录
│   │   └── audit.log          # 审计日志
│   │
│   ├── middleware/            # 中间件
│   │   └── security.js        # 安全中间件(限流/XSS/SQL注入防护)
│   │
│   ├── scripts/               # 脚本工具
│   │   ├── backup.js          # 数据库备份脚本
│   │   └── create-indexes.js  # 数据库索引优化脚本
│   │
│   └── services/              # 服务层
│       ├── aiService.js       # AI服务
│       ├── auditService.js    # 审计服务
│       ├── cacheService.js    # 缓存服务
│       ├── dashboardService.js # 仪表盘服务
│       ├── dataSync.js        # 数据同步服务
│       ├── encryptionService.js # 加密服务
│       ├── imageService.js    # 图片处理服务
│       ├── notificationService.js # 通知服务
│       └── workflowService.js # 工作流服务
│
└── scripts/                    # 部署脚本
    ├── deploy.sh              # 一键部署脚本
    └── check-env.js           # 环境检测脚本
```

---

## 前端源代码详细说明

### 1. 入口文件

#### `src/main.jsx`
- React 应用入口
- 渲染根组件 App
- 引入全局样式

#### `src/App.jsx`
- 根组件
- 配置路由（React Router）
- 包裹认证上下文提供者

### 2. 页面组件 (`src/pages/`)

#### `Login.jsx`
- 登录/注册页面
- 支持学生和管理员两种角色登录
- 三语切换支持

#### `TaskManagement.jsx`
- 学生时间与任务管理主页面
- 时间轴视图（日/周/月）
- 课表展示
- 个人计划管理
- 空闲时段标记

#### `Profile.jsx`
- 学生个人档案中心
- 基础信息展示与编辑
- 能力标签管理
- 奖项荣誉管理
- 档案审核状态

#### `OAFlow.jsx`
- 组织OA与任务流转
- 组织信息管理
- 任务创建与审批
- 工作流跟踪

#### `AdminDashboard.jsx`
- 管理员后台
- 全局数据统计
- 组织管理
- 任务协调
- 奖项审核
- 操作日志查看

#### `AIAssistant.jsx`
- AI助手页面
- 智能问答
- 任务建议

### 3. 布局与上下文

#### `src/layout/Layout.jsx`
- 主布局组件
- 导航栏
- 侧边栏
- 语言切换器

#### `src/context/AuthContext.jsx`
- 认证上下文
- 登录状态管理
- Token 管理
- 用户信息存储

### 4. API 层

#### `src/api/mockApi.js`
- 模拟 API 接口
- 数据模拟与延迟
- 本地存储操作

### 5. 国际化

#### `src/i18n.js`
- i18next 配置
- 语言资源加载
- 默认语言设置

#### `src/locales/*.json`
- 中文、英文、俄文翻译文件
- 包含所有界面文本的翻译

---

## 后端源代码详细说明

### 1. 入口文件

#### `backend/index.js`
- Express 应用主入口
- 中间件配置
- 路由注册
- 服务器启动

### 2. 数据库层

#### `backend/db.js`
- SQLite3 数据库连接
- 数据库表结构定义
- 初始数据插入
- 包含以下表：
  - `users` - 用户表
  - `user_profiles` - 用户档案表
  - `timeline_tasks` - 时间轴任务表
  - `org_info` - 组织信息表
  - `oa_flows` - OA任务流转表
  - `user_awards` - 用户奖项表
  - `operation_logs` - 操作日志表
  - `sync_logs` - 同步日志表

### 3. 中间件

#### `backend/middleware/security.js`
- API 限流 (Rate Limiting)
- XSS 攻击防护
- SQL 注入防护
- Helmet 安全头配置

### 4. 服务层 (`backend/services/`)

#### `encryptionService.js`
- AES 加密/解密服务
- 敏感数据加密存储

#### `dataSync.js`
- 数据同步服务
- 适配器模式设计
- 支持对接学校真实 API

#### `workflowService.js`
- 工作流服务
- 任务审批流程管理
- 状态流转控制

#### `auditService.js`
- 审计服务
- 操作日志记录
- 安全事件追踪

#### `notificationService.js`
- 通知服务
- 消息推送
- 邮件通知

#### `cacheService.js`
- 缓存服务
- 热点数据缓存
- 性能优化

#### `imageService.js`
- 图片处理服务
- 图片压缩
- 缩略图生成

#### `dashboardService.js`
- 仪表盘服务
- 统计数据聚合
- 数据可视化支持

#### `aiService.js`
- AI 服务
- 智能推荐
- 自然语言处理

### 5. 脚本工具 (`backend/scripts/`)

#### `backup.js`
- 数据库自动备份
- 定时任务
- 备份文件管理

#### `create-indexes.js`
- 数据库索引优化
- 查询性能提升

### 6. 其他文件

#### `backend/profileRoutes.js`
- 个人档案相关路由
- 档案 CRUD 操作

#### `backend/check-db.js`
- 数据库检查工具
- 表结构验证

#### `backend/update_db.js` / `update_db_phase2.js`
- 数据库升级脚本
- 版本迁移

---

## 配置文件说明

### `docker-compose.yml`
- 定义前端、后端、Nginx 三个服务
- 端口映射配置
- 数据卷挂载
- 环境变量传递

### `Dockerfile` (根目录)
- 前端服务构建
- Nginx 配置
- 静态资源服务

### `backend/Dockerfile`
- 后端服务构建
- Node.js 环境
- 依赖安装

### `.env.example`
- 环境变量模板
- 数据库配置
- JWT 密钥配置
- 端口配置

### `nginx.conf`
- Nginx 反向代理配置
- 前端静态文件服务
- API 请求转发

---

## 部署说明

### 一键部署命令

```bash
# 1. 复制环境变量文件
cp .env.example .env

# 2. 启动所有服务
docker compose up -d
```

### 访问地址

- 前端: http://localhost
- 后端 API: http://localhost:3000

### 默认测试账号

- 学生账号: 2023001 / 123456
- 管理员账号: admin / admin123

---

## 开发说明

### 前端开发

```bash
# 安装依赖
npm install

# 启动开发服务器
npm run dev
```

### 后端开发

```bash
cd backend

# 安装依赖
npm install

# 启动开发服务器
npm run dev
```

---

## 安全特性

1. **API 限流**: 防止暴力请求和 DDoS 攻击
2. **XSS 防护**: 过滤恶意脚本
3. **SQL 注入防护**: 参数化查询
4. **数据加密**: 敏感字段 AES 加密
5. **JWT 认证**: 无状态身份验证
6. **操作审计**: 完整日志记录

---

## 性能优化

1. **数据库索引**: 常用查询字段添加索引
2. **前端懒加载**: 组件按需加载
3. **API 缓存**: 热点数据缓存
4. **图片压缩**: 静态资源优化
5. **Gzip 压缩**: 传输数据压缩

---

## 最后更新

2026年4月2日
