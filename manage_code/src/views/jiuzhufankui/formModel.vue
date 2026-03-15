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
						<el-form-item label="宠物品种" prop="chongwupinzhong">
							<el-input class="list_inp" v-model="form.chongwupinzhong" placeholder="宠物品种"
                                type="text"
								:readonly="!isAdd||disabledForm.chongwupinzhong?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12" >
						<el-form-item label="宠物分类" prop="chongwufenlei">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.chongwufenlei?true:false"
								v-model="form.chongwufenlei" 
								placeholder="请选择宠物分类"
								>
								<el-option v-for="(item,index) in chongwufenleiLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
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
						<el-form-item label="宠物年龄" prop="chongwunianling">
							<el-input class="list_inp" v-model="form.chongwunianling" placeholder="宠物年龄"
                                type="text"
								:readonly="!isAdd||disabledForm.chongwunianling?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="时间" prop="shijian">
							<el-date-picker
								class="list_date"
								v-model="form.shijian"
								format="YYYY-MM-DD HH:mm:ss"
								value-format="YYYY-MM-DD HH:mm:ss"
								type="datetime"
								:readonly="!isAdd||disabledForm.shijian?true:false"
								placeholder="请选择时间" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="志愿者账号" prop="zhiyuanzhezhanghao">
							<el-input class="list_inp" v-model="form.zhiyuanzhezhanghao" placeholder="志愿者账号"
                                type="text"
								:readonly="!isAdd||disabledForm.zhiyuanzhezhanghao?true:false" />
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
						<el-form-item label="反馈时间" prop="fankuishijian">
							<el-date-picker
								class="list_date"
								v-model="form.fankuishijian"
								format="YYYY-MM-DD HH:mm:ss"
								value-format="YYYY-MM-DD HH:mm:ss"
								type="datetime"
								:readonly="!isAdd||disabledForm.fankuishijian?true:false"
								placeholder="请选择反馈时间" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="宠物当前状态" prop="chongwudangqianzhuangtai">
							<el-input class="list_inp" v-model="form.chongwudangqianzhuangtai" placeholder="宠物当前状态"
                                type="text"
								:readonly="!isAdd||disabledForm.chongwudangqianzhuangtai?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="后续安排" prop="houxuanpai">
							<el-input class="list_inp" v-model="form.houxuanpai" placeholder="后续安排"
                                type="text"
								:readonly="!isAdd||disabledForm.houxuanpai?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item prop="jiuzhuhouzhaopian"
									  label="救助后照片"
						>
							<uploads
								:disabled="!isAdd||disabledForm.jiuzhuhouzhaopian?true:false"
								action="file/upload"
								tip="请上传救助后照片"
								style="width: 100%;text-align: left;"
								:fileUrls="form.jiuzhuhouzhaopian?form.jiuzhuhouzhaopian:''" 
								@change="jiuzhuhouzhaopianUploadSuccess">
							</uploads>
						</el-form-item>
					</el-col>
					<el-col :span="24">
						<el-form-item label="救助过程" prop="jiuzhuguocheng">
							<el-input v-model="form.jiuzhuguocheng" placeholder="救助过程" type="textarea"
							:readonly="!isAdd||disabledForm.jiuzhuguocheng?true:false"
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
	const tableName = 'jiuzhufankui'
	const formName = '救助反馈'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
        chongwumingcheng : false,
        chongwupinzhong : false,
        chongwufenlei : false,
        chongwuxingbie : false,
        chongwunianling : false,
        shijian : false,
        zhiyuanzhezhanghao : false,
        zhiyuanzhexingming : false,
        fankuishijian : false,
        jiuzhuguocheng : false,
        chongwudangqianzhuangtai : false,
        houxuanpai : false,
        jiuzhuhouzhaopian : false,
        sfsh : false,
        shhf : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
	const rules = ref({
		chongwumingcheng: [
		],
		chongwupinzhong: [
		],
		chongwufenlei: [
		],
		chongwuxingbie: [
		],
		chongwunianling: [
		],
		shijian: [
		],
		zhiyuanzhezhanghao: [
		],
		zhiyuanzhexingming: [
		],
		fankuishijian: [
		],
		jiuzhuguocheng: [
		],
		chongwudangqianzhuangtai: [
		],
		houxuanpai: [
		],
		jiuzhuhouzhaopian: [
		],
		sfsh: [
		],
		shhf: [
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//宠物分类列表
	const chongwufenleiLists = ref([])
	//宠物性别列表
	const chongwuxingbieLists = ref([])
	//救助后照片上传回调
	const jiuzhuhouzhaopianUploadSuccess=(e)=>{
		form.value.jiuzhuhouzhaopian = e
	}
	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			chongwumingcheng: '',
			chongwupinzhong: '',
			chongwufenlei: '',
			chongwuxingbie: '',
			chongwunianling: '',
			shijian: '',
			zhiyuanzhezhanghao: '',
			zhiyuanzhexingming: '',
			fankuishijian: '',
			jiuzhuguocheng: '',
			chongwudangqianzhuangtai: '',
			houxuanpai: '',
			jiuzhuhouzhaopian: '',
			shhf: '',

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
			form.value.shijian = context?.$toolUtil.getCurDateTime()
			form.value.fankuishijian = context?.$toolUtil.getCurDateTime()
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
				if(x=='chongwupinzhong'){
					form.value.chongwupinzhong = row[x];
					disabledForm.value.chongwupinzhong = true;
					continue;
				}
				if(x=='chongwufenlei'){
					form.value.chongwufenlei = row[x];
					disabledForm.value.chongwufenlei = true;
					continue;
				}
				if(x=='chongwuxingbie'){
					form.value.chongwuxingbie = row[x];
					disabledForm.value.chongwuxingbie = true;
					continue;
				}
				if(x=='chongwunianling'){
					form.value.chongwunianling = row[x];
					disabledForm.value.chongwunianling = true;
					continue;
				}
				if(x=='shijian'){
					form.value.shijian = row[x];
					disabledForm.value.shijian = true;
					continue;
				}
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
				if(x=='fankuishijian'){
					form.value.fankuishijian = row[x];
					disabledForm.value.fankuishijian = true;
					continue;
				}
				if(x=='jiuzhuguocheng'){
					form.value.jiuzhuguocheng = row[x];
					disabledForm.value.jiuzhuguocheng = true;
					continue;
				}
				if(x=='chongwudangqianzhuangtai'){
					form.value.chongwudangqianzhuangtai = row[x];
					disabledForm.value.chongwudangqianzhuangtai = true;
					continue;
				}
				if(x=='houxuanpai'){
					form.value.houxuanpai = row[x];
					disabledForm.value.houxuanpai = true;
					continue;
				}
				if(x=='jiuzhuhouzhaopian'){
					form.value.jiuzhuhouzhaopian = row[x];
					disabledForm.value.jiuzhuhouzhaopian = true;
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
			if(json.hasOwnProperty('zhiyuanzhezhanghao')&& context?.$toolUtil.storageGet("sessionTable")!="users"){
				form.value.zhiyuanzhezhanghao = json.zhiyuanzhezhanghao
				disabledForm.value.zhiyuanzhezhanghao = true;
			}
			if(json.hasOwnProperty('zhiyuanzhexingming')&& context?.$toolUtil.storageGet("sessionTable")!="users"){
				form.value.zhiyuanzhexingming = json.zhiyuanzhexingming
				disabledForm.value.zhiyuanzhexingming = true;
			}
		})
		context?.$http({
			url: `option/chongwufenlei/chongwufenlei`,
			method: 'get',
		}).then(res=>{
			chongwufenleiLists.value = res.data.data
		})
		chongwuxingbieLists.value = "公,母".split(',')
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
		if(form.value.jiuzhuhouzhaopian!=null) {
			form.value.jiuzhuhouzhaopian = form.value.jiuzhuhouzhaopian.replace(new RegExp(context?.$config.url,"g"),"");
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
