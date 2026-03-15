<template>
    <div class="list-page">
        <div class="breadcrumb-wrapper" style="width: 100%;">
            <div class="back_view" v-if="centerType">
                <el-button class="back_btn" @click="backClick">返回</el-button>
            </div>
            <div class="bread_view">
                <el-breadcrumb separator="Ξ" class="breadcrumb">
                    <el-breadcrumb-item class="first_breadcrumb" :to="{ path: '/' }">首页</el-breadcrumb-item>
                    <el-breadcrumb-item class="second_breadcrumb" v-for="(item,index) in breadList" :key="index">{{item.name}}</el-breadcrumb-item>
                </el-breadcrumb>
            </div>
        </div>
		<div class="list_search">
			<div class="search_view">
				<div class="search_label">
					宠物名称：
				</div>
				<div class="search_box">
					<el-input class="search_inp" v-model="searchQuery.chongwumingcheng" placeholder="宠物名称"
						clearable>
					</el-input>
				</div>
			</div>
			<div class="search_btn_view">
				<el-button class="search_btn" @click="searchClick">搜索</el-button>
				<el-button class="add_btn" v-if="btnAuth('chongwujiuzhuxinxi','新增')" @click="addClick">新增</el-button>
			</div>
            <div class="selects-box">
                <div class="select-options-box">
                    <div class="label">宠物分类：</div>
                    <div class="options">
                        <div class="option" @click="searchQuery.chongwufenlei='';searchClick()" :class="{active:!searchQuery.chongwufenlei}" style="cursor: pointer">全部</div>
                        <div class="option" v-for="item in chongwufenleiLists" @click="searchQuery.chongwufenlei=item;searchClick()" :class="{active:searchQuery.chongwufenlei==item}" style="cursor: pointer">{{item}}</div>
                    </div>
                </div>
                <div class="select-options-box">
                    <div class="label">宠物性别：</div>
                    <div class="options">
                        <div class="option" @click="searchQuery.chongwuxingbie='';searchClick()" :class="{active:!searchQuery.chongwuxingbie}" style="cursor: pointer">全部</div>
                        <div class="option" v-for="item in chongwuxingbieLists" @click="searchQuery.chongwuxingbie=item;searchClick()" :class="{active:searchQuery.chongwuxingbie==item}" style="cursor: pointer">{{item}}</div>
                    </div>
                </div>
                <div class="select-options-box">
                    <div class="label">救助状态：</div>
                    <div class="options">
                        <div class="option" @click="searchQuery.jiuzhuzhuangtai='';searchClick()" :class="{active:!searchQuery.jiuzhuzhuangtai}" style="cursor: pointer">全部</div>
                        <div class="option" v-for="item in jiuzhuzhuangtaiLists" @click="searchQuery.jiuzhuzhuangtai=item;searchClick()" :class="{active:searchQuery.jiuzhuzhuangtai==item}" style="cursor: pointer">{{item}}</div>
                    </div>
                </div>
            </div>
		</div>

		<div class="category_view">
			<div class="category" :class="categoryIndex==-1?'categoryActive':''" @click="categoryClick(-1)">全部
			</div>
			<div class="category" :class="categoryIndex==index?'categoryActive':''"
				v-for="(item,index) in categoryList" :key="index" @click="categoryClick(index)">{{item}}</div>
		</div>


                <div class="data_view">
<div class="item" v-for="(item,index) in list" @click.stop="detailClick(item.id)">
  
      <div class="img_box">
        
        <img :src="item.imgUrls[0]" @click.stop="preViewClick(item.imgUrls[0])">
      </div>
  
  <div class="content">
                            <div class="data_title">
                                <span>
                                    {{item.chongwumingcheng}}
                                </span>
                            </div>
                            <div class="data_title">
                                <span>
                                    {{item.chongwupinzhong}}
                                </span>
                            </div>
                            <div class="data_title">
                                <span>
                                    {{item.chongwuxingbie}}
                                </span>
                            </div>
                            <div class="data_title">
                                <span>
                                    {{item.jiuzhuzhuangtai}}
                                </span>
                            </div>


    <div class="count-row">



    </div>
  </div>
</div>
                </div>

				<el-pagination
					background
					:layout="layouts.join(',')"
					:total="total"
					:page-size="listQuery.limit"
                    v-model:current-page="listQuery.page"
					prev-text="<"
					next-text=">"
					:hide-on-single-page="false"
					@size-change="sizeChange"
					@current-change="currentChange"/>


    </div>

    <el-dialog v-model="preViewVisible" :title="'查看大图'" width="40%" destroy-on-close>
        <div style="text-align:center">
            <img :src="preViewUrl" style="max-width: 100%;" alt="">
        </div>
    </el-dialog>
</template>

