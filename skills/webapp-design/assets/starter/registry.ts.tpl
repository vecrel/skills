// Module dependencies are relative to the same source directory.
export const registry=[
 {file:'surface-controls',names:['Button','IconButton','SegmentedControl'],needs:[],guide:'按钮与单选分段。图标按钮需要 aria-label，方向键可移动选中项。',example:'<Button variant="primary" onClick={save}>保存</Button>'},
 {file:'identity',names:['EntityLabel','StatusBadge'],needs:[],guide:'实体标识与状态分别着色。图标仅用于辅助识别，保留可读名称。',example:'<StatusBadge tone="success">正常</StatusBadge>'},
 {file:'fields',names:['Input','Select','Switch','Tooltip'],needs:[],guide:'为输入框绑定 label。弹层在局部主题内使用时同步设置 SurfaceTheme。',example:'<Switch label="自动更新" checked={live} onCheckedChange={setLive}/>'},
 {file:'date-picker',names:['DatePicker'],needs:['fields'],guide:'日、月、年分别使用 YYYY-MM-DD、YYYY-MM、YYYY。方向键移动，回车提交，Esc 取消。',example:'<DatePicker label="账期" precision="month" value={month} onValueChange={setMonth}/>'},
 {file:'overlays',names:['Dialog','Drawer','Popover','Toast'],needs:['fields','surface-controls'],guide:'trigger 接收可转发 ref 的控件。可用 open 受控显示。Toast 使用稳定的 onDismiss 回调。',example:'<Dialog title="确认" trigger={<Button>详情</Button>}>设置已保存</Dialog>'},
 {file:'data-table',names:['DataTable','Pagination'],needs:['surface-controls'],guide:'以不可变 ID 作为 rowKey。调用方处理排序和切页，页码从 1 开始。为数值列预留宽度。',example:'<DataTable label="服务" rows={rows} columns={columns} rowKey={row=>row.id}/>'},
 {file:'shell',names:['AppShell','Sidebar','Header'],needs:['fields','surface-controls','overlays'],guide:'items 由 id、name 和 icon 组成。传递 storageKey 保存桌面折叠偏好，手机导航独立开合。',example:'<AppShell brand="Demo" items={items} active={route} onSelect={go}>{page}</AppShell>'},
 {file:'charts',names:['Chart','Sparkline','MetricCard'],needs:[],guide:'按时间升序提供毫秒时间戳与数值。null 表示缺失。maxGap 指定相邻样本的最大间隔，单位为毫秒。',example:'<Chart label="请求" points={points} unit=" req/s" maxGap={1500}/>'},
]
