<template>
	<div class="menu_wrapper" :class="{'menu_wrapper_collapse':collapse}">
		<el-scrollbar wrap-class="scrollbar-wrapper" class="menu_scrollbar">
			<el-menu :default-openeds="[]" :unique-opened="true" :default-active="menuIndex" class="menu_view"
				:collapse="collapse">
				<el-menu-item class="first-item" index="/" @click="menuHandler('')">
					<i class="iconfont icon-zhuye2" v-if="collapse?false:true"></i>
					<template #title>
						<span>首页</span>
					</template>
				</el-menu-item>
                <template v-for=" (item,index) in menuList.backMenu">
                    <el-sub-menu   class="first-item" :index="item.menu">
                        <template #title>
                            <i class="iconfont" :class="item.fontClass" v-if="collapse?false:true"></i>
                            <span>{{ item.menu }}</span>
                        </template>
                        <el-menu-item class="second-item" v-for=" (child,sort) in item.child" :key="sort"
                            :index="getPath(child.classname||child.tableName,child.menuJump)"
                            @click="menuHandler(child.classname||child.tableName,child.menuJump)">{{ child.menu }}
                        </el-menu-item>
                    </el-sub-menu>
                </template>
			</el-menu>
		</el-scrollbar>
	</div>
</template>

<script setup>
	import menu from '@/utils/menu'
	import {
		ref,
		toRefs,
		getCurrentInstance,
		nextTick,
        watch
	} from 'vue';
	import { useStore } from 'vuex'
	const store = useStore()
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	//props
	const props = defineProps({
		collapse: Boolean
	})
	const {
		collapse
	} = toRefs(props)
	//data
	const menuList = ref([])
	const role = ref('')
	//权限验证
	const btnAuth = (e,a)=>{
		return context?.$toolUtil.isAuth(e,a)
	}
	const init = () => {
		const menus = menu.list()
		if (menus) {
			menuList.value = menus
		}
		role.value = context?.$toolUtil.storageGet('role')

		for (let i = 0; i < menuList.value.length; i++) {
			if (menuList.value[i].roleName == role.value) {
				menuList.value = menuList.value[i];
				break;
			}
		}
	}
    // 默认菜单index
    const menuIndex = ref('')
    watch(() => context.$router.currentRoute.value,(value, oldValue) => {
        menuIndex.value = decodeURIComponent(value.fullPath)
    },{
        immediate:true
    })
	const getPath = (name,menuJump) => {
        if(name == 'center'){
            return `/${role.value}Center`
        }else if(name == 'storeup'){
            return `/storeup?type=${menuJump}`
        }else if(name == 'exampaper' && menuJump == '12'){
            return '/exampaperlist'
        }else if(name == 'examrecord' && menuJump == '22'){
            return '/examfailrecord'
        }else{
            return `/${name}${menuJump?'?menuJump='+menuJump:''}`
        }
	}
    const menuHandler = (name,menuJump) => {
        let url = getPath(name,menuJump)
        context.$router.push(url)
    }
	init()
</script>

<style>
.menu_wrapper {
    position: fixed;
    top: 120px;
    height: calc(100vh - 120px);
    border: 4px solid var(--theme-dark);
    border-radius: 0 30px 0 0;
    border-width: 4px 4px 0 0;
    background: #a2d59b;
    width: 200px;
    padding: 20px 10px 0;
}

.menu_wrapper {
    --el-menu-active-color: var(--theme-dark);
    --el-menu-text-color: var(--theme-dark);
    --el-menu-hover-text-color: var(--el-color-primary);
    --el-menu-bg-color: var(--theme);
    --el-menu-horizontal-sub-item-height: 36px;
    --el-menu-item-font-size: var(--el-font-size-base);
    --el-menu-item-hover-fill: var(--el-color-primary-light-9);
    --el-menu-border-color: var(--el-border-color);
    --el-menu-base-level-padding: 20px;
    --el-menu-level-padding: 26px;
    --el-menu-item-height: 40px;
}

.menu_wrapper .first-item {
    border: 4px solid var(--theme-dark);
    border-radius: 8px;
    margin: 0 10px 20px;
    position: relative;
    z-index: 1;
}

.menu_wrapper .el-menu {
    border: none;
}

.menu_wrapper .el-menu-item.first-item {
    height: auto;
}

.menu_wrapper .el-sub-menu.is-opened.first-item,.menu_wrapper .el-menu-item.is-active.first-item {
    background: var(--theme-light);
}

.menu_wrapper .is-opened .second-item {
    background: var(--theme-light);
    color:var(--theme);
}

.menu_wrapper .first-item .iconfont {
    margin-right: 10px;
}

.menu_wrapper .is-active.first-item {
    background: var(--theme-light);
    border: none;
    padding: 10px;
    margin-left: 0;
    margin-right: 0;
}

.menu_wrapper .el-sub-menu__title {}

.menu_wrapper .is-active .el-sub-menu__title,.menu_wrapper .el-menu-item.is-active.first-item {
    background-image: url(http://clfile.zggen.cn/20250824/7c1529c817e345b988c45102e2e746b1.webp);
    background-size: 100% 100%;
    height: 50px;
}

.menu_wrapper li.el-menu-item.is-active.first-item {
    margin-left: 10px;
    margin-right: 10px;
    background-color: rgba(0,0,0,0);
}

.menu_wrapper .is-active.second-item {
    color: var(--theme-dark);
}
</style>