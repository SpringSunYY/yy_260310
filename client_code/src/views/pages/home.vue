<template>
    <div class="home_box">




			<!-- 公告首页展示 -->
            <div class="homeList_view">
<div class="tableName"><span>公告展示</span></div>
<div class="list">
    <div v-for="(item,index) in gonggaoHomeList" @click="detailClick('gonggao',item.id)" class="item" style="cursor: pointer;">
        <img v-if="item.imgUrls" :src="item.imgUrls[0]" alt="">
        <div class="content">

<div class="title">{{item.biaoti}}</div>
<div class="title">{{item.faburiqi}}</div>

            <div class="num-row">



            </div>
        </div>
    </div>
</div>
<div class="more" @click="moreClick('gonggao')" style="cursor: pointer;"><span>更多 ></span></div>
            </div>




    </div>
</template>

<script setup>
	import {
		ref,
        computed,
		getCurrentInstance
	} from 'vue';
    const moment = window.moment
	import {
		useRouter
	} from 'vue-router';
    import {
        useStore
    } from 'vuex';
    const store = useStore()
    const user = computed(()=>store.getters['user/session'])
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const router = useRouter()
    const baseUrl = ref(context.$config.url)
	//公告首页展示
	const gonggaoHomeList = ref([])
	const getgonggaoHomeList = () => {
		let params = {
			page: 1,
			limit: 6,
            sort:'id',
            order:'desc',
		}
		context?.$http({
			url: 'gonggao/list',
			method: 'get',
			params: params
		}).then(res => {
			gonggaoHomeList.value = res.data.data.list
			gonggaoHomeList.value.forEach(item=>{
				if(item.fengmian!=null){
					item.imgUrls = item.fengmian.split(',').map(item=>(isHttp(item)?'':context.$config.url)+item)
				}else{
                    item.imgUrls = []
                }
			})
		})
	}
	//判断图片链接是否带http
	const isHttp = (str) => {
        return str && str.substr(0,4)=='http';
    }
	//跳转详情
	const detailClick = (table,id) => {
		router.push(`/index/${table}Detail?id=${id}`)
	}
	const moreClick = (table) => {
		router.push(`/index/${table}List`)
	}
	const init = () => {
		//公告首页展示
		getgonggaoHomeList()
	}
	init()
</script>

<style lang="scss">
.home_box {
    width: 100%;
    margin: 0 auto;
    padding: 10px 20px;
    display: flex;
    flex-wrap: wrap;
    min-height: 100vh;
}
.homeList_view {
    width: 100%;
    margin-top: 30px;
    position: relative;
    order:10;
}
.homeList_view .tableName {
    text-align: left;
    font-size: 26px;
    letter-spacing: 1px;
}
.homeList_view .tableName span{
    color:#333;
}

.homeList_view .list {
    width: calc(100% + 20px);
    display: flex;
    flex-wrap: wrap;
    margin-top: 30px;
    margin-left: -10px;
}

.homeList_view .list .item {
    width: calc(16.66% - 20px);
    margin: 0 10px;
    border-radius: 10px;
    overflow: hidden;
    background: #fff;
    box-shadow:0px 4px 6px -3px #999;
}

.homeList_view .item img {
    width: 100%;
    height: 160px;
    object-fit: cover;
}

.homeList_view .thumbsupnum,.homeList_view  .storeupnum,.homeList_view .clicknum {
    display: flex;
    align-items: center;
    gap: 6px;
}

.homeList_view .categoryList .item {
    background: #f0f0f0;
    padding: 10px 20px;
    text-align: center;
    min-width: 100px;
}

.homeList_view .el-carousel {
    height: 100%;
}

.homeList_view .el-carousel img {
    height: 100%;
}

.homeList_view .el-carousel__container {
    height: 100%;
}

.homeList_view .content {
    width: 100%;
    padding: 14px;
    display: flex;
    flex-wrap: wrap;
}
.homeList_view .content .title{
    width: 100%;  
}
.homeList_view .price {
    width: 100%;
    text-align: left;
    color: var(--theme2);
    font-weight: 600;
    line-height: 1.5;
    margin: 5px 0 0 0;
    order: 5;
}
.homeList_view .price .number {
    font-size: 16px;
}


.homeList_view .num-row {
    display: flex;
    flex-wrap: wrap;
    margin-top: 10px;
    order:8;
}

.homeList_view .thumbsupnum {
    color: #ff3d00;
    margin-right: 10px;
}

.homeList_view .storeupnum {
    color: #ff8400;
    margin-right: 10px;
}

.homeList_view .clicknum {
    color: #ff0015;
    margin-right: 10px;
}

.homeList_view .more {
    width: auto;
    position: absolute;
    top:20px;
    right:0;
}
.homeList_view .more span{
    color: var(--theme2);
}

</style>