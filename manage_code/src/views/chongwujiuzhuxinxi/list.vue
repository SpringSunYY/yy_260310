<template>
	<div>
		<div class="center_view">
			<div class="list_search_view">
				<el-form :model="searchQuery" class="search_form" >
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
					<div class="search_view">
						<div class="search_label">
							宠物分类：
						</div>
						<div class="search_box">
							<el-select
								class="search_sel"
								clearable
								v-model="searchQuery.chongwufenlei"
								placeholder="宠物分类"
								>
								<el-option v-for="item in chongwufenleiLists" :label="item" :value="item"></el-option>
							</el-select>
						</div>
					</div>
					<div class="search_view">
						<div class="search_label">
							宠物性别：
						</div>
						<div class="search_box">
							<el-select
								class="search_sel"
								clearable
								v-model="searchQuery.chongwuxingbie"
								placeholder="宠物性别"
								>
								<el-option v-for="item in chongwuxingbieLists" :label="item" :value="item"></el-option>
							</el-select>
						</div>
					</div>
					<div class="search_view">
						<div class="search_label">
							救助状态：
						</div>
						<div class="search_box">
							<el-select
								class="search_sel"
								clearable
								v-model="searchQuery.jiuzhuzhuangtai"
								placeholder="救助状态"
								>
								<el-option v-for="item in jiuzhuzhuangtaiLists" :label="item" :value="item"></el-option>
							</el-select>
						</div>
					</div>
					<div class="search_btn_view">
						<el-button class="search_btn" type="primary" @click="searchClick()" size="small">搜索</el-button>
					</div>
				</el-form>
				<div class="btn_view">
					<el-button class="add_btn" type="success" @click="addClick" v-if="btnAuth('chongwujiuzhuxinxi','新增')">
						新增
					</el-button>
					<el-button class="del_btn" type="danger" :disabled="selRows.length?false:true" @click="delClick(null)"  v-if="btnAuth('chongwujiuzhuxinxi','删除')">
						删除
					</el-button>
				</div>
			</div>
			<el-table
				v-loading="listLoading" :stripe='false'
				@selection-change="handleSelectionChange"
				ref="table"
				v-if="btnAuth('chongwujiuzhuxinxi','查看')"
				:data="list"
				@row-click="listChange">
				<el-table-column :resizable='true' align="center" header-align="center" type="selection" width="55" />
				<el-table-column label="序号" width="70" :resizable='true' align="center" header-align="center">
					<template #default="scope">{{ (listQuery.page-1)*listQuery.limit+scope.$index + 1}}</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="chongwumingcheng"
					label="宠物名称">
					<template #default="scope">
						{{scope.row.chongwumingcheng}}
					</template>
				</el-table-column>
				<el-table-column label="现场照片" min-width="140" width="120" :resizable='true' :sortable='false' align="center" header-align="center">
					<template #default="scope">
						<div v-if="scope.row.xianchangzhaopian">
							<el-image v-if="scope.row.xianchangzhaopian.substring(0,4)=='http'" preview-teleported
								:preview-src-list="[scope.row.xianchangzhaopian.split(',')[0]]"
								:src="scope.row.xianchangzhaopian.split(',')[0]" style="width:100px;height:100px"></el-image>
							<el-image v-else preview-teleported
								:preview-src-list="[$config.url+scope.row.xianchangzhaopian.split(',')[0]]"
								:src="$config.url+scope.row.xianchangzhaopian.split(',')[0]" style="width:100px;height:100px">
							</el-image>
						</div>
						<div v-else>无图片</div>
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="chongwupinzhong"
					label="宠物品种">
					<template #default="scope">
						{{scope.row.chongwupinzhong}}
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="chongwufenlei"
					label="宠物分类">
					<template #default="scope">
						{{scope.row.chongwufenlei}}
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="chongwuxingbie"
					label="宠物性别">
					<template #default="scope">
						{{scope.row.chongwuxingbie}}
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="chongwunianling"
					label="宠物年龄">
					<template #default="scope">
						{{scope.row.chongwunianling}}
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="jiankangzhuangtai"
					label="健康状态">
					<template #default="scope">
						{{scope.row.jiankangzhuangtai}}
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="shijian"
					label="时间">
					<template #default="scope">
						{{scope.row.shijian}}
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="jiuzhuzhuangtai"
					label="救助状态">
					<template #default="scope">
						{{scope.row.jiuzhuzhuangtai}}
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="shoujihaoma"
					label="手机号码">
					<template #default="scope">
						{{scope.row.shoujihaoma}}
					</template>
				</el-table-column>
				<el-table-column label="操作" class-name="operation-cell" width="250" fixed="right" :resizable='true' :sortable='false' align="center" header-align="center">
					<template #default="scope">
						<el-button class="view_btn" type="info" v-if=" btnAuth('chongwujiuzhuxinxi','查看')" @click="infoClick(scope.row.id)">
							详情
						</el-button>
						<el-button class="edit_btn" type="primary" @click="editClick(scope.row.id,scope.row)" v-if=" btnAuth('chongwujiuzhuxinxi','修改')">
							修改						</el-button>
						<el-button class="del_btn" type="danger" @click="delClick(scope.row.id,scope.row)"  v-if="btnAuth('chongwujiuzhuxinxi','删除')">
							删除						</el-button>
						<el-button class="cross_btn" v-if="btnAuth('chongwujiuzhuxinxi','任务认领')" type="success" @click="jiuzhurenlingCrossAddOrUpdateHandler(scope.row,'cross','','','jiuzhuzhuangtai','处理中','处理中,已救助,未救助'.split(',')[0])">
							任务认领
						</el-button>
					</template>
				</el-table-column>
			</el-table>
			<el-pagination
				background
				:layout="layouts.join(',')"
				:total="total"
				:page-size="listQuery.limit"
                v-model:current-page="listQuery.page"
				prev-text="<"
				next-text=">"
				:hide-on-single-page="false"
				:page-sizes="[10, 20, 30, 40, 50, 100]"
				@size-change="sizeChange"
				@current-change="currentChange"  />
		</div>
		<formModel ref="formRef" @formModelChange="formModelChange"></formModel>
		<jiuzhurenlingFormModel ref="jiuzhurenlingFormModelRef" @formModelChange="formModelChange"></jiuzhurenlingFormModel>
	</div>
