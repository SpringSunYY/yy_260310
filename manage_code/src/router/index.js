import {
	createRouter,
	createWebHashHistory
} from 'vue-router'
import login from '@/views/login.vue'
import index from '@/views/index.vue'
import HomeView from '@/views/HomeView.vue'
export const routes = [{
		path: '/login',
		name: 'login',
        meta: { title: '登录' },
		component: login
	},{
		path: '/',
		name: '首页',
        meta: { title: '首页' },
		component: index,
		children: [{
			path: '/',
			name: 'home',
			component: HomeView,
			meta: {
				affix: true,
                title: '首页'
			}
		}, {
			path: '/updatepassword',
			name: 'updatepassword',
            meta: { title: '修改密码' },
			component: () => import('../views/updatepassword.vue')
		}

		,{
			path: '/usersCenter',
			name: 'usersCenter',
            meta: { title: '管理员个人中心' },
			component: ()=>import('@/views/users/center')
		}
		,{
			path: '/chongwulingyangxinxi',
			name: 'chongwulingyangxinxi',
            meta: { title: '宠物领养信息' },
			component: ()=>import('@/views/chongwulingyangxinxi/list')
		}
		,{
			path: '/forumReport',
			name: 'forumReport',
            meta: { title: '论坛举报' },
			component: ()=>import('@/views/forumReport/list')
		}
		,{
			path: '/forumType',
			name: 'forumType',
            meta: { title: '论坛类型' },
			component: ()=>import('@/views/forumType/list')
		}
		,{
			path: '/jiuzhufankui',
			name: 'jiuzhufankui',
            meta: { title: '救助反馈' },
			component: ()=>import('@/views/jiuzhufankui/list')
		}
		,{
			path: '/fuwuzhongxin',
			name: 'fuwuzhongxin',
            meta: { title: '服务中心' },
			component: ()=>import('@/views/fuwuzhongxin/list')
		}
		,{
			path: '/syslog',
			name: 'syslog',
            meta: { title: '操作日志' },
			component: ()=>import('@/views/syslog/list')
		}
		,{
			path: '/storeup',
			name: 'storeup',
            meta: { title: '我的收藏' },
			component: ()=>import('@/views/storeup/list')
		}
        ,{
            path: '/menu',
            name: 'menu',
            meta: { title: '菜单权限管理' },
            component: ()=>import('@/views/menu_manage/list')
        }
		,{
			path: '/users',
			name: 'users',
            meta: { title: '管理员' },
			component: ()=>import('@/views/users/list')
		}
		,{
			path: '/chongwufenlei',
			name: 'chongwufenlei',
            meta: { title: '宠物分类' },
			component: ()=>import('@/views/chongwufenlei/list')
		}
		,{
			path: '/forum',
			name: 'forum',
            meta: { title: '社区' },
			component: ()=>import('@/views/forum/list')
		}
		,{
			path: '/chongwulingyang',
			name: 'chongwulingyang',
            meta: { title: '宠物领养' },
			component: ()=>import('@/views/chongwulingyang/list')
		}
		,{
			path: '/yonghu',
			name: 'yonghu',
            meta: { title: '用户' },
			component: ()=>import('@/views/yonghu/list')
		}
		,{
			path: '/chongwujiuzhuxinxi',
			name: 'chongwujiuzhuxinxi',
            meta: { title: '宠物救助信息' },
			component: ()=>import('@/views/chongwujiuzhuxinxi/list')
		}
		,{
			path: '/jiuzhurenling',
			name: 'jiuzhurenling',
            meta: { title: '救助认领' },
			component: ()=>import('@/views/jiuzhurenling/list')
		}
		,{
			path: '/config',
			name: 'config',
            meta: { title: '轮播图' },
			component: ()=>import('@/views/config/list')
		}
		,{
			path: '/gonggao',
			name: 'gonggao',
            meta: { title: '公告' },
			component: ()=>import('@/views/gonggao/list')
		}
		,{
			path: '/zhiyuanzhe',
			name: 'zhiyuanzhe',
            meta: { title: '志愿者' },
			component: ()=>import('@/views/zhiyuanzhe/list')
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
