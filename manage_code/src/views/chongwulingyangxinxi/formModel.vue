<template>
	<div>
		<el-dialog modal-class="edit_form_modal" class="edit_form" v-model="formVisible" :title="formTitle" width="70%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" :rules="rules">
				<el-row >
					<el-col :span="12">
						<el-form-item label="宠物名称" prop="chongwumingcheng">
							<el-input class="list_inp" v-model="form.chongwumingcheng" placeholder="宠物名称"
                                type="text"
								:readonly="!isAdd||disabledForm.chongwumingcheng?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item prop="chongwutupian"
									  label="宠物图片"
						>
							<uploads
								:disabled="!isAdd||disabledForm.chongwutupian?true:false"
								action="file/upload"
								tip="请上传宠物图片"
								style="width: 100%;text-align: left;"
								:fileUrls="form.chongwutupian?form.chongwutupian:''"
								@change="chongwutupianUploadSuccess">
							</uploads>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="宠物品种" prop="chongwupinzhong">
							<el-input class="list_inp" v-model="form.chongwupinzhong" placeholder="宠物品种"
                                type="text"
								:readonly="!isAdd||disabledForm.chongwupinzhong?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12" >
						<el-form-item label="宠物性别" prop="chongwuxingbie">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.chongwuxingbie?true:false"
								v-model="form.chongwuxingbie"
								placeholder="请选择宠物性别"
								>
								<el-option v-for="(item,index) in chongwuxingbieLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="是否绝育" prop="shifoujueyu">
							<el-input class="list_inp" v-model="form.shifoujueyu" placeholder="是否绝育"
                                type="text"
								:readonly="!isAdd||disabledForm.shifoujueyu?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="宠物年龄" prop="chongwunianling">
							<el-input class="list_inp" v-model="form.chongwunianling" placeholder="宠物年龄"
                                type="text"
								:readonly="!isAdd||disabledForm.chongwunianling?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="领养地点" prop="lingyangdidian">
							<el-input class="list_inp" v-model="form.lingyangdidian" placeholder="领养地点"
                                type="text"
								:readonly="!isAdd||disabledForm.lingyangdidian?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="联系电话" prop="lianxidianhua">
							<el-input class="list_inp" v-model="form.lianxidianhua" placeholder="联系电话"
                                type="text"
								:readonly="!isAdd||disabledForm.lianxidianhua?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12" >
						<el-form-item label="宠物状态" prop="chongwuzhuangtai">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.chongwuzhuangtai?true:false"
								v-model="form.chongwuzhuangtai"
								placeholder="请选择宠物状态"
								>
								<el-option v-for="(item,index) in chongwuzhuangtaiLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="24">
						<el-form-item label="宠物详情" prop="chongwuxiangqing">
							<editor :value="form.chongwuxiangqing" placeholder="请输入宠物详情"
							   	:readonly="!isAdd||disabledForm.chongwuxiangqing?true:false" :key="!isAdd"
								class="list_editor" @change="(e)=>editorChange(e,'chongwuxiangqing')"></editor>
						</el-form-item>
					</el-col>

				</el-row>
			</el-form>
			<template #footer v-if="isAdd||type=='logistics'||type=='reply'">
				<span class="formModel_btn_box">
					<el-button class="cancel_btn" @click="closeClick">取消</el-button>
					<el-button class="confirm_btn" type="primary" @click="save"
						>
						提交
					</el-button>
				</span>
			</template>
		</el-dialog>
	</div>
