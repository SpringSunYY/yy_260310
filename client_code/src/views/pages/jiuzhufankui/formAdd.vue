<template>
	<div class="edit_view">
        <div class="breadcrumb-wrapper" style="width: 100%;">
            <div class="bread_view">
                <el-breadcrumb separator="Ξ" class="breadcrumb">
                    <el-breadcrumb-item class="first_breadcrumb" :to="{ path: '/' }">首页</el-breadcrumb-item>
                    <el-breadcrumb-item class="second_breadcrumb" v-for="(item,index) in breadList" :key="index">{{item.name}}</el-breadcrumb-item>
                </el-breadcrumb>
            </div>
        </div>
		<el-form ref="formRef" :model="form" class="add_form" label-width="120px" :rules="rules">
			<el-row>
				<el-col :span="12">
					<el-form-item label="宠物名称" prop="chongwumingcheng">
						<el-input class="list_inp"
                                  v-model="form.chongwumingcheng"
                                  placeholder="宠物名称"
                                  type="text"
							      :readonly="!isAdd||disabledForm.chongwumingcheng?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="宠物品种" prop="chongwupinzhong">
						<el-input class="list_inp"
                                  v-model="form.chongwupinzhong"
                                  placeholder="宠物品种"
                                  type="text"
							      :readonly="!isAdd||disabledForm.chongwupinzhong?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="宠物分类" prop="chongwufenlei">
						<el-select
							class="list_sel"
							:disabled="!isAdd||disabledForm.chongwufenlei?true:false"
							v-model="form.chongwufenlei" 
							placeholder="请选择宠物分类"
							style="width:100%;"
							>
							<el-option v-for="(item,index) in chongwufenleiLists" :label="item"
								:value="item"
								>
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="宠物性别" prop="chongwuxingbie">
						<el-select
							class="list_sel"
							:disabled="!isAdd||disabledForm.chongwuxingbie?true:false"
							v-model="form.chongwuxingbie" 
							placeholder="请选择宠物性别"
							style="width:100%;"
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
						<el-input class="list_inp"
                                  v-model="form.chongwunianling"
                                  placeholder="宠物年龄"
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
							style="width:100%;"
							:readonly="!isAdd||disabledForm.shijian?true:false"
							placeholder="请选择时间" />
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="志愿者账号" prop="zhiyuanzhezhanghao">
						<el-input class="list_inp"
                                  v-model="form.zhiyuanzhezhanghao"
                                  placeholder="志愿者账号"
                                  type="text"
							      :readonly="!isAdd||disabledForm.zhiyuanzhezhanghao?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="志愿者姓名" prop="zhiyuanzhexingming">
						<el-input class="list_inp"
                                  v-model="form.zhiyuanzhexingming"
                                  placeholder="志愿者姓名"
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
							style="width:100%;"
							:readonly="!isAdd||disabledForm.fankuishijian?true:false"
							placeholder="请选择反馈时间" />
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="宠物当前状态" prop="chongwudangqianzhuangtai">
						<el-input class="list_inp"
                                  v-model="form.chongwudangqianzhuangtai"
                                  placeholder="宠物当前状态"
                                  type="text"
							      :readonly="!isAdd||disabledForm.chongwudangqianzhuangtai?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="后续安排" prop="houxuanpai">
						<el-input class="list_inp"
                                  v-model="form.houxuanpai"
                                  placeholder="后续安排"
                                  type="text"
							      :readonly="!isAdd||disabledForm.houxuanpai?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="12">
					<el-form-item label="救助后照片" prop="jiuzhuhouzhaopian">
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
			<div class="formModel_btn_box">
				<el-button class="formModel_cancel" @click="backClick">取消</el-button>
				<el-button class="formModel_confirm"
                           @click="save"
                           type="success"
				>
					保存
				</el-button>
			</div>
		</el-form>
	</div>
