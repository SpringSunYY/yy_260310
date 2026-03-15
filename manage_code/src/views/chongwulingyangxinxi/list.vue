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
							宠物品种：
						</div>
						<div class="search_box">
							<el-input class="search_inp" v-model="searchQuery.chongwupinzhong" placeholder="宠物品种"
								clearable>
							</el-input>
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
							宠物状态：
						</div>
						<div class="search_box">
							<el-select
								class="search_sel"
								clearable
								v-model="searchQuery.chongwuzhuangtai"
								placeholder="宠物状态"
								>
								<el-option v-for="item in chongwuzhuangtaiLists" :label="item" :value="item"></el-option>
							</el-select>
						</div>
					</div>
					<div class="search_btn_view">
						<el-button class="search_btn" type="primary" @click="searchClick()" size="small">搜索</el-button>
					</div>
				</el-form>
				<div class="btn_view">
					<el-button class="add_btn" type="success" @click="addClick" v-if="btnAuth('chongwulingyangxinxi','新增')">
						新增
					</el-button>
					<el-button class="del_btn" type="danger" :disabled="selRows.length?false:true" @click="delClick(null)"  v-if="btnAuth('chongwulingyangxinxi','删除')">
						删除
					</el-button>
				</div>
			</div>
			<el-table
				v-loading="listLoading" :stripe='false'
				@selection-change="handleSelectionChange"
				ref="table"
				v-if="btnAuth('chongwulingyangxinxi','查看')"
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
				<el-table-column label="宠物图片" min-width="140" width="120" :resizable='true' :sortable='false' align="center" header-align="center">
					<template #default="scope">
						<div v-if="scope.row.chongwutupian">
							<el-image v-if="scope.row.chongwutupian.substring(0,4)=='http'" preview-teleported
								:preview-src-list="[scope.row.chongwutupian.split(',')[0]]"
								:src="scope.row.chongwutupian.split(',')[0]" style="width:100px;height:100px"></el-image>
							<el-image v-else preview-teleported
								:preview-src-list="[$config.url+scope.row.chongwutupian.split(',')[0]]"
								:src="$config.url+scope.row.chongwutupian.split(',')[0]" style="width:100px;height:100px">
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
					prop="shifoujueyu"
					label="是否绝育">
					<template #default="scope">
						{{scope.row.shifoujueyu}}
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
					prop="lingyangdidian"
					label="领养地点">
					<template #default="scope">
						{{scope.row.lingyangdidian}}
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="lianxidianhua"
					label="联系电话">
					<template #default="scope">
						{{scope.row.lianxidianhua}}
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="chongwuzhuangtai"
					label="宠物状态">
					<template #default="scope">
						{{scope.row.chongwuzhuangtai}}
					</template>
				</el-table-column>
				<el-table-column min-width="140"
					:resizable='true'
					:sortable='false'
					align="center"
					header-align="center"
					prop="storeupNumber"
					label="收藏数量">
					<template #default="scope">
						{{scope.row.storeupNumber}}
					</template>
				</el-table-column>
				<el-table-column label="操作" class-name="operation-cell" width="250" fixed="right" :resizable='true' :sortable='false' align="center" header-align="center">
					<template #default="scope">
						<el-button class="view_btn" type="info" v-if=" btnAuth('chongwulingyangxinxi','查看')" @click="infoClick(scope.row.id)">
							详情
						</el-button>
						<el-button class="edit_btn" type="primary" @click="editClick(scope.row.id,scope.row)" v-if=" btnAuth('chongwulingyangxinxi','修改')">
							修改						</el-button>
						<el-button class="del_btn" type="danger" @click="delClick(scope.row.id,scope.row)"  v-if="btnAuth('chongwulingyangxinxi','删除')">
							删除						</el-button>
						<el-button class="cross_btn" v-if="btnAuth('chongwulingyangxinxi','领养')" type="success" @click="chongwulingyangCrossAddOrUpdateHandler(scope.row,'cross','','','','')">
							领养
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
		<chongwulingyangFormModel ref="chongwulingyangFormModelRef" @formModelChange="formModelChange"></chongwulingyangFormModel>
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
	const tableName = 'chongwulingyangxinxi'
	const formName = '宠物领养信息'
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
		if(searchQuery.value.chongwupinzhong&&searchQuery.value.chongwupinzhong!=''){
			params['chongwupinzhong'] = '%' + searchQuery.value.chongwupinzhong + '%'
		}
		if(searchQuery.value.chongwuxingbie&&searchQuery.value.chongwuxingbie!=''){
			params['chongwuxingbie'] = searchQuery.value.chongwuxingbie
		}
		if(searchQuery.value.chongwuzhuangtai&&searchQuery.value.chongwuzhuangtai!=''){
			params['chongwuzhuangtai'] = searchQuery.value.chongwuzhuangtai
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
	const chongwuxingbieLists = ref([])
	const getchongwuxingbieLists = () => {
		chongwuxingbieLists.value = '公,母'.split(',')
	}
	getchongwuxingbieLists()
	const chongwuzhuangtaiLists = ref([])
	const getchongwuzhuangtaiLists = () => {
		chongwuzhuangtaiLists.value = '已领养,未领养'.split(',')
	}
	getchongwuzhuangtaiLists()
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
	import chongwulingyangFormModel from '@/views/chongwulingyang/formModel'
	const chongwulingyangFormModelRef = ref(null)
    const chongwulingyangCrossAddOrUpdateHandler = (row,type,crossOptAudit,crossOptPay,statusColumnName,tips,statusColumnValue) => {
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
			chongwulingyangFormModelRef.value.init(row.id,'cross','领养',row,'chongwulingyangxinxi',statusColumnName,tips,statusColumnValue)
		})
    }
	//初始化
	const init = () => {
		chongwuxingbieLists.value = '公,母'.split(',')
		chongwuzhuangtaiLists.value = '已领养,未领养'.split(',')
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