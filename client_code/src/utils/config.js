const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '宠物领养信息',
					icon: 'icon-common44',
					child:[
						{
							name:'宠物领养信息',
                            url:'/index/chongwulingyangxinxiList'

						},
					]
				},

				{
					name: '宠物救助信息',
					icon: 'icon-common45',
					child:[
						{
							name:'宠物救助信息',
                            url:'/index/chongwujiuzhuxinxiList'

						},
					]
				},

				{
					name: '论坛交流',
					icon: '',
					child:[
						{
							name:'社区',
                            url:'/index/forumList'

						},
					]
				},

			]
        }
    },
    getProjectName(){
        return {
            projectName: `基于Django的宠物领养救助系统的设计和实现`
        } 
    }
}
export default config