</template>
<script setup>
	import {
		reactive,
		ref,
		getCurrentInstance,
		nextTick,
		computed,
		defineEmits
	} from 'vue'
    import {
        useStore
    } from 'vuex';
	const moment = window.moment
    const store = useStore()
    const user = computed(()=>store.getters['user/session'])
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const emit = defineEmits(['formModelChange'])
    const isAdmin = localStorage.getItem('isAdmin')||context.$toolUtil.storageGet("sessionTable")=='users'
	//基础信息
	const tableName = 'chongwulingyangxinxi'
	const formName = '宠物领养信息'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
        chongwumingcheng : false,
        chongwutupian : false,
        chongwupinzhong : false,
        chongwuxingbie : false,
        shifoujueyu : false,
        chongwunianling : false,
        lingyangdidian : false,
        lianxidianhua : false,
        chongwuxiangqing : false,
        chongwuzhuangtai : false,
        storeupNumber : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
	const rules = ref({
		chongwumingcheng: [
			{required: true,message: '请输入',trigger: 'blur'},
		],
		chongwutupian: [
		],
		chongwupinzhong: [
		],
		chongwuxingbie: [
			{required: true,message: '请输入',trigger: 'blur'},
		],
		shifoujueyu: [
		],
		chongwunianling: [
		],
		lingyangdidian: [
		],
		lianxidianhua: [
			{ validator: context.$toolUtil.validator.mobile, trigger: 'blur' },
		],
		chongwuxiangqing: [
		],
		chongwuzhuangtai: [
		],
		storeupNumber: [
			{ validator: context.$toolUtil.validator.intNumber, trigger: 'blur' },
		],
	})
	//表单验证

	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//宠物图片上传回调
	const chongwutupianUploadSuccess=(e)=>{
		form.value.chongwutupian = e
	}
	//宠物性别列表
	const chongwuxingbieLists = ref([])
	//宠物状态列表
	const chongwuzhuangtaiLists = ref([])
	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			chongwumingcheng: '',
			chongwutupian: '',
			chongwupinzhong: '',
			chongwuxingbie: '',
			shifoujueyu: '否',
			chongwunianling: '',
			lingyangdidian: '',
			lianxidianhua: '',
			chongwuxiangqing: '',
			chongwuzhuangtai: '未领养',
			storeupNumber: '0',

		}
	}
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			res.data.data.chongwuxiangqing = res.data.data.chongwuxiangqing?(res.data.data.chongwuxiangqing.replace(reg,'../../../yy_260310/file')):'';
			form.value = res.data.data
			formVisible.value = true
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init=(formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null)=>{
		resetForm()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
			formTitle.value = '新增' + formName
			formVisible.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			formTitle.value = '查看' + formName
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			formTitle.value = '修改' + formName
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			formTitle.value = formNames
			// getInfo()
			for(let x in row){
				if(x=='chongwumingcheng'){
					form.value.chongwumingcheng = row[x];
					disabledForm.value.chongwumingcheng = true;
					continue;
				}
				if(x=='chongwutupian'){
					form.value.chongwutupian = row[x];
					disabledForm.value.chongwutupian = true;
					continue;
				}
				if(x=='chongwupinzhong'){
					form.value.chongwupinzhong = row[x];
					disabledForm.value.chongwupinzhong = true;
					continue;
				}
				if(x=='chongwuxingbie'){
					form.value.chongwuxingbie = row[x];
					disabledForm.value.chongwuxingbie = true;
					continue;
				}
				if(x=='shifoujueyu'){
					form.value.shifoujueyu = row[x];
					disabledForm.value.shifoujueyu = true;
					continue;
				}
				if(x=='chongwunianling'){
					form.value.chongwunianling = row[x];
					disabledForm.value.chongwunianling = true;
					continue;
				}
				if(x=='lingyangdidian'){
					form.value.lingyangdidian = row[x];
					disabledForm.value.lingyangdidian = true;
					continue;
				}
				if(x=='lianxidianhua'){
					form.value.lianxidianhua = row[x];
					disabledForm.value.lianxidianhua = true;
					continue;
				}
				if(x=='chongwuxiangqing'){
					form.value.chongwuxiangqing = row[x];
					disabledForm.value.chongwuxiangqing = true;
					continue;
				}
				if(x=='chongwuzhuangtai'){
					form.value.chongwuzhuangtai = row[x];
					disabledForm.value.chongwuzhuangtai = true;
					continue;
				}
				if(x=='storeupNumber'){
					form.value.storeupNumber = row[x];
					disabledForm.value.storeupNumber = true;
					continue;
				}
			}
			if(row){
				crossRow.value = row
			}
			if(table){
				crossTable.value = table
			}
			if(tips){
				crossTips.value = tips
			}
			if(statusColumnName){
				crossColumnName.value = statusColumnName
			}
			if(statusColumnValue){
				crossColumnValue.value = statusColumnValue
			}
			form.value.shifoujueyu='否'
			form.value.chongwuzhuangtai='未领养'
			form.value.storeupNumber='0'
			formVisible.value = true
		}
		context?.$http({
			url: `${context?.$toolUtil.storageGet('sessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
		})
		chongwuxingbieLists.value = "公,母".split(',')
		chongwuzhuangtaiLists.value = "已领养,未领养".split(',')
	}
	//初始化
	//声明父级调用
	defineExpose({
		init
	})
	//关闭
	const closeClick = () => {
		formVisible.value = false
	}
	//富文本
	const editorChange = (e,name) =>{
		form.value[name] = e
	}
	//提交
	const save= async ()=>{
		if(form.value.chongwutupian!=null) {
			form.value.chongwutupian = form.value.chongwutupian.replace(new RegExp(context?.$config.url,"g"),"");
		}
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		let crossUserId = ''
		let crossRefId = ''
		let crossOptNum = ''
		formRef.value.validate(async (valid)=>{
			if(valid){
				if(type.value == 'cross'){
					if(crossColumnName.value!=''){
						if(!crossColumnName.value.startsWith('[')){
							for(let o in objcross){
								if(o == crossColumnName.value){
									objcross[o] = crossColumnValue.value
								}
							}
							//修改跨表数据
							await changeCrossData(objcross)
						}else{
							crossUserId = user.value.id
							crossRefId = objcross['id']
							crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
						}
					}
				}
				if(crossUserId&&crossRefId){
					form.value.crossuserid = crossUserId
					form.value.crossrefid = crossRefId
					let params = {
						page: 1,
						limit: 1000,
						crossuserid:form.value.crossuserid,
						crossrefid:form.value.crossrefid,
					}
					context?.$http({
						url: `${tableName}/page`,
						method: 'get',
						params: params
					}).then(async (res)=>{
						if(res.data.data.total>=crossOptNum){
							context?.$toolUtil.message(`${crossTips.value}`,'error')
							return false
						}else{
							context?.$http({
								url: `${tableName}/${!form.value.id ? "save" : "update"}`,
								method: 'post',
								data: form.value
							}).then(async res=>{
								emit('formModelChange')
								context?.$toolUtil.message(`操作成功`,'success')
                                formVisible.value = false
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post',
						data: form.value
					}).then(async (res)=>{
						emit('formModelChange')
						context?.$toolUtil.message(`操作成功`,'success')
                        formVisible.value = false
					})
				}
			}else{
                context.$message.error('请完善信息')
            }
		})
	}
	//修改跨表数据
	const changeCrossData = async (row,key)=>{
        if(type.value == 'cross'){
			let data = row
			if(key){	//如果有指定key，则只更新key属性
				data = {
					id:row.id,
				}
				data[key] = row[key]
			}
            await context?.$http({
                url: `${crossTable.value}/update`,
                method: 'post',
                data: data
            }).then(res=>{})
        }
	}
</script>
<style lang="scss" scoped>
</style>
