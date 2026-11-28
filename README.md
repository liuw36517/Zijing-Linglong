# 紫荆玲珑小说

面向 Android 手机的中文个人小说书架与阅读器，采用 HTML/CSS/JavaScript、GitHub Pages、IndexedDB、本地优先设计。只支持用户有权访问的作品与书目元数据；不托管、抓取或分发未经授权的小说全文。

## 当前功能

- 自适应中文界面、底部悬浮导航、浅色/夜间模式。
- 手机本地导入 TXT、EPUB、PDF；支持多文件导入，文件保存在浏览器 IndexedDB。
- TXT 阅读、EPUB.js 阅读、浏览器内置 PDF 阅读；本地阅读进度、TXT 书签、字体与阅读背景设置。
- 本机书架、分类、收藏、在读筛选、阅读进度重置、元数据备份导出。
- 通过 Open Library Search API 搜索公开书目元数据；地区筛选依据语种/主题近似推断，不是权威国别归属。发现结果不包含正文，也不承诺可免费阅读。
- 对有权访问且允许跨域读取的普通网页，可尝试网址导入；不绕过 CORS、登录、付费墙、DRM 或访问控制。
- PWA 安装信息与静态资源离线缓存。EPUB.js、Supabase JS、Google Fonts 等外部依赖需联网加载；本地 TXT 可离线阅读。
- 可选 Supabase 云端目录与管理员元数据后台。管理员通过 Supabase Auth 登录，RLS 授权；静态站点只使用公开 anon key，不得配置 service_role key。数据库只保存书目元数据，不保存正文。

## GitHub Pages 部署（手机浏览器）

1. 在 GitHub 中打开 `liuw36517/Zijing-Linglong` 仓库，确认默认分支为 `main`。
2. 通过 GitHub 网页端上传/提交项目文件，或在手机浏览器中打开 GitHub Codespaces 后克隆该仓库。
3. 本仓库包含 `.github/workflows/pages.yml`。进入 **Settings → Pages**，将 Build and deployment 的 Source 选为 **GitHub Actions**。
4. 推送到 `main` 后，在 **Actions** 查看 `Deploy to GitHub Pages` 工作流成功状态；网站地址通常为 `https://liuw36517.github.io/Zijing-Linglong/`。
5. 用 Android Chrome 打开网站。若需安装，在浏览器菜单选择“添加到主屏幕”。浏览器本地数据只属于当前浏览器配置；卸载/清理站点数据可能删除本机书架。请定期下载元数据备份，原书文件需要自行保存。

## 配置 Supabase（可选）

1. 创建自己的 Supabase 项目。
2. 在 SQL Editor 执行 [`supabase/schema.sql`](supabase/schema.sql)。
3. 让管理员账户通过 Supabase Auth 注册/登录；由项目所有者在 SQL Editor 把 Auth UUID 加入 `public.admin_users`（schema 文件末尾有 SQL 注释示例）。
4. 打开网站 **我的 → 管理员后台**，填写 Project URL 与公开 anon key，登录后管理目录元数据。
5. 检查 Auth 邮箱验证与密码策略。勿把 service_role key、数据库密码或未授权正文写入前端或公开仓库。管理员 UID 仅能由项目所有者通过 SQL 授权；RLS 拒绝普通用户写入。

## Android 文件格式说明

- TXT 在浏览器中本地解析，可离线阅读。
- EPUB 依赖公开 CDN 上的 EPUB.js，首次加载或浏览器缓存失效时需联网。
- PDF 通过 Android 浏览器内置 PDF 查看器渲染；不同 Android 浏览器功能可能有差异。
- 由于 Android 浏览器安全限制，网页不能任意把原书文件下载回手机存储。请在浏览器中选择文件导入，或使用浏览器/系统提供的文件另存功能。

## 测试与边界

上线前检查 `index.html`、`src/app.js`、`styles/app.css`、manifest 和服务工作线程是否由 Pages 正确提供。项目没有预置小说正文或未经授权资源。该应用是单页静态网站，不是具备服务器端密钥/后台任务的全栈服务。云端目录须由站点所有者自行配置 Supabase。
