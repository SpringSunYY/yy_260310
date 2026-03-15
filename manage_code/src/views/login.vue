<template>
	<div class="login_view">

<div class="form" style="z-index: 1;">
    <div class="projectName">{{projectName}}</div>
    <div class="form-inner">
				<div class="form-item userName" v-if="loginType==1">
					<div class="label">
						账号：
					</div>
					<el-input class="item-input" v-model="loginForm.username" placeholder="请输入账号" name="username" />
				</div>

				<div class="form-item password" v-if="loginType==1">
					<div class="label">
						密码：
					</div>
					<el-input class="item-input" v-model="loginForm.password" type="password" show-password placeholder="请输入密码" @keydown.enter.native="handleLogin"  />
				</div>


				<div class="remember_view" v-if="loginType==1">
					<el-checkbox v-model="rememberPassword" label="记住密码" size="large" :true-label="true"
						:false-label="false" />
				</div>

				<div class="form-item roles" v-if="userList.length>1">
					<div class="role" :style="{'width':'calc(100% / '+userList.length+')'}"
						:class="loginForm.role==item.roleName?'tabActive':''" v-for="(item,index) in userList"
						:key="index" @click="tabClick(item.roleName)">{{item.roleName}}</div>
				</div>

				<el-button class="login" v-if="loginType==1" @click="handleLogin">登录</el-button>



        <div class="register-row">

        </div>
    </div>
</div>
	</div>
</template>
<script setup>
	import {
		ref,
		getCurrentInstance,
		nextTick,
		onMounted,
		onUnmounted,
	} from "vue";
	import { useStore } from 'vuex'
	const store = useStore()
	const projectName = ref(`基于Django的宠物领养救助系统的设计和实现`)
	const userList = ref([])
	const menus = ref([])
	const loginForm = ref({
		role: '',
		username: '',
		password: ''
	})
	const tableName = ref('')
	const loginType = ref(1)
	//是否记住密码
	const rememberPassword = ref(true)
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	//登录用户tab切换
	const tabClick = (role) => {
		loginForm.value.role = role
		
	}
	const handleLogin = () => {
		if (!loginForm.value.username) {
			context?.$toolUtil.message('请输入用户名', 'error')
			
			return;
		}
		if (!loginForm.value.password) {
			context?.$toolUtil.message('请输入密码', 'error')
			return;
		}
		if (userList.value.length > 1) {
			if (!loginForm.value.role) {
				context?.$toolUtil.message('请选择角色', 'error')
				verifySlider.value.reset()
				return;
			}
			for (let i = 0; i < menus.value.length; i++) {
				if (menus.value[i].roleName == loginForm.value.role) {
					tableName.value = menus.value[i].pathName||menus.value[i].tableName;
				}
			}
		} else {
			tableName.value = userList.value[0].pathName||userList.value[0].tableName;
			loginForm.value.role = userList.value[0].roleName;
		}
		login()
	}
	const login = () => {
		context?.$http({
			url: `${tableName.value}/login?username=${loginForm.value.username}&password=${loginForm.value.password}`,
			method: 'post'
		}).then(res => {
			//是否保存当前账号密码至缓存
			if (rememberPassword.value) {
				let loginForm1 = JSON.parse(JSON.stringify(loginForm.value))
				delete loginForm1.code
				context?.$toolUtil.storageSet("loginForm", JSON.stringify(loginForm1));
			} else {
				context?.$toolUtil.storageRemove("loginForm")
			}
			context?.$toolUtil.storageSet("Token", res.data.token);
			context?.$toolUtil.storageSet("role", loginForm.value.role);
			context?.$toolUtil.storageSet("sessionTable", tableName.value);
			context?.$toolUtil.storageSet("adminName", loginForm.value.username);
            //vuex中获取用户信息并保存
			store.dispatch('user/getSession').then(res=>{
                context?.$router.push('/')
            })
		}, err => {
		})
	}
	//获取菜单
	const getMenu=()=> {
      let params = {
        page: 1,
        limit: 1,
        sort: 'id',
      }

      context?.$http({
        url: "menu/list",
        method: "get",
        params: params
      }).then(res => {
          menus.value = JSON.parse(res.data.data.list[0].menujson)
          for (let i = 0; i < menus.value.length; i++) {
            if (menus.value[i].hasBackLogin=='是') {
              userList.value.push(menus.value[i])
            }
          }
			//获取缓存是否有保存的账号密码
			let form = context?.$toolUtil.storageGet('loginForm')
			if (form) {
				
			}else {
				loginForm.value.role = userList.value[0].roleName
			}
          context?.$toolUtil.storageSet("menus", JSON.stringify(menus.value));
      })
    }
	//初始化
	const init = () => {
		getMenu();
		//获取缓存是否有保存的账号密码
		let form = context?.$toolUtil.storageGet('loginForm')
		if (form) {
			loginForm.value = JSON.parse(form)
		}
	}
	onMounted(()=>{
		init()


	})
