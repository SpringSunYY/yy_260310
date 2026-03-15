<template>
	<div class="home_view">


		<div class="chartList">
		</div>



	</div>
</template>

<script setup>
	import {
		inject,
		nextTick,
		ref,
		getCurrentInstance,
		computed,
		onMounted,
	} from 'vue';
	import {
		useStore
	} from 'vuex';
	const moment = window.moment
	const store = useStore()
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const projectName = context.$project.projectName
	const user = computed(()=>store.getters['user/session'])
	//权限验证
	const btnAuth = (e,a)=>{
		return context?.$toolUtil.isAuth(e,a)
	}
</script>
<style lang="scss" scoped>
	// 首页盒子
	.home_view {
        background-image: url("http://clfile.zggen.cn/20250728/efa8c4527e0d4b5fa31b9fa123463b16.webp")!important;
	}

	.showIcons {
		transition: transform 0.3s;
		margin-right: 10px;
	}

	.showIcons1 {
		transform: rotate(-180deg);
	}
</style>
<style>
.condition-box {
	display: flex;
	gap: 10px;
	justify-content: center;
}

.condition-box>* {
	max-width: 300px;
}
.home_view {
    width: 100%;
    min-height: 100vh;
    padding: 30px;
    background: #ffffff;
    position: relative;
}
.home_view::before {
    width: 100%;
    min-height: 100vh;
    display: flex;
    align-items: center;
    align-content: center;
    justify-content: center;
    content: "基于Django的宠物领养救助系统的设计和实现";
    font-size:32px;
    color:#333;
    z-index: 99;
    order:-1;
}


.home_view .countList {
    display: flex;
    flex-wrap: wrap;
    gap: 30px;
}

.home_view .count-item {
    flex: 1;
    min-width: 20%;
    position: relative;
    border-radius: 14px;
    border: 4px solid var(--theme-dark);
}

.home_view .el-card__header {
    display: none;
}

.home_view .count_title {
    color: #000;
    order: 1;
}

.home_view .count_num {
    font-size: 26px;
    font-weight: 700;
    line-height: 50px;
    color: #000;
}

.home_view .count-item:before {
    content:'';
    width: 75px;
    height: 75px;
    background-size:100% 100%;
    position: absolute;
    top: 20px;
    left: 20px;
    background-image: url(http://clfile.zggen.cn/20250824/5356e0c05c2440568588f58c017c2441.webp);
}
.home_view .count-item:nth-child(6n+2):before{
    background-image: url(http://clfile.zggen.cn/20250824/eda178b886344947a6e1ec58ecaf3fd8.webp);
}
.home_view .count-item:nth-child(6n+3):before{
    background-image: url(http://clfile.zggen.cn/20250824/2044397e7cbf4d94ab2a5842880e2bbe.webp);
}
.home_view .count-item:nth-child(6n+4):before{
    background-image: url(http://clfile.zggen.cn/20250824/a5809b28710c4911be4e2133b6cd9b33.webp);
}
.home_view .count-item:nth-child(6n+5):before{
    background-image: url(http://clfile.zggen.cn/20250824/7c6db06ea3f14a1c8706326fe4b39bad.webp);
}
.home_view .count-item:nth-child(6n+6):before{
    background-image: url(http://clfile.zggen.cn/20250824/824172d900804deda84e6445330a7405.webp);
}
.home_view {
    padding: 30px;
    background: #ffffff;
}

.home_view .chartList {
    display: flex;
    flex-wrap: wrap;
    gap: 30px;
    margin-top: 30px;
}

.home_view .chart-item {
    flex: 1;
    min-width: 30%;
    border-radius: 16px;
    border: 4px solid var(--theme-dark);
}

.home_view .row3 {
    display: flex;
    margin-top: 30px;
    gap: 30px;
}
.home_view .el-carousel img {
    object-fit: cover;
}

.home_view .el-carousel {
    margin-bottom: 20px;
}
.home_view .chart-title {font-size: 22px;font-weight: 700;padding-left: 0px;position: relative;line-height: 40px;}

.count_item {
    display: flex;
    flex-direction: column;
    text-align: right;
}
.home-calendar{
  border: 0px solid rgb(238, 238, 238);
  box-shadow: rgba(0, 0, 0, 0.1) 0px 0px 0px;
  margin: 0px auto 0px;
  color: rgb(102, 102, 102);
  width: 100%;
  min-width: 480px;
  font-size: inherit;
  height: auto;
  background: #fff;
  border-radius: 16px;
  overflow: hidden;
  padding: 0 30px 30px;
  height: 600px;
}
.home-calendar .header{
  padding: 17px 40px;
  border-color: rgba(126, 96, 16, 0.1);
  flex-wrap: wrap;
  background: #f5f6f7;
  border-width: 0px 0px 1px;
  display: flex;
  width: 100%;
  border-style: solid;
  justify-content: space-between;
  height: auto;
}
.home-calendar .header .btn{
  cursor: pointer;
  border: 0px solid rgb(153, 153, 153);
  padding: 0px 0px 0px 12px;
  align-items: center;
  color: rgb(102, 102, 102);
  border-radius: 4px;
  display: flex;
  width: auto;
  font-size: inherit;
  justify-content: center;
  order: 2;
}
.home-calendar .header .title{
  padding: 0px 10px;
  font-size: 24px;
  align-items: center;
  justify-content: center;
  display: flex;
  color: rgb(51, 51, 51);
}
.home-calendar table{
  width: 100%;
  padding: 0px 0px 20px;
  height: auto;
}
.home-calendar tbody,.home-calendar thead{
  width: 100%;
}
.home-calendar tr{
  width: 100%;
  align-items: center;
  justify-content: center;
  display: flex;
}
.home-calendar th{
  align-items: center;
  flex: 1;
  display: flex;
  line-height: 50px;
  justify-content: center;
}
.home-calendar td{
  cursor: pointer;
  padding: 6px 12px 12px;
  flex: 1;
  display: flex;
  justify-content: center;
  text-align: center;
}

.home-calendar .header .btn.lastYear,.home-calendar .header .btn.nextYear {
    display: none;
}

.home-calendar .btn.lastMonth {
    margin-left: auto;
}

.home-calendar:before {
    content: '日历';
    font-size: 22px;
    color: #555;
    line-height: 60px;
}

.home-calendar table {
    background: #f5f6fa;
}

.home-calendar .header .btn .text {
    display: none;
}

.home-calendar .lastMonth .iconfont {
    transform: rotate(180deg);
}

.home-calendar .iconfont {
    font-size: 28px;
    background: #fff;
    border-radius: 50%;
}
</style>