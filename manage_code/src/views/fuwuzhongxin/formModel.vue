<template>
	<div>
		<el-dialog modal-class="edit_form_modal" class="edit_form" v-model="formVisible" :title="formTitle" width="70%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" :rules="rules">
				<el-row >
					<el-col :span="12">
						<el-form-item label="志愿者账号" prop="zhiyuanzhezhanghao">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.zhiyuanzhezhanghao?true:false"
								v-model="form.zhiyuanzhezhanghao" 
								placeholder="请选择志愿者账号"
								@change="zhiyuanzhezhanghaoChange">
								<el-option v-for="(item,index) in zhiyuanzhezhanghaoLists" :label="item" :value="item">
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="志愿者姓名" prop="zhiyuanzhexingming">
							<el-input class="list_inp" v-model="form.zhiyuanzhexingming" placeholder="志愿者姓名"
                                type="text"
								:readonly="!isAdd||disabledForm.zhiyuanzhexingming?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="服务次数" prop="fuwucishu">
							<el-input class="list_inp" v-model.number="form.fuwucishu" placeholder="服务次数"
                                type="text"
								:readonly="!isAdd||disabledForm.fuwucishu?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="服务时长" prop="fuwushizhang">
							<el-input class="list_inp" v-model.number="form.fuwushizhang" placeholder="服务时长"
                                type="number"
                                @mousewheel.native.prevent
								:readonly="!isAdd||disabledForm.fuwushizhang?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="平均评价星极" prop="pingjunpingjiaxingji">
							<el-input class="list_inp" v-model.number="form.pingjunpingjiaxingji" placeholder="平均评价星极"
                                type="number"
                                @mousewheel.native.prevent
								:readonly="!isAdd||disabledForm.pingjunpingjiaxingji?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="服务时间" prop="fuwushijian">
							<el-date-picker
								class="list_date"
								v-model="form.fuwushijian"
								format="YYYY-MM-DD HH:mm:ss"
								value-format="YYYY-MM-DD HH:mm:ss"
								type="datetime"
								:readonly="!isAdd||disabledForm.fuwushijian?true:false"
								placeholder="请选择服务时间" />
						</el-form-item>
					</el-col>
					<el-col :span="24">
						<el-form-item label="评价" prop="pingjia">
							<el-input v-model="form.pingjia" placeholder="评价" type="textarea"
							:readonly="!isAdd||disabledForm.pingjia?true:false"
							/>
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
	const tableName = 'fuwuzhongxin'
	const formName = '服务中心'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
        zhiyuanzhezhanghao : false,
        zhiyuanzhexingming : false,
        fuwucishu : false,
        fuwushizhang : false,
        pingjunpingjiaxingji : false,
        pingjia : false,
        fuwushijian : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
	const rules = ref({
		zhiyuanzhezhanghao: [
		],
		zhiyuanzhexingming: [
		],
		fuwucishu: [
			{ validator: context.$toolUtil.validator.intNumber, trigger: 'blur' },
		],
		fuwushizhang: [
			{ validator: context.$toolUtil.validator.number, trigger: 'blur' },
		],
		pingjunpingjiaxingji: [
			{ validator: context.$toolUtil.validator.number, trigger: 'blur' },
		],
		pingjia: [
		],
		fuwushijian: [
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//志愿者账号列表
	const zhiyuanzhezhanghaoLists = ref([])
	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			zhiyuanzhezhanghao: '',
			zhiyuanzhexingming: '',
			fuwucishu: '',
			fuwushizhang: '',
			pingjunpingjiaxingji: '',
			pingjia: '',
			fuwushijian: '',

		}
	}
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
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
				if(x=='zhiyuanzhezhanghao'){
					form.value.zhiyuanzhezhanghao = row[x];
					disabledForm.value.zhiyuanzhezhanghao = true;
					continue;
				}
				if(x=='zhiyuanzhexingming'){
					form.value.zhiyuanzhexingming = row[x];
					disabledForm.value.zhiyuanzhexingming = true;
					continue;
				}
				if(x=='fuwucishu'){
					form.value.fuwucishu = row[x];
					disabledForm.value.fuwucishu = true;
					continue;
				}
				if(x=='fuwushizhang'){
					form.value.fuwushizhang = row[x];
					disabledForm.value.fuwushizhang = true;
					continue;
				}
				if(x=='pingjunpingjiaxingji'){
					form.value.pingjunpingjiaxingji = row[x];
					disabledForm.value.pingjunpingjiaxingji = true;
					continue;
				}
				if(x=='pingjia'){
					form.value.pingjia = row[x];
					disabledForm.value.pingjia = true;
					continue;
				}
				if(x=='fuwushijian'){
					form.value.fuwushijian = row[x];
					disabledForm.value.fuwushijian = true;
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
			formVisible.value = true
		}
		context?.$http({
			url: `${context?.$toolUtil.storageGet('sessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
		})
		context?.$http({
			url: `option/zhiyuanzhe/zhiyuanzhezhanghao`,
			method: 'get',
		}).then(res=>{
			zhiyuanzhezhanghaoLists.value = res.data.data
		})
		//由上级字段带出不可改
		disabledForm.value.zhiyuanzhexingming = true;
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
	const zhiyuanzhezhanghaoChange=()=>{
		context?.$http({
			url: `follow/zhiyuanzhe/zhiyuanzhezhanghao?columnValue=` + form.value.zhiyuanzhezhanghao,
			method: 'get'
		}).then(res=>{
			if(res.data.data.zhiyuanzhexingming){
				form.value.zhiyuanzhexingming = res.data.data.zhiyuanzhexingming
			}
		})
	}
	//富文本
	const editorChange = (e,name) =>{
		form.value[name] = e
	}
	//提交
	const save= async ()=>{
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