</script>

<style lang="scss">
	.login_view {
        background-image: url("http://clfile.zggen.cn/20250823/0da598b547ba45c6800a5268c318f5b8.webp")!important;
	}
.login_view {
    background-color: rgb(255 255 255);
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    overflow: hidden;
    background-size: 100% 100%;
}

.login_view .form {
    background: rgba(255,255,255,0.5);
    padding: 50px 30px;
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    position: relative;
    overflow: hidden;
    width: 600px;
    border: 6px solid var(--theme-dark);
    border-radius: 10px;
    box-shadow: inset 0px -1px 17px 9px rgba(255, 255, 255, 1);
    margin-right: calc(90% - 600px);
}

.login_view .projectName {
    font-size: 22px;
    width: 100%;
    text-align: center;
    margin-top: 0px;
    font-weight: 700;
    margin-bottom: 20px;
}

.login_view .form-item {
    width: 100%;
    padding: 0 10px;
    border-radius: 6px;
    line-height: 50px;
}

.login_view .el-input__wrapper {
    border: none;
    outline: none;
    box-shadow: none!important;
    background: none;
}

.login_view .label {
    color: #000;
    padding: 0 10px;
    white-space: nowrap;
    width: auto;
    text-align: left;
    line-height: 30px;
    flex-shrink: 0;
}

.login_view .code-info {
    width: 120px;
    background-image: linear-gradient(135deg, #98D7C2 0%, #E8C7C7 100%);
    flex-shrink: 0;
    display: flex;
    justify-content: space-around;
    font-size: 20px;
    position: absolute;
    right: -140px;
    bottom: 0;
    height: 40px;
    line-height: 40px;
    border-radius: 10px;
}

.login_view .form-item.code {
    margin-right: 140px;
    position: relative;
    width: calc(100% - 140px);
}

.login_view .form-item.roles {
    position: relative;
    background: none;
    border: none;
    display: flex;
    gap: 20px;
    padding: 0;
    margin-top: 30px;
}

.login_view .el-radio.role {
    background: #fff;
    border: 1px solid #eee;
    padding: 10px;
    flex: 1;
    margin-right: 0;
    border-radius: 8px;
}

.login_view .login {
    width: 100%;
    margin-top: 20px;
    height: 50px;
    background: var(--theme);
    color: #fff;
    font-size: 18px;
    border: 4px solid var(--theme-dark);
    border-radius: 10px;
}
.login_view .el-button.face{
    width: 100%;
    margin-top: 20px;
    height: 50px;
    color: var(--theme);
    border: none;
    background: #fff;
    font-size: 18px;
    margin-left: 0;
    border-radius: 10px;
}

.login_view .register {
    background: none;
    border: none;
    color: #000;
}

.login_view .forget {
    position: relative;
    width: 100%;
    margin-top: 20px;
    height: 50px;
    color: var(--theme);
    border: none;
    background: #fff;
    font-size: 18px;
    margin-left: 0;
    border-radius: 10px;
}

.login_view .img {
    background: url(http://clfile.zggen.cn/20250817/80398b9b44024bfc8516fe0de27cacf6.webp);
    height: 100%;
    background-size: contain;
    background-repeat: no-repeat;
    background-color: #ebead6;
    flex: 1;
}

.login_view .box {
    display: flex;
    width: 70vw;
    min-width: 1200px;
    height: 700px;
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
    border-radius: 20px;
    overflow: hidden;
}

.login_view .form-inner {
    width: 400px;
}

.login_view .form-item:hover {
    border-color: var(--theme);
}

.login_view .role {
    text-align: center;
    background: #f8f8f8;
    border: 1px solid #999;
    line-height: 30px;
    color: #999;
    border-radius: 6px;
}

.login_view .role.tabActive {
    background: var(--theme);
    border-color: var(--theme);
    color: #fff;
}

.login_view .remember_view {
    height: 20px;
    text-align: center;
}

.login_view .item-input {
    background: #fff;
    border-radius: 6px;
    border: 1px solid var(--theme);
    height: 40px;
}

.login_view .register-row {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    margin-top: 20px;
}

.login_view .register:hover {
    color: var(--theme);
}
</style>