# Employee Management System

A web-based employee management system built with PHP and MySQL, supporting role-based access control, leave management, payroll reporting, and GDPR-compliant contract termination.

## Tech Stack

- **Backend:** PHP (MySQLi, prepared statements)
- **Database:** MySQL
- **Frontend:** HTML, CSS, JavaScript (jQuery + AJAX)

## Database Design

The schema is normalized to **Third Normal Form (3NF)**. Six tables:

| Table | Description |
|-------|-------------|
| `employees` | Core employee records |
| `position` | Position and department lookup (normalized out of employees) |
| `emergency` | Emergency contacts (weak entity, linked to employees) |
| `leave` | Leave applications and approval status |
| `payroll` | Salary, bonuses, deductions per pay period |
| `terminated` | Terminated employee records (GDPR: 3-year retention) |

## Features

| # | Feature | Access |
|---|---------|--------|
| 1 | Employee directory with real-time keyword search | Executive only |
| 2 | Add new employee / update position and salary | Executive only |
| 3 | Approve or reject leave applications | Executive only |
| 4 | Payroll report with filters, CSV and PDF export | Executive only |
| 5 | Query employees with birthdays this month | Executive only |
| 6 | Terminate employee contract (GDPR compliant) | Executive only |

> Regular employees can log in to submit leave requests via their own portal.

## File Structure

```
├── config.php                 # Database connection (configure credentials here)
├── index.php                  # Login page (role-based routing)
├── employee_management.php    # Executive dashboard / navigation
├── employee_page.php          # Employee self-service: apply for leave
├── search_employee.php        # Feature 1: employee directory
├── manage_employee.php        # Feature 2: add employee
├── update_employee.php        # Feature 2: update position & salary
├── leave_management.php       # Feature 3: approve/reject leave
├── salary_report.php          # Feature 4: payroll report & export
├── birthday_query.php         # Feature 5: birthday query
├── terminated_contracts.php   # Feature 6: terminate contract
├── terminated_history.php     # Feature 6: termination history
├── api/
│   ├── fetch_employees.php    # AJAX: employee card data
│   └── fetch_employee_details.php  # AJAX: individual employee details
└── sql/
    └── schema.sql             # Database schema (CREATE TABLE statements)
```

## Setup

1. **Requirements:** PHP 7.4+, MySQL 5.7+, a local server (XAMPP / WAMP / UniServerZ)

2. **Database:** Create a database named `employee_management_system` and import `sql/schema.sql`

3. **Credentials:** Edit `config.php` with your database details:
   ```php
   $username = "your_db_user";
   $password = "your_db_password";
   ```

4. Place the project folder in your web server's root directory (`htdocs` / `www`) and open `http://localhost/<folder-name>/` in a browser (e.g. `http://localhost/employee-management-system/`).

## Login

Only employees with executive positions (CEO, COO, CFO, CTO, CMO, PA) can access the management dashboard. All other employees are redirected to the employee self-service portal.

---

---

# 员工管理系统

基于 PHP 和 MySQL 开发的 Web 员工管理系统，支持基于角色的访问控制、请假管理、薪资报告以及符合 GDPR 的员工离职处理。

## 技术栈

- **后端：** PHP（MySQLi，预处理语句）
- **数据库：** MySQL
- **前端：** HTML、CSS、JavaScript（jQuery + AJAX）

## 数据库设计

数据库模式满足**第三范式（3NF）**，共六张表：

| 表名 | 说明 |
|------|------|
| `employees` | 员工核心信息 |
| `position` | 职位与部门查找表（从 employees 中拆分以满足 3NF） |
| `emergency` | 紧急联系人（弱实体，通过主键关联 employees） |
| `leave` | 请假申请及审批状态 |
| `payroll` | 各薪资周期的工资、奖金及扣款记录 |
| `terminated` | 已离职员工记录（GDPR 合规：仅保留 3 年） |

## 功能列表

| 编号 | 功能 | 权限 |
|------|------|------|
| 1 | 员工通讯录，支持关键字实时搜索 | 仅管理层 |
| 2 | 新增员工 / 更新职位和薪资 | 仅管理层 |
| 3 | 审批或拒绝员工请假申请 | 仅管理层 |
| 4 | 薪资报告，支持筛选及导出 CSV / PDF | 仅管理层 |
| 5 | 查询本月生日员工 | 仅管理层 |
| 6 | 办理员工离职（GDPR 合规） | 仅管理层 |

> 普通员工可登录自助门户提交请假申请。

## 文件结构

```
├── config.php                 # 数据库连接配置（在此填写凭据）
├── index.php                  # 登录页（根据角色跳转）
├── employee_management.php    # 管理层主页 / 导航
├── employee_page.php          # 员工自助：申请请假
├── search_employee.php        # 功能1：员工通讯录
├── manage_employee.php        # 功能2：新增员工
├── update_employee.php        # 功能2：更新职位与薪资
├── leave_management.php       # 功能3：请假审批
├── salary_report.php          # 功能4：薪资报告与导出
├── birthday_query.php         # 功能5：生日查询
├── terminated_contracts.php   # 功能6：办理离职
├── terminated_history.php     # 功能6：离职记录历史
├── api/
│   ├── fetch_employees.php    # AJAX：员工卡片数据
│   └── fetch_employee_details.php  # AJAX：员工详细信息
└── sql/
    └── schema.sql             # 数据库建表语句
```

## 本地部署

1. **环境要求：** PHP 7.4+、MySQL 5.7+，本地服务器（XAMPP / WAMP / UniServerZ）

2. **数据库：** 新建名为 `employee_management_system` 的数据库，导入 `sql/schema.sql`

3. **数据库配置：** 修改 `config.php` 中的连接信息：
   ```php
   $username = "your_db_user";
   $password = "your_db_password";
   ```

4. 将项目文件夹放入服务器根目录（`htdocs` / `www`），在浏览器中打开 `http://localhost/<文件夹名>/`（例如 `http://localhost/employee-management-system/`）

## 登录说明

只有管理层职位（CEO、COO、CFO、CTO、CMO、PA）的员工才能访问管理系统后台，其他员工登录后跳转到自助门户。
