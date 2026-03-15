import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'zhiyuanzheList',
			component: ()=>import('@/views/pages/zhiyuanzhe/list')
		}, {
			path: 'zhiyuanzheDetail',
			component: ()=>import('@/views/pages/zhiyuanzhe/formModel')
		}, {
			path: 'zhiyuanzheAdd',
			component: ()=>import('@/views/pages/zhiyuanzhe/formAdd')
		}
		, {
			path: 'zhiyuanzheCenter',
			component: ()=>import('@/views/pages/zhiyuanzhe/center')
		}
		, {
			path: 'yonghuList',
			component: ()=>import('@/views/pages/yonghu/list')
		}, {
			path: 'yonghuDetail',
			component: ()=>import('@/views/pages/yonghu/formModel')
		}, {
			path: 'yonghuAdd',
			component: ()=>import('@/views/pages/yonghu/formAdd')
		}
		, {
			path: 'yonghuCenter',
			component: ()=>import('@/views/pages/yonghu/center')
		}
		, {
			path: 'chongwulingyangxinxiList',
			component: ()=>import('@/views/pages/chongwulingyangxinxi/list')
		}, {
			path: 'chongwulingyangxinxiDetail',
			component: ()=>import('@/views/pages/chongwulingyangxinxi/formModel')
		}, {
			path: 'chongwulingyangxinxiAdd',
			component: ()=>import('@/views/pages/chongwulingyangxinxi/formAdd')
		}
        , {
            path: 'storeupList',
            component: ()=>import('@/views/pages/storeup/list')
        }
		, {
			path: 'chongwulingyangList',
			component: ()=>import('@/views/pages/chongwulingyang/list')
		}, {
			path: 'chongwulingyangDetail',
			component: ()=>import('@/views/pages/chongwulingyang/formModel')
		}, {
			path: 'chongwulingyangAdd',
			component: ()=>import('@/views/pages/chongwulingyang/formAdd')
		}
		, {
			path: 'gonggaoList',
			component: ()=>import('@/views/pages/gonggao/list')
		}, {
			path: 'gonggaoDetail',
			component: ()=>import('@/views/pages/gonggao/formModel')
		}, {
			path: 'gonggaoAdd',
			component: ()=>import('@/views/pages/gonggao/formAdd')
		}
		, {
			path: 'chongwufenleiList',
			component: ()=>import('@/views/pages/chongwufenlei/list')
		}, {
			path: 'chongwufenleiDetail',
			component: ()=>import('@/views/pages/chongwufenlei/formModel')
		}, {
			path: 'chongwufenleiAdd',
			component: ()=>import('@/views/pages/chongwufenlei/formAdd')
		}
		, {
			path: 'syslogList',
			component: ()=>import('@/views/pages/syslog/list')
		}, {
			path: 'syslogDetail',
			component: ()=>import('@/views/pages/syslog/formModel')
		}, {
			path: 'syslogAdd',
			component: ()=>import('@/views/pages/syslog/formAdd')
		}
		, {
			path: 'chongwujiuzhuxinxiList',
			component: ()=>import('@/views/pages/chongwujiuzhuxinxi/list')
		}, {
			path: 'chongwujiuzhuxinxiDetail',
			component: ()=>import('@/views/pages/chongwujiuzhuxinxi/formModel')
		}, {
			path: 'chongwujiuzhuxinxiAdd',
			component: ()=>import('@/views/pages/chongwujiuzhuxinxi/formAdd')
		}
		, {
			path: 'jiuzhurenlingList',
			component: ()=>import('@/views/pages/jiuzhurenling/list')
		}, {
			path: 'jiuzhurenlingDetail',
			component: ()=>import('@/views/pages/jiuzhurenling/formModel')
		}, {
			path: 'jiuzhurenlingAdd',
			component: ()=>import('@/views/pages/jiuzhurenling/formAdd')
		}
		, {
			path: 'jiuzhufankuiList',
			component: ()=>import('@/views/pages/jiuzhufankui/list')
		}, {
			path: 'jiuzhufankuiDetail',
			component: ()=>import('@/views/pages/jiuzhufankui/formModel')
		}, {
			path: 'jiuzhufankuiAdd',
			component: ()=>import('@/views/pages/jiuzhufankui/formAdd')
		}
        , {
            path: 'forumList',
            component: ()=>import('@/views/pages/forum/list')
        }
        , {
            path: 'forumDetail',
            component: () => import('../views/pages/forum/detail')
        }
		, {
			path: 'forumTypeList',
			component: ()=>import('@/views/pages/forumType/list')
		}, {
			path: 'forumTypeDetail',
			component: ()=>import('@/views/pages/forumType/formModel')
		}, {
			path: 'forumTypeAdd',
			component: ()=>import('@/views/pages/forumType/formAdd')
		}
		, {
			path: 'forumReportList',
			component: ()=>import('@/views/pages/forumReport/list')
		}, {
			path: 'forumReportDetail',
			component: ()=>import('@/views/pages/forumReport/formModel')
		}, {
			path: 'forumReportAdd',
			component: ()=>import('@/views/pages/forumReport/formAdd')
		}
		, {
			path: 'fuwuzhongxinList',
			component: ()=>import('@/views/pages/fuwuzhongxin/list')
		}, {
			path: 'fuwuzhongxinDetail',
			component: ()=>import('@/views/pages/fuwuzhongxin/formModel')
		}, {
			path: 'fuwuzhongxinAdd',
			component: ()=>import('@/views/pages/fuwuzhongxin/formAdd')
		}
		]
	},
	{
		path: '/login',
		component: ()=>import('../views/pages/login.vue')
	}
	,{
		path: '/zhiyuanzheRegister',
		component: ()=>import('@/views/pages/zhiyuanzhe/register')
	}
	,{
		path: '/yonghuRegister',
		component: ()=>import('@/views/pages/yonghu/register')
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})
// 全局后置钩子，路由跳转后执行
router.afterEach(() => {
    // 滚动到顶部
    window.scrollTo(0, 0)
})

export default router