<script setup>
	import {
		ref,
		getCurrentInstance,
		nextTick,
        computed,
        inject,
	} from 'vue';
    const moment = window.moment
	import {
		useRoute,
		useRouter
	} from 'vue-router';
    import {
        useStore
    } from 'vuex';
    const store = useStore()
    const user = computed(()=>store.getters['user/session'])
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const router = useRouter()
	const route = useRoute()
    const baseUrl = ref(context.$config.url)
	//基础信息
	const tableName = 'chongwujiuzhuxinxi'
	const formName = '宠物救助信息'
	//基础信息
	const breadList = ref([{
		name: formName
	}])
	const list = ref([])
	const listQuery = ref({
		page: 1,
		limit: 10
	})
	const total = ref(0)
	const listLoading = ref(false)
	//权限验证
	const btnAuth = (e,a)=>{
		if(centerType.value){
			return context?.$toolUtil.isBackAuth(e,a)
		}else{
			return context?.$toolUtil.isAuth(e,a)
		}
	}
	const addClick = () => {
		router.push('/index/chongwujiuzhuxinxiAdd')
	}
	//判断是否从个人中心跳转
	const centerType = ref(false)
	//返回
	const backClick = () => {
		router.push(`/index/${context?.$toolUtil.storageGet('frontSessionTable')}Center`)
	}
	//搜索
	const searchQuery = ref({})
	//下拉列表
	const chongwufenleiLists = ref([])
	const getchongwufenleiLists = () => {
		context?.$http({
			url: 'option/chongwufenlei/chongwufenlei',
			method:'get',
		}).then(res=>{
			chongwufenleiLists.value = res.data.data
		})
	}
	const chongwuxingbieLists = ref([])
	const getchongwuxingbieLists = () => {
		chongwuxingbieLists.value = '公,母'.split(',')
	}
	getchongwuxingbieLists()
	const jiuzhuzhuangtaiLists = ref([])
	const getjiuzhuzhuangtaiLists = () => {
		jiuzhuzhuangtaiLists.value = '处理中,已救助,未救助'.split(',')
	}
	getjiuzhuzhuangtaiLists()
	const searchClick = async() => {
		listQuery.value.page = 1
		getList()
	}
	//分页
	const layouts = ref(["total","prev","pager","next","sizes"])
	const sizeChange = (size) => {
		listQuery.value.limit = size
		getList()
	}
	const currentChange = (page) => {
		listQuery.value.page = page
		getList()
	}
	//分页
	//列表
	const getList = (obj) => {
		listLoading.value = true
		let params = JSON.parse(JSON.stringify(listQuery.value))
		if (categoryIndex.value != -1) {
			params.chongwufenlei = categoryList.value[categoryIndex.value]
		}
		if(searchQuery.value.chongwumingcheng&&searchQuery.value.chongwumingcheng!=''){
			params.chongwumingcheng = '%' + searchQuery.value.chongwumingcheng + '%'
		}
		if(searchQuery.value.chongwufenlei&&searchQuery.value.chongwufenlei!=''){
			params.chongwufenlei = searchQuery.value.chongwufenlei
		}
		if(searchQuery.value.chongwuxingbie&&searchQuery.value.chongwuxingbie!=''){
			params.chongwuxingbie = searchQuery.value.chongwuxingbie
		}
		if(searchQuery.value.jiuzhuzhuangtai&&searchQuery.value.jiuzhuzhuangtai!=''){
			params.jiuzhuzhuangtai = searchQuery.value.jiuzhuzhuangtai
		}
		context?.$http({
			url: `${tableName}/${centerType.value?'page':'list'}`,
			method: 'get',
			params: params
		}).then(res => {
			listLoading.value = false
			list.value = res.data.data.list
			total.value = Number(res.data.data.total)
            list.value.forEach(item=>{
                if(item.xianchangzhaopian!=null){
                    item.imgUrls = item.xianchangzhaopian.split(',').map(url=> {
                        if(url && url.substr(0,4)=='http'){
                            return url
                        }else{
                            return baseUrl.value + url
                        }
                    })
                }else{
                    item.imgUrls = []
                }
            })
		})
	}
	//分类
	const categoryList = ref([])
	const categoryIndex = ref(-1)
	const getCategoryList = () => {
		context?.$http({
			url: 'option/chongwufenlei/chongwufenlei',
			method: 'get',
		}).then(res => {
			categoryList.value = res.data.data
		})
	}
	const categoryClick = (index) => {
		listQuery.value.page = 1
		categoryIndex.value = index
		getList()
	}
	const detailClick = (id) => {
		router.push(`${tableName}Detail?id=` + id + (centerType.value?'&&centerType=1':''))
	}
	//下载文件
	const download = (file) =>{
		if(!file){
			context?.$toolUtil.message('文件不存在','error')
		}
		const a = document.createElement('a');
		a.style.display = 'none';
		a.setAttribute('target', '_blank');
		file && a.setAttribute('download', file);
		a.href = context?.$config.url + file;
		document.body.appendChild(a);
		a.click();
		document.body.removeChild(a);
	}
	// 查看大图
	const preViewUrl = ref('')
	const preViewVisible = ref(false)
	const preViewClick = (url) =>{
		preViewUrl.value = url
		preViewVisible.value = true
	}
	const init = async() => {
		if(route.query.centerType){
			centerType.value = true
		}
		chongwuxingbieLists.value = '公,母'.split(',')
		jiuzhuzhuangtaiLists.value = '处理中,已救助,未救助'.split(',')
        if(context.$toolUtil.storageGet('frontToken') && !user.value.id){
            await store.dispatch("user/getSession")
        }
		getCategoryList()
        getchongwufenleiLists()
		getList()
	}
	init()
</script>
<style lang="scss" scoped>
</style>