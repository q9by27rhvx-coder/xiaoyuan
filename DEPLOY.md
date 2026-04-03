# 校园管理系统 - 部署指南

## 快速开始

### 方式一：一键部署脚本（推荐）

```bash
# 1. 环境检测
node scripts/check-env.js

# 2. 本地部署
./scripts/deploy.sh -l

# 3. Docker部署
./scripts/deploy.sh -d
```

### 方式二：手动部署

#### 1. 环境要求
- Node.js >= 18
- npm >= 9
- Docker & Docker Compose（可选）

#### 2. 安装依赖
```bash
# 前端
cd xiaoyuan
npm install

# 后端
cd backend
npm install
```

#### 3. 配置环境变量
```bash
cd backend
cp .env.example .env
# 编辑 .env 文件，配置 JWT_SECRET 等敏感信息
```

#### 4. 启动服务
```bash
# 启动后端
cd backend
node index.js

# 启动前端（新终端）
npm run dev
```

## Docker部署

```bash
# 构建并启动所有服务
docker-compose up --build -d

# 查看日志
docker-compose logs -f

# 停止服务
docker-compose down

# 清理数据（谨慎使用）
docker-compose down -v
```

## 数据库管理

### 创建索引
```bash
cd backend
node scripts/create-indexes.js create
```

### 备份数据库
```bash
cd backend
node scripts/backup.js backup
```

### 恢复数据库
```bash
cd backend
node scripts/backup.js restore <backup-file>
```

## 生产环境配置

### 必需的环境变量
```env
# 后端配置
PORT=3000
JWT_SECRET=your-secret-key-min-32-chars-long
ENCRYPTION_KEY=your-encryption-key-32-chars
NODE_ENV=production

# 可选：Redis缓存
REDIS_URL=redis://localhost:6379

# 可选：邮件服务
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=your-email@example.com
SMTP_PASS=your-password
```

### 安全建议
1. 修改默认的 JWT_SECRET 和 ENCRYPTION_KEY
2. 使用 HTTPS
3. 配置防火墙，仅开放必要端口
4. 定期备份数据库
5. 启用审计日志

## 健康检查

```bash
# 后端健康检查
curl http://localhost:3000/health

# 预期响应
{
  "status": "healthy",
  "timestamp": "2024-01-01T00:00:00.000Z",
  "version": "1.0.0",
  "services": {
    "database": "connected",
    "api": "running"
  }
}
```

## 访问地址

- 前端：http://localhost:5173（开发）/ http://localhost（生产）
- 后端API：http://localhost:3000
- 健康检查：http://localhost:3000/health

## 默认账号

- 学生账号：`20230001` / `123456`
- 管理员账号：`admin` / `123456`

## 故障排查

### 端口被占用
```bash
# 查找占用端口的进程
netstat -ano | findstr :3000

# 结束进程
taskkill /PID <PID> /F
```

### 数据库锁定
```bash
# 停止所有Node进程
taskkill /F /IM node.exe

# 删除数据库文件后重启
rm backend/data/database.sqlite
```

### 权限问题（Linux/macOS）
```bash
chmod +x scripts/deploy.sh
chmod +x scripts/check-env.js
```