</template>
<script setup>
	import {
		ref,
		getCurrentInstance,
		watch,
		onUnmounted,
		onMounted,
		nextTick,
		computed
	} from 'vue';
	import {
		useRoute,
		useRouter
	} from 'vue-router';
    import {
        useStore
    } from 'vuex';
    const store = useStore()
    const user = computed(()=>store.getters['user/session'])
    const moment = window.moment
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const route = useRoute()
	const router = useRouter()
	//基础信息
	const tableName = 'jiuzhufankui'
	const formName = '救助反馈'
	//基础信息
	const breadList = ref([{
		name: formName
	}])
	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//form表单
	const form = ref({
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
	})
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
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
	const isAdd = ref(false)
	//表单验证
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
	//宠物分类列表
	const chongwufenleiLists = ref([])
	//宠物性别列表
	const chongwuxingbieLists = ref([])
	//救助后照片上传回调
	const jiuzhuhouzhaopianUploadSuccess=(e)=>{
		form.value.jiuzhuhouzhaopian = e
	}
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init = (formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null) => {
        form.value.shijian = context?.$toolUtil.getCurDateTime()
        form.value.fankuishijian = context?.$toolUtil.getCurDateTime()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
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
		}
		context?.$http({
			url: `${context?.$toolUtil.storageGet('frontSessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
			if(json.hasOwnProperty('zhiyuanzhezhanghao') && context?.$toolUtil.storageGet("frontSessionTable")!="users"){
				form.value.zhiyuanzhezhanghao = json.zhiyuanzhezhanghao
				disabledForm.value.zhiyuanzhezhanghao = true;
			}
			if(json.hasOwnProperty('zhiyuanzhexingming') && context?.$toolUtil.storageGet("frontSessionTable")!="users"){
				form.value.zhiyuanzhexingming = json.zhiyuanzhexingming
				disabledForm.value.zhiyuanzhexingming = true;
			}
            if (localStorage.getItem('autoSave')) {
                localStorage.removeItem('autoSave')
                save()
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
	//取消
	const backClick = () => {
		history.back()
	}
	//提交
	const save=()=>{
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
                            crossUserId = context?.$toolUtil.storageGet('userid')
                            crossRefId = objcross['id']
                            crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
                        }
                    }
                }
				if(crossUserId&&crossRefId){    //限制用户操作次数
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
							}).then(async (res)=>{
                                context?.$toolUtil.message(`操作成功`,'success')
                                history.back()
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(async (res)=>{
                        context?.$toolUtil.message(`操作成功`,'success')
                        history.back()
					})
				}
			}
		})
	}
	//修改跨表数据
	const changeCrossData=(row,key)=>{
        if(type.value == 'cross'){
            let data = row
            if(key){	//如果有指定key，则只更新key属性
                data = {
                    id:row.id,
                }
                data[key] = row[key]
            }
            context?.$http({
                url: `${crossTable.value}/update`,
                method: 'post',
                data: data
            }).then(res=>{})
        }
	}
	onMounted(()=>{
		type.value = route.query.type?route.query.type:'add'
		let row = null
		let table = null
		let statusColumnName = null
		let tips = null
		let statusColumnValue = null
		if(type.value == 'cross'){
			row = context?.$toolUtil.storageGet('crossObj')?JSON.parse(context?.$toolUtil.storageGet('crossObj')):{}
			table = context?.$toolUtil.storageGet('crossTable')
			statusColumnName = context?.$toolUtil.storageGet('crossStatusColumnName')
			tips = context?.$toolUtil.storageGet('crossTips')
			statusColumnValue = context?.$toolUtil.storageGet('crossStatusColumnValue')
		}
		init(route.query.id?route.query.id:null, type.value,'', row, table, statusColumnName, tips, statusColumnValue)
	})
    onUnmounted(()=>{
        Object.keys(localStorage).map(item=>{
            if(item.startsWith('cross')){
                localStorage.removeItem(item)
            }
        })
    })
</script>
<style lang="scss" scoped>
</style>
<style lang="scss">
.edit_view {
    width: 100%;
    margin: 20px auto;
    padding: 0 20px;
    position: relative;
    font-size:16px;
    color:#666;
}
.edit_view .add_form{
    width: 100%;
    background: rgb(255, 255, 255);
    padding: 50px 100px;
    border:0px solid #eee;
    border-radius: 4px;
    box-shadow:0px 4px 6px -3px #999;
}
.edit_view .add_form .el-form-item{
    margin: 0px 0px 20px;
    display: flex;
}
.edit_view .add_form .el-form-item .el-form-item__label{
    width: 150px;
    background: none;
    text-align: right;
    display: block;
    font-size: 16px;
    color: rgb(51, 51, 51);
    font-weight: 500;
}
.edit_view .add_form .el-form-item .el-form-item__content{
    display: flex;
    justify-content: flex-start;
    align-items: center;
    flex-wrap: wrap;
    width: calc(100% - 120px);
}
.edit_view .list_inp .el-input__wrapper{
    height: 36px;
}

.edit_view .add_form .el-form-item .el-form-item__content .list_sel{
    line-height: 36px;
    
    box-sizing: border-box;
    width: calc(100% - 120px);
    padding: 0px 10px;
    border-radius: 0px;
    background: rgb(255, 255, 255);
    font-size: 16px;
}

.edit_view .list_date{
    line-height: 36px;
}




.edit_view .add_form .el-form-item .el-form-item__content .el-textarea{
    border: 0px solid rgba(226, 227, 229, 1);
}
.edit_view .add_form .el-form-item .el-form-item__content .el-textarea .el-textarea__inner{
    width: 100%;
    min-height: 150px;
    padding: 12px;
    border: 1px solid rgba(255, 255, 255, 1);
    border-radius: 4px;
    color: #666;
    font-size: 16px;
}


.edit_view .add_form .el-form-item .el-form-item__content .el-upload--picture-card{
    background-color: rgb(255, 255, 255);
    width: 100px;
    height: 90px;
    line-height: 100px;
    text-align: center;
    
    border-radius: 0px;
    cursor: pointer;
}

.edit_view .add_form .el-form-item .el-form-item__content .el-upload--picture-card .el-icon{
    font-size: 32px;
    color: #999;
}

.edit_view .add_form .el-form-item .el-form-item__content .img-uploader .el-upload__tip{
    font-size: 15px;
    color: #666;
    margin: 0;
}



</style>