</template>
<script setup>
	import axios from 'axios'
	const moment = window.moment
	import {
		reactive,
		ref,
		getCurrentInstance,
		nextTick,
		onMounted,
		watch,
		computed,
	} from 'vue'
	import {
		useRoute,
		useRouter
	} from 'vue-router'
	import {
		useStore
	} from 'vuex';
	const store = useStore()
	const user = computed(()=>store.getters['user/session'])
	const avatar = computed(()=>store.getters['user/avatar'])
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const baseUrl = ref(context.$config.url)
	import formModel from './formModel.vue'
	//基础信息
	const tableName = 'chongwujiuzhuxinxi'
	const formName = '宠物救助信息'
	const route = useRoute()
    const router = useRouter()
	const role = context.$toolUtil.storageGet('sessionTable')
	//基础信息
	onMounted(()=>{
	})
	//列表数据
	const list = ref(null)
	const table = ref(null)
	const listQuery = ref({
		page: 1,
		limit: 20,
		sort: 'id',
		order: 'desc'
	})
	const searchQuery = ref({})
	const selRows = ref([])
	const listLoading = ref(false)
	const listChange = (row) =>{
		nextTick(()=>{
			//table.value.clearSelection()
			table.value.toggleRowSelection(row)
		})
	}
	//列表
	const getList = () => {
		listLoading.value = true
		let params = JSON.parse(JSON.stringify(listQuery.value))
		params['sort'] = 'id'
		params['order'] = 'desc'
		if(searchQuery.value.chongwumingcheng&&searchQuery.value.chongwumingcheng!=''){
			params['chongwumingcheng'] = '%' + searchQuery.value.chongwumingcheng + '%'
		}
		if(searchQuery.value.chongwufenlei&&searchQuery.value.chongwufenlei!=''){
			params['chongwufenlei'] = searchQuery.value.chongwufenlei
		}
		if(searchQuery.value.chongwuxingbie&&searchQuery.value.chongwuxingbie!=''){
			params['chongwuxingbie'] = searchQuery.value.chongwuxingbie
		}
		if(searchQuery.value.jiuzhuzhuangtai&&searchQuery.value.jiuzhuzhuangtai!=''){
			params['jiuzhuzhuangtai'] = searchQuery.value.jiuzhuzhuangtai
		}
		context.$http({
			url: `${tableName}/page`,
			method: 'get',
			params: params
		}).then(res => {
			listLoading.value = false
			list.value = res.data.data.list
			total.value = Number(res.data.data.total)
		})
	}
	//删
	const delClick = (id,row={}) => {
		let ids = []
		if (id) {
			ids = [id]
		} else {
			if (selRows.value.length) {
				for (let x in selRows.value) {
					ids.push(selRows.value[x].id)
				}
			} else {
				return false
			}
		}
		ElMessageBox.confirm(`是否删除选中${formName}`, '提示', {
			confirmButtonText: '是',
			cancelButtonText: '否',
			type: 'warning',
		}).then(() => {
			context.$http({
				url: `${tableName}/delete`,
				method: 'post',
				data: ids
			}).then(res => {
				context?.$toolUtil.message('删除成功', 'success',()=>{
					getList()
				})
			})
		}).catch(_ => {})
	}
	//多选
	const handleSelectionChange = (e) => {
		selRows.value = e
	}
	//列表数据
	//分页
	const total = ref(0)
	const layouts = ref(["total","prev","pager","next","sizes","jumper"])
	const sizeChange = (size) => {
		listQuery.value.limit = size
		getList()
	}
	const currentChange = (page) => {
		listQuery.value.page = page
		getList()
	}
	//分页
	//权限验证
	const btnAuth = (e,a)=>{
		return context?.$toolUtil.isAuth(e,a)
	}
	//搜索
	const chongwufenleiLists = ref([])
	const getchongwufenleiLists = () => {
		let url = 'option/chongwufenlei/chongwufenlei'
		context.$http({
			url: url,
			method:'get',
		}).then(res=>{
			chongwufenleiLists.value = res.data.data
		})
	}
	getchongwufenleiLists()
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
	const searchClick = () => {
		listQuery.value.page = 1
		getList()
	}
	//表单
	const formRef = ref(null)
	const formModelChange=()=>{
		searchClick()
	}
	const addClick = ()=>{
		formRef.value.init()
	}
	const editClick = (id=null,row={})=>{
		if(id){
			formRef.value.init(id,'edit')
			return
		}
		if(selRows.value.length){
			formRef.value.init(selRows.value[0].id,'edit')
		}
	}

	const infoClick = (id=null)=>{
		if(id){
			formRef.value.init(id,'info')
		}
		else if(selRows.value.length){
			formRef.value.init(selRows.value[0].id,'info')
		}
	}
	// 表单
	// 预览文件
	const preClick = (file) =>{
		if(!file){
			context?.$toolUtil.message('文件不存在','error')
		}
		window.open(context?.$config.url + file)
	}
	// 下载文件
	const download = (file) => {
		if(!file){
			context?.$toolUtil.message('文件不存在','error')
		}
		let arr = file.replace(new RegExp('file/', "g"), "")
		axios.get((location.href.split(context?.$config.name).length>1 ? location.href.split(context?.$config.name)[0] :'') + context?.$config.name + '/file/download?fileName=' + arr, {
			headers: {
				token: context?.$toolUtil.storageGet('Token')
			},
			responseType: "blob"
		}).then(({
			data
		}) => {
			const binaryData = [];
			binaryData.push(data);
			const objectUrl = window.URL.createObjectURL(new Blob(binaryData, {
				type: 'application/pdf;chartset=UTF-8'
			}))
			const a = document.createElement('a')
			a.href = objectUrl
			a.download = arr
			// a.click()
			// 下面这个写法兼容火狐
			a.dispatchEvent(new MouseEvent('click', {
				bubbles: true,
				cancelable: true,
				view: window
			}))
			window.URL.revokeObjectURL(data)
		})
	}
	import jiuzhurenlingFormModel from '@/views/jiuzhurenling/formModel'
	const jiuzhurenlingFormModelRef = ref(null)
    const jiuzhurenlingCrossAddOrUpdateHandler = (row,type,crossOptAudit,crossOptPay,statusColumnName,tips,statusColumnValue) => {
		if(statusColumnName!=''&&!statusColumnName.startsWith("[")) {
			var obj = row
			for (var o in obj){
				if(o==statusColumnName && obj[o]==statusColumnValue){
					context?.$toolUtil.message(tips,'error')
					return;
				}
			}
		}
		nextTick(()=>{
			jiuzhurenlingFormModelRef.value.init(row.id,'cross','任务认领',row,'chongwujiuzhuxinxi',statusColumnName,tips,statusColumnValue)
		})
    }
	//初始化
	const init = () => {
		chongwuxingbieLists.value = '公,母'.split(',')
		jiuzhuzhuangtaiLists.value = '处理中,已救助,未救助'.split(',')
		getList()
	}
	init()
</script>
<style lang="scss" scoped>
	// 表格样式
	.el-table {
		:deep(.el-table__body-wrapper) {
			tbody {
			}
		}
	}
</style>