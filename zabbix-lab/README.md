# Triển khai hệ thống giám sát mạng tập trung (Zabbix 7.0)

Nhóm lớp 24 MMT: Nguyễn Hoàng Ngọc Duy, Lê Huy Sang.

| Máy | IP | Vai trò | Thư mục |
|---|---|---|---|
| zbx-server | 192.168.207.128 | Zabbix Server, Web UI, Agent 2 | `zbx-server/` |
| zbx-proxy | 192.168.207.129 | Zabbix Proxy (SQLite3, PSK) | `zbx-proxy/` |
| web-node01 | 192.168.207.130 | Nginx, SNMPv3, Agent 2 | `web-node01/` |
| win-node01 | 192.168.207.1 | Máy Windows thật, Agent 2 (PSK) | `win-node01/` |

`zabbix-web/hosts.yaml` là cấu hình host để import vào Zabbix. Sau khi import, điền giá trị cho macro `{$SNMP_AUTH}` và `{$SNMP_PRIV}` trên host web-node01.

## Kịch bản kiểm thử

| Kịch bản | Thao tác | Kết quả mong đợi |
|---|---|---|
| KB1: Tải CPU | `stress --cpu $(nproc) --timeout 600` | CPU tăng, có cảnh báo |
| KB2: Tự phục hồi web | `systemctl stop nginx` | Action chạy `sudo /usr/bin/systemctl start nginx` |
| KB3: Agent Windows | Kiểm tra service và host | Có dữ liệu trên Web UI |
| KB4: Read-Only | Đăng nhập tài khoản chỉ đọc | Xem được, không sửa được |

Script, action, dashboard và phân quyền được tạo trên Web UI, không nằm trong file YAML.

`web-node01` được giám sát qua proxy `zbx-proxy-branch` (chọn *Monitored by: Proxy* trên host sau khi import).

Mật khẩu và file PSK không được đưa lên repo.
