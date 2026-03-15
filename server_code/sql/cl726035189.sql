-- MySQL dump 10.13  Distrib 5.7.44, for Linux (x86_64)
--
-- Host: localhost    Database: yy_260310
-- ------------------------------------------------------
-- Server version	5.7.44

SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT ;
SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS ;
SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION ;
SET NAMES utf8 ;
SET @OLD_TIME_ZONE=@@TIME_ZONE ;
SET TIME_ZONE='+00:00' ;
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 ;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 ;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' ;
SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 ;

--
-- Current Database: `yy_260310`
--


--
-- Table structure for table `chongwufenlei`
--

DROP TABLE IF EXISTS `chongwufenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chongwufenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chongwufenlei` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物分类',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chongwufenlei`
--

LOCK TABLES `chongwufenlei` WRITE;
/*!40000 ALTER TABLE `chongwufenlei` DISABLE KEYS */;
INSERT INTO `chongwufenlei` VALUES (1,'2026-03-04 10:21:09','犬类'),(2,'2026-03-04 10:21:09','犬类'),(3,'2026-03-04 10:21:09','鸟类'),(4,'2026-03-04 10:21:09','猫类'),(5,'2026-03-04 10:21:09','鱼类'),(6,'2026-03-04 10:21:09','鸟类'),(7,'2026-03-04 10:21:09','犬类'),(8,'2026-03-04 10:21:09','猫类'),(9,'2026-03-04 10:21:09','犬类'),(10,'2026-03-04 10:21:09','鱼类');
/*!40000 ALTER TABLE `chongwufenlei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chongwujiuzhuxinxi`
--

DROP TABLE IF EXISTS `chongwujiuzhuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chongwujiuzhuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chongwumingcheng` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物名称',
  `xianchangzhaopian` longtext COLLATE utf8mb4_unicode_ci COMMENT '现场照片',
  `chongwupinzhong` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物品种',
  `chongwufenlei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物分类',
  `chongwuxingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物性别',
  `chongwunianling` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物年龄',
  `jiankangzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '健康状态',
  `shijian` datetime DEFAULT NULL COMMENT '时间',
  `jiuzhuzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '救助状态',
  `shoujihaoma` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号码',
  `longitude` double DEFAULT NULL COMMENT '经度',
  `latitude` double DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物救助信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chongwujiuzhuxinxi`
--

LOCK TABLES `chongwujiuzhuxinxi` WRITE;
/*!40000 ALTER TABLE `chongwujiuzhuxinxi` DISABLE KEYS */;
INSERT INTO `chongwujiuzhuxinxi` VALUES (1,'2026-03-04 10:21:09','闹闹','file/chongwujiuzhuxinxiXianchangzhaopian1.jpg,file/chongwujiuzhuxinxiXianchangzhaopian2.jpg,file/chongwujiuzhuxinxiXianchangzhaopian3.jpg','纯种血统证书编号吉CKU2023022','犬类','公','8个月','健康状态1','2026-03-04 18:21:09','处理中','18112345678',1,1,'宇宙银河系地球1号'),(2,'2026-03-04 10:21:09','虎子','file/chongwujiuzhuxinxiXianchangzhaopian2.jpg,file/chongwujiuzhuxinxiXianchangzhaopian3.jpg,file/chongwujiuzhuxinxiXianchangzhaopian4.jpg','纯种血统证书编号鄂CKU2023007','犬类','公','2岁','健康状态2','2026-03-04 18:21:09','处理中','18411223344',2,2,'宇宙银河系地球2号'),(3,'2026-03-04 10:21:09','鹦鹦','file/chongwujiuzhuxinxiXianchangzhaopian3.jpg,file/chongwujiuzhuxinxiXianchangzhaopian4.jpg,file/chongwujiuzhuxinxiXianchangzhaopian5.jpg','纯种','鸟类','公','3岁','健康状态3','2026-03-04 18:21:09','处理中','18555667788',3,3,'宇宙银河系地球3号'),(4,'2026-03-04 10:21:09','静静','file/chongwujiuzhuxinxiXianchangzhaopian4.jpg,file/chongwujiuzhuxinxiXianchangzhaopian5.jpg,file/chongwujiuzhuxinxiXianchangzhaopian6.jpg','纯种血统证书编号黑CFA2023023','猫类','公','2岁','健康状态4','2026-03-04 18:21:09','处理中','15622334455',4,4,'宇宙银河系地球4号'),(5,'2026-03-04 10:21:09','锦鲤','file/chongwujiuzhuxinxiXianchangzhaopian5.jpg,file/chongwujiuzhuxinxiXianchangzhaopian6.jpg,file/chongwujiuzhuxinxiXianchangzhaopian7.jpg','纯种','鱼类','公','1岁','健康状态5','2026-03-04 18:21:09','处理中','13711223344',5,5,'宇宙银河系地球5号'),(6,'2026-03-04 10:21:09','八哥','file/chongwujiuzhuxinxiXianchangzhaopian6.jpg,file/chongwujiuzhuxinxiXianchangzhaopian7.jpg,file/chongwujiuzhuxinxiXianchangzhaopian8.jpg','纯种','鸟类','公','6个月','健康状态6','2026-03-04 18:21:09','处理中','14833445566',6,6,'宇宙银河系地球6号'),(7,'2026-03-04 10:21:09','壮壮','file/chongwujiuzhuxinxiXianchangzhaopian7.jpg,file/chongwujiuzhuxinxiXianchangzhaopian8.jpg,file/chongwujiuzhuxinxiXianchangzhaopian9.jpg','串串','犬类','公','4岁','健康状态7','2026-03-04 18:21:09','处理中','18812345678',7,7,'宇宙银河系地球7号'),(8,'2026-03-04 10:21:09','糯米','file/chongwujiuzhuxinxiXianchangzhaopian8.jpg,file/chongwujiuzhuxinxiXianchangzhaopian9.jpg,file/chongwujiuzhuxinxiXianchangzhaopian10.jpg','纯种血统证书编号沪CFA2023002','猫类','公','1岁','健康状态8','2026-03-04 18:21:09','处理中','15911223344',8,8,'宇宙银河系地球8号'),(9,'2026-03-04 10:21:09','煤球','file/chongwujiuzhuxinxiXianchangzhaopian9.jpg,file/chongwujiuzhuxinxiXianchangzhaopian10.jpg,file/chongwujiuzhuxinxiXianchangzhaopian11.jpg','串串','犬类','公','1岁','健康状态9','2026-03-04 18:21:09','处理中','13812345678',9,9,'宇宙银河系地球9号'),(10,'2026-03-04 10:21:09','红红','file/chongwujiuzhuxinxiXianchangzhaopian10.jpg,file/chongwujiuzhuxinxiXianchangzhaopian11.jpg,file/chongwujiuzhuxinxiXianchangzhaopian12.jpg','纯种','鱼类','公','2岁','健康状态10','2026-03-04 18:21:09','处理中','17699887766',10,10,'宇宙银河系地球10号');
/*!40000 ALTER TABLE `chongwujiuzhuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chongwulingyang`
--

DROP TABLE IF EXISTS `chongwulingyang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chongwulingyang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chongwumingcheng` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '宠物名称',
  `chongwupinzhong` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物品种',
  `chongwuxingbie` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '宠物性别',
  `chongwunianling` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物年龄',
  `shenqingshijian` datetime DEFAULT NULL COMMENT '申请时间',
  `shenqingshuoming` longtext COLLATE utf8mb4_unicode_ci COMMENT '申请说明',
  `huanjingtupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '环境图片',
  `yonghuzhanghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `shoujihaoma` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号码',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `jiatinghuanjingmiaoshu` longtext COLLATE utf8mb4_unicode_ci COMMENT '家庭环境描述',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物领养';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chongwulingyang`
--

LOCK TABLES `chongwulingyang` WRITE;
/*!40000 ALTER TABLE `chongwulingyang` DISABLE KEYS */;
INSERT INTO `chongwulingyang` VALUES (1,'2026-03-04 10:21:09','闹闹','纯种血统证书编号吉CKU2023022','公','8个月','2026-03-04 18:21:09','申请说明1','file/chongwulingyangHuanjingtupian1.jpg,file/chongwulingyangHuanjingtupian2.jpg,file/chongwulingyangHuanjingtupian3.jpg','117','高思涵','18112345678','是','','家庭环境描述1'),(2,'2026-03-04 10:21:09','虎子','纯种血统证书编号鄂CKU2023007','公','2岁','2026-03-04 18:21:09','申请说明2','file/chongwulingyangHuanjingtupian2.jpg,file/chongwulingyangHuanjingtupian3.jpg,file/chongwulingyangHuanjingtupian4.jpg','113','夏浩然','18411223344','是','','家庭环境描述2'),(3,'2026-03-04 10:21:09','鹦鹦','纯种','公','3岁','2026-03-04 18:21:09','申请说明3','file/chongwulingyangHuanjingtupian3.jpg,file/chongwulingyangHuanjingtupian4.jpg,file/chongwulingyangHuanjingtupian5.jpg','118','顾清颜','18555667788','是','','家庭环境描述3'),(4,'2026-03-04 10:21:09','静静','纯种血统证书编号黑CFA2023023','公','2岁','2026-03-04 18:21:09','申请说明4','file/chongwulingyangHuanjingtupian4.jpg,file/chongwulingyangHuanjingtupian5.jpg,file/chongwulingyangHuanjingtupian6.jpg','115','冯语涵','15622334455','是','','家庭环境描述4'),(5,'2026-03-04 10:21:09','锦鲤','纯种','公','1岁','2026-03-04 18:21:09','申请说明5','file/chongwulingyangHuanjingtupian5.jpg,file/chongwulingyangHuanjingtupian6.jpg,file/chongwulingyangHuanjingtupian7.jpg','116','王浩宇','13711223344','是','','家庭环境描述5'),(6,'2026-03-04 10:21:09','八哥','纯种','公','6个月','2026-03-04 18:21:09','申请说明6','file/chongwulingyangHuanjingtupian6.jpg,file/chongwulingyangHuanjingtupian7.jpg,file/chongwulingyangHuanjingtupian8.jpg','121','杨若菲','14833445566','是','','家庭环境描述6'),(7,'2026-03-04 10:21:09','壮壮','串串','公','4岁','2026-03-04 18:21:09','申请说明7','file/chongwulingyangHuanjingtupian7.jpg,file/chongwulingyangHuanjingtupian8.jpg,file/chongwulingyangHuanjingtupian9.jpg','119','陈思远','18812345678','是','','家庭环境描述7'),(8,'2026-03-04 10:21:09','糯米','纯种血统证书编号沪CFA2023002','公','1岁','2026-03-04 18:21:09','申请说明8','file/chongwulingyangHuanjingtupian8.jpg,file/chongwulingyangHuanjingtupian9.jpg,file/chongwulingyangHuanjingtupian10.jpg','112','吴彦辰','15911223344','是','','家庭环境描述8'),(9,'2026-03-04 10:21:09','煤球','串串','公','1岁','2026-03-04 18:21:09','申请说明9','file/chongwulingyangHuanjingtupian9.jpg,file/chongwulingyangHuanjingtupian10.jpg,file/chongwulingyangHuanjingtupian11.jpg','114','张勋民','13812345678','是','','家庭环境描述9'),(10,'2026-03-04 10:21:09','红红','纯种','公','2岁','2026-03-04 18:21:09','申请说明10','file/chongwulingyangHuanjingtupian10.jpg,file/chongwulingyangHuanjingtupian11.jpg,file/chongwulingyangHuanjingtupian12.jpg','123','沈泽宇','17699887766','是','','家庭环境描述10'),(11,'2026-03-04 10:24:05','红红','纯种','公','2岁','2026-03-04 18:24:01','1','','1','1','','是','通过','1'),(12,'2026-03-04 10:24:32','红红','纯种','公','2岁','2026-03-04 18:24:30','','','1','1','','否','1','');
/*!40000 ALTER TABLE `chongwulingyang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chongwulingyangxinxi`
--

DROP TABLE IF EXISTS `chongwulingyangxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chongwulingyangxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chongwumingcheng` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '宠物名称',
  `chongwutupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '宠物图片',
  `chongwupinzhong` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物品种',
  `chongwuxingbie` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '宠物性别',
  `shifoujueyu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否绝育',
  `chongwunianling` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物年龄',
  `lingyangdidian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '领养地点',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `chongwuxiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '宠物详情',
  `chongwuzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物状态',
  `storeup_number` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物领养信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chongwulingyangxinxi`
--

LOCK TABLES `chongwulingyangxinxi` WRITE;
/*!40000 ALTER TABLE `chongwulingyangxinxi` DISABLE KEYS */;
INSERT INTO `chongwulingyangxinxi` VALUES (1,'2026-03-04 10:21:09','闹闹','file/chongwulingyangxinxi_闹闹1.jpg,file/chongwulingyangxinxi_闹闹2.jpg,file/chongwulingyangxinxi_闹闹3.jpg','纯种血统证书编号吉CKU2023022','公','否','8个月','太原市杏花岭区府西街','18112345678','比熊犬白色卷毛已修剪造型活泼可爱无攻击性适合小孩互动','已领养',1),(2,'2026-03-04 10:21:09','虎子','file/chongwulingyangxinxi_虎子1.jpg,file/chongwulingyangxinxi_虎子2.jpg,file/chongwulingyangxinxi_虎子3.jpg','纯种血统证书编号鄂CKU2023007','公','否','2岁','南宁市青秀区民族大道','18411223344','哈士奇黑白花已训练完成会随行坐卧适合户外陪伴参加过小型犬赛','已领养',2),(3,'2026-03-04 10:21:09','鹦鹦','file/chongwulingyangxinxi_鹦鹦1.jpg,file/chongwulingyangxinxi_鹦鹦2.jpg,file/chongwulingyangxinxi_鹦鹦3.jpg','纯种','公','否','3岁','拉萨市城关区北京路','18555667788','金刚鹦鹉红蓝配色会模仿多种声音饮食以坚果水果为主需大型鸟笼','已领养',3),(4,'2026-03-04 10:21:09','静静','file/chongwulingyangxinxi_静静1.jpg,file/chongwulingyangxinxi_静静2.jpg,file/chongwulingyangxinxi_静静3.jpg','纯种血统证书编号黑CFA2023023','公','否','2岁','天津市和平区和平路','15622334455','加菲猫橘色扁脸性格安静不吵闹寄养期间需每日清洁眼部','已领养',4),(5,'2026-03-04 10:21:09','锦鲤','file/chongwulingyangxinxi_锦鲤1.jpg,file/chongwulingyangxinxi_锦鲤2.jpg,file/chongwulingyangxinxi_锦鲤3.jpg','纯种','公','否','1岁','广州市天河区天河路385号','13711223344','红白锦鲤鳞片光亮适应水温18-28℃需定期换水适合大型鱼缸','已领养',5),(6,'2026-03-04 10:21:09','八哥','file/chongwulingyangxinxi_八哥1.jpg,file/chongwulingyangxinxi_八哥2.jpg,file/chongwulingyangxinxi_八哥3.jpg','纯种','公','否','6个月','福州市鼓楼区东街口','14833445566','八哥黑色会说你好再见饮食以八哥粮为主需经常互动教学','已领养',6),(7,'2026-03-04 10:21:09','壮壮','file/chongwulingyangxinxi_壮壮1.jpg,file/chongwulingyangxinxi_壮壮2.jpg,file/chongwulingyangxinxi_壮壮3.jpg','串串','公','否','4岁','苏州市姑苏区平江路','18812345678','拉布拉多串串黄色曾患皮肤病已治愈定期复查性格温顺亲人','已领养',7),(8,'2026-03-04 10:21:09','糯米','file/chongwulingyangxinxi_糯米1.jpg,file/chongwulingyangxinxi_糯米2.jpg,file/chongwulingyangxinxi_糯米3.jpg','纯种血统证书编号沪CFA2023002','公','否','1岁','成都市锦江区春熙路','15911223344','布偶猫三花色已绝育健康状况良好粘人爱撒娇适合有小孩家庭','已领养',8),(9,'2026-03-04 10:21:09','煤球','file/chongwulingyangxinxi_煤球1.jpg,file/chongwulingyangxinxi_煤球2.jpg,file/chongwulingyangxinxi_煤球3.jpg','串串','公','否','1岁','北京市朝阳区建国路88号','13812345678','泰迪串串纯黑色活泼好动已接种两针疫苗下次驱虫20240715','已领养',9),(10,'2026-03-04 10:21:09','红红','file/chongwulingyangxinxi_红红1.jpg,file/chongwulingyangxinxi_红红2.jpg,file/chongwulingyangxinxi_红红3.jpg','纯种','公','否','2岁','哈尔滨市南岗区中央大街','17699887766','<p>血红鹦鹉通体红色体型圆润适应水温25-28℃群居饲养更美观</p>','未领养',10);
/*!40000 ALTER TABLE `chongwulingyangxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `value` longtext COLLATE utf8mb4_unicode_ci COMMENT '值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='轮播图';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'2026-03-04 10:21:09','swiper1','file/swiperPicture1.jpg'),(2,'2026-03-04 10:21:09','swiper2','file/swiperPicture2.jpg'),(3,'2026-03-04 10:21:09','swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `isdone` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `is_top` int(11) DEFAULT '0' COMMENT '是否置顶',
  `top_time` datetime DEFAULT NULL COMMENT '置顶时间',
  `type_name` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  `cover` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `is_anonymous` int(11) DEFAULT '0' COMMENT '是否匿名',
  `is_del` int(11) DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社区';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (1,'2026-03-04 10:21:09','某品牌宠物粮被曝质量问题','检测发现多款进口宠物粮营养成分与标签不符相关部门已展开调查',0,1,'117','file/forum_某品牌宠物粮被曝质量问题1.jpg,file/forum_某品牌宠物粮被曝质量问题2.jpg,file/forum_某品牌宠物粮被曝质量问题3.jpg','开放',0,'2026-03-04 18:21:09','犬类','file/forum_某品牌宠物粮被曝质量问题1.jpg,file/forum_某品牌宠物粮被曝质量问题2.jpg,file/forum_某品牌宠物粮被曝质量问题3.jpg',1,0),(2,'2026-03-04 10:21:09','流浪动物领养平台获公益资助','北京流浪动物领养平台获千万级资助年成功领养超5000只',0,2,'113','file/forum_流浪动物领养平台获公益资助1.jpg,file/forum_流浪动物领养平台获公益资助2.jpg,file/forum_流浪动物领养平台获公益资助3.jpg','开放',0,'2026-03-04 18:21:09','犬类','file/forum_流浪动物领养平台获公益资助1.jpg,file/forum_流浪动物领养平台获公益资助2.jpg,file/forum_流浪动物领养平台获公益资助3.jpg',2,0),(3,'2026-03-04 10:21:09','国产高端宠物零食品牌崛起','国产品牌市场份额提升至35%产品质量达到国际标准',0,3,'118','file/forum_国产高端宠物零食品牌崛起1.jpg,file/forum_国产高端宠物零食品牌崛起2.jpg,file/forum_国产高端宠物零食品牌崛起3.jpg','开放',0,'2026-03-04 18:21:09','鸟类','file/forum_国产高端宠物零食品牌崛起1.jpg,file/forum_国产高端宠物零食品牌崛起2.jpg,file/forum_国产高端宠物零食品牌崛起3.jpg',3,0),(4,'2026-03-04 10:21:09','智能猫砂盆销量暴增300百分','配备健康监测功能的智能猫砂盆成为养猫家庭必备单品',0,4,'115','file/forum_智能猫砂盆销量暴增300百分1.jpg,file/forum_智能猫砂盆销量暴增300百分2.jpg,file/forum_智能猫砂盆销量暴增300百分3.jpg','开放',0,'2026-03-04 18:21:09','猫类','file/forum_智能猫砂盆销量暴增300百分1.jpg,file/forum_智能猫砂盆销量暴增300百分2.jpg,file/forum_智能猫砂盆销量暴增300百分3.jpg',4,0),(5,'2026-03-04 10:21:09','多地出台文明养犬新规','北京上海深圳等地提高不文明养犬罚款上限最高可达5000元',0,5,'116','file/forum_多地出台文明养犬新规1.jpg,file/forum_多地出台文明养犬新规2.jpg,file/forum_多地出台文明养犬新规3.jpg','开放',0,'2026-03-04 18:21:09','鱼类','file/forum_多地出台文明养犬新规1.jpg,file/forum_多地出台文明养犬新规2.jpg,file/forum_多地出台文明养犬新规3.jpg',5,0),(6,'2026-03-04 10:21:09','宠物医疗新政推动行业规范化发展','新版宠物诊疗机构管理办法将于明年实施要求所有宠物医院必须配备至少一名执业兽医',0,6,'121','file/forum_宠物医疗新政推动行业规范化发展1.jpg,file/forum_宠物医疗新政推动行业规范化发展2.jpg,file/forum_宠物医疗新政推动行业规范化发展3.jpg','开放',0,'2026-03-04 18:21:09','鸟类','file/forum_宠物医疗新政推动行业规范化发展1.jpg,file/forum_宠物医疗新政推动行业规范化发展2.jpg,file/forum_宠物医疗新政推动行业规范化发展3.jpg',6,0),(7,'2026-03-04 10:21:09','宠物保险渗透率持续上升','2025年宠物保险参保数量同比增长45%平均赔付金额达到2000元',0,7,'119','file/forum_宠物保险渗透率持续上升1.jpg,file/forum_宠物保险渗透率持续上升2.jpg,file/forum_宠物保险渗透率持续上升3.jpg','开放',0,'2026-03-04 18:21:09','犬类','file/forum_宠物保险渗透率持续上升1.jpg,file/forum_宠物保险渗透率持续上升2.jpg,file/forum_宠物保险渗透率持续上升3.jpg',7,0),(8,'2026-03-04 10:21:09','宠物克隆技术引发伦理争议','专家建议尽快制定宠物克隆技术管理办法防止技术滥用',0,8,'112','file/forum_宠物克隆技术引发伦理争议1.jpg,file/forum_宠物克隆技术引发伦理争议2.jpg,file/forum_宠物克隆技术引发伦理争议3.jpg','开放',0,'2026-03-04 18:21:09','猫类','file/forum_宠物克隆技术引发伦理争议1.jpg,file/forum_宠物克隆技术引发伦理争议2.jpg,file/forum_宠物克隆技术引发伦理争议3.jpg',8,0),(9,'2026-03-04 10:21:09','宠物医保定点医院数量翻倍','全国已有5000家宠物医院接入医保系统覆盖200多个城市',0,9,'114','file/forum_宠物医保定点医院数量翻倍1.jpg,file/forum_宠物医保定点医院数量翻倍2.jpg,file/forum_宠物医保定点医院数量翻倍3.jpg','开放',0,'2026-03-04 18:21:09','犬类','file/forum_宠物医保定点医院数量翻倍1.jpg,file/forum_宠物医保定点医院数量翻倍2.jpg,file/forum_宠物医保定点医院数量翻倍3.jpg',9,0),(10,'2026-03-04 10:21:09','京东大数据看宠物消费特色','女性消费者更爱给宠物打扮男性更关注水族和小宠用品',0,10,'123','file/forum_京东大数据看宠物消费特色1.jpg,file/forum_京东大数据看宠物消费特色2.jpg,file/forum_京东大数据看宠物消费特色3.jpg','开放',0,'2026-03-04 18:21:09','鱼类','file/forum_京东大数据看宠物消费特色1.jpg,file/forum_京东大数据看宠物消费特色2.jpg,file/forum_京东大数据看宠物消费特色3.jpg',10,0);
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum_report`
--

DROP TABLE IF EXISTS `forum_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum_report` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `forum_id` bigint(20) DEFAULT NULL COMMENT '论坛Id',
  `title` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `report_userid` bigint(20) NOT NULL COMMENT '举报人id',
  `report_username` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '举报人账号',
  `reported_userid` bigint(20) NOT NULL COMMENT '被举报人id',
  `reported_username` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '被举报人账号',
  `reason` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '举报原因',
  `images` longtext COLLATE utf8mb4_unicode_ci COMMENT '举报图片',
  `suggestion` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '处理建议',
  `status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待处理' COMMENT '处理状态',
  `report_type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '主题帖举报' COMMENT '举报类型',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='论坛举报';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum_report`
--

LOCK TABLES `forum_report` WRITE;
/*!40000 ALTER TABLE `forum_report` DISABLE KEYS */;
INSERT INTO `forum_report` VALUES (1,'2026-03-04 10:21:09',1,'某品牌宠物粮被曝质量问题',1,'117',1,'117','宠物食品','file/forum_report_某品牌宠物粮被曝质量问题1.jpg,file/forum_report_某品牌宠物粮被曝质量问题2.jpg,file/forum_report_某品牌宠物粮被曝质量问题3.jpg','处理建议1','待处理','主题帖举报',1),(2,'2026-03-04 10:21:09',2,'流浪动物领养平台获公益资助',2,'113',2,'113','宠物公益','file/forum_report_流浪动物领养平台获公益资助1.jpg,file/forum_report_流浪动物领养平台获公益资助2.jpg,file/forum_report_流浪动物领养平台获公益资助3.jpg','处理建议2','待处理','主题帖举报',2),(3,'2026-03-04 10:21:09',3,'国产高端宠物零食品牌崛起',3,'118',3,'118','宠物食品','file/forum_report_国产高端宠物零食品牌崛起1.jpg,file/forum_report_国产高端宠物零食品牌崛起2.jpg,file/forum_report_国产高端宠物零食品牌崛起3.jpg','处理建议3','待处理','主题帖举报',3),(4,'2026-03-04 10:21:09',4,'智能猫砂盆销量暴增300百分',4,'115',4,'115','宠物用品','file/forum_report_智能猫砂盆销量暴增300百分1.jpg,file/forum_report_智能猫砂盆销量暴增300百分2.jpg,file/forum_report_智能猫砂盆销量暴增300百分3.jpg','处理建议4','待处理','主题帖举报',4),(5,'2026-03-04 10:21:09',5,'多地出台文明养犬新规',5,'116',5,'116','宠物政策','file/forum_report_多地出台文明养犬新规1.jpg,file/forum_report_多地出台文明养犬新规2.jpg,file/forum_report_多地出台文明养犬新规3.jpg','处理建议5','待处理','主题帖举报',5),(6,'2026-03-04 10:21:09',6,'宠物医疗新政推动行业规范化发展',6,'121',6,'121','宠物医疗','file/forum_report_宠物医疗新政推动行业规范化发展1.jpg,file/forum_report_宠物医疗新政推动行业规范化发展2.jpg,file/forum_report_宠物医疗新政推动行业规范化发展3.jpg','处理建议6','待处理','主题帖举报',6),(7,'2026-03-04 10:21:09',7,'宠物保险渗透率持续上升',7,'119',7,'119','宠物金融','file/forum_report_宠物保险渗透率持续上升1.jpg,file/forum_report_宠物保险渗透率持续上升2.jpg,file/forum_report_宠物保险渗透率持续上升3.jpg','处理建议7','待处理','主题帖举报',7),(8,'2026-03-04 10:21:09',8,'宠物克隆技术引发伦理争议',8,'112',8,'112','宠物科技','file/forum_report_宠物克隆技术引发伦理争议1.jpg,file/forum_report_宠物克隆技术引发伦理争议2.jpg,file/forum_report_宠物克隆技术引发伦理争议3.jpg','处理建议8','待处理','主题帖举报',8),(9,'2026-03-04 10:21:09',9,'宠物医保定点医院数量翻倍',9,'114',9,'114','宠物医疗','file/forum_report_宠物医保定点医院数量翻倍1.jpg,file/forum_report_宠物医保定点医院数量翻倍2.jpg,file/forum_report_宠物医保定点医院数量翻倍3.jpg','处理建议9','待处理','主题帖举报',9),(10,'2026-03-04 10:21:09',10,'京东大数据看宠物消费特色',10,'123',10,'123','宠物消费','file/forum_report_京东大数据看宠物消费特色1.jpg,file/forum_report_京东大数据看宠物消费特色2.jpg,file/forum_report_京东大数据看宠物消费特色3.jpg','处理建议10','待处理','主题帖举报',10);
/*!40000 ALTER TABLE `forum_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum_type`
--

DROP TABLE IF EXISTS `forum_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum_type` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `type_name` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='论坛类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum_type`
--

LOCK TABLES `forum_type` WRITE;
/*!40000 ALTER TABLE `forum_type` DISABLE KEYS */;
INSERT INTO `forum_type` VALUES (1,'2026-03-04 10:21:09','犬类'),(2,'2026-03-04 10:21:09','犬类'),(3,'2026-03-04 10:21:09','鸟类'),(4,'2026-03-04 10:21:09','猫类'),(5,'2026-03-04 10:21:09','鱼类'),(6,'2026-03-04 10:21:09','鸟类'),(7,'2026-03-04 10:21:09','犬类'),(8,'2026-03-04 10:21:09','猫类'),(9,'2026-03-04 10:21:09','犬类'),(10,'2026-03-04 10:21:09','鱼类');
/*!40000 ALTER TABLE `forum_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuwuzhongxin`
--

DROP TABLE IF EXISTS `fuwuzhongxin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fuwuzhongxin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhiyuanzhezhanghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '志愿者账号',
  `zhiyuanzhexingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '志愿者姓名',
  `fuwucishu` int(11) DEFAULT NULL COMMENT '服务次数',
  `fuwushizhang` double DEFAULT NULL COMMENT '服务时长',
  `pingjunpingjiaxingji` double DEFAULT NULL COMMENT '平均评价星极',
  `pingjia` longtext COLLATE utf8mb4_unicode_ci COMMENT '评价',
  `fuwushijian` datetime DEFAULT NULL COMMENT '服务时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='服务中心';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuwuzhongxin`
--

LOCK TABLES `fuwuzhongxin` WRITE;
/*!40000 ALTER TABLE `fuwuzhongxin` DISABLE KEYS */;
INSERT INTO `fuwuzhongxin` VALUES (1,'2026-03-04 10:21:09','117','高思涵',1,1,1,'评价1','2026-03-04 18:21:09'),(2,'2026-03-04 10:21:09','113','夏浩然',2,2,2,'评价2','2026-03-04 18:21:09'),(3,'2026-03-04 10:21:09','118','顾清颜',3,3,3,'评价3','2026-03-04 18:21:09'),(4,'2026-03-04 10:21:09','115','冯语涵',4,4,4,'评价4','2026-03-04 18:21:09'),(5,'2026-03-04 10:21:09','116','王浩宇',5,5,5,'评价5','2026-03-04 18:21:09'),(6,'2026-03-04 10:21:09','121','杨若菲',6,6,6,'评价6','2026-03-04 18:21:09'),(7,'2026-03-04 10:21:09','119','陈思远',7,7,7,'评价7','2026-03-04 18:21:09'),(8,'2026-03-04 10:21:09','112','吴彦辰',8,8,8,'评价8','2026-03-04 18:21:09'),(9,'2026-03-04 10:21:09','114','张勋民',9,9,9,'评价9','2026-03-04 18:21:09'),(10,'2026-03-04 10:21:09','123','沈泽宇',10,10,10,'评价10','2026-03-04 18:21:09');
/*!40000 ALTER TABLE `fuwuzhongxin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gonggao`
--

DROP TABLE IF EXISTS `gonggao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gonggao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `fengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `jianjie` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `neirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '内容',
  `faburiqi` date DEFAULT NULL COMMENT '发布日期',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gonggao`
--

LOCK TABLES `gonggao` WRITE;
/*!40000 ALTER TABLE `gonggao` DISABLE KEYS */;
INSERT INTO `gonggao` VALUES (1,'2026-03-04 10:21:09','某品牌宠物粮被曝质量问题','file/gonggao_某品牌宠物粮被曝质量问题1.jpg,file/gonggao_某品牌宠物粮被曝质量问题2.jpg,file/gonggao_某品牌宠物粮被曝质量问题3.jpg','质量监管','检测发现多款进口宠物粮营养成分与标签不符相关部门已展开调查','2026-03-04'),(2,'2026-03-04 10:21:09','流浪动物领养平台获公益资助','file/gonggao_流浪动物领养平台获公益资助1.jpg,file/gonggao_流浪动物领养平台获公益资助2.jpg,file/gonggao_流浪动物领养平台获公益资助3.jpg','公益活动','北京流浪动物领养平台获千万级资助年成功领养超5000只','2026-03-04'),(3,'2026-03-04 10:21:09','国产高端宠物零食品牌崛起','file/gonggao_国产高端宠物零食品牌崛起1.jpg,file/gonggao_国产高端宠物零食品牌崛起2.jpg,file/gonggao_国产高端宠物零食品牌崛起3.jpg','品牌发展','国产品牌市场份额提升至35%产品质量达到国际标准','2026-03-04'),(4,'2026-03-04 10:21:09','智能猫砂盆销量暴增300百分','file/gonggao_智能猫砂盆销量暴增300百分1.jpg,file/gonggao_智能猫砂盆销量暴增300百分2.jpg,file/gonggao_智能猫砂盆销量暴增300百分3.jpg','产品热销','配备健康监测功能的智能猫砂盆成为养猫家庭必备单品','2026-03-04'),(5,'2026-03-04 10:21:09','多地出台文明养犬新规','file/gonggao_多地出台文明养犬新规1.jpg,file/gonggao_多地出台文明养犬新规2.jpg,file/gonggao_多地出台文明养犬新规3.jpg','政策发布','北京上海深圳等地提高不文明养犬罚款上限最高可达5000元','2026-03-04'),(6,'2026-03-04 10:21:09','宠物医疗新政推动行业规范化发展','file/gonggao_宠物医疗新政推动行业规范化发展1.jpg,file/gonggao_宠物医疗新政推动行业规范化发展2.jpg,file/gonggao_宠物医疗新政推动行业规范化发展3.jpg','政策解读','新版宠物诊疗机构管理办法将于明年实施要求所有宠物医院必须配备至少一名执业兽医','2026-03-04'),(7,'2026-03-04 10:21:09','宠物保险渗透率持续上升','file/gonggao_宠物保险渗透率持续上升1.jpg,file/gonggao_宠物保险渗透率持续上升2.jpg,file/gonggao_宠物保险渗透率持续上升3.jpg','市场分析','2025年宠物保险参保数量同比增长45%平均赔付金额达到2000元','2026-03-04'),(8,'2026-03-04 10:21:09','宠物克隆技术引发伦理争议','file/gonggao_宠物克隆技术引发伦理争议1.jpg,file/gonggao_宠物克隆技术引发伦理争议2.jpg,file/gonggao_宠物克隆技术引发伦理争议3.jpg','伦理讨论','专家建议尽快制定宠物克隆技术管理办法防止技术滥用','2026-03-04'),(9,'2026-03-04 10:21:09','宠物医保定点医院数量翻倍','file/gonggao_宠物医保定点医院数量翻倍1.jpg,file/gonggao_宠物医保定点医院数量翻倍2.jpg,file/gonggao_宠物医保定点医院数量翻倍3.jpg','医疗改革','全国已有5000家宠物医院接入医保系统覆盖200多个城市','2026-03-04'),(10,'2026-03-04 10:21:09','京东大数据看宠物消费特色','file/gonggao_京东大数据看宠物消费特色1.jpg,file/gonggao_京东大数据看宠物消费特色2.jpg,file/gonggao_京东大数据看宠物消费特色3.jpg','消费看趋势','女性消费者更爱给宠物打扮男性更关注水族和小宠用品','2026-03-04');
/*!40000 ALTER TABLE `gonggao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiuzhufankui`
--

DROP TABLE IF EXISTS `jiuzhufankui`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiuzhufankui` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chongwumingcheng` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物名称',
  `chongwupinzhong` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物品种',
  `chongwufenlei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物分类',
  `chongwuxingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物性别',
  `chongwunianling` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物年龄',
  `shijian` datetime DEFAULT NULL COMMENT '时间',
  `zhiyuanzhezhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '志愿者账号',
  `zhiyuanzhexingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '志愿者姓名',
  `fankuishijian` datetime DEFAULT NULL COMMENT '反馈时间',
  `jiuzhuguocheng` longtext COLLATE utf8mb4_unicode_ci COMMENT '救助过程',
  `chongwudangqianzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物当前状态',
  `houxuanpai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '后续安排',
  `jiuzhuhouzhaopian` longtext COLLATE utf8mb4_unicode_ci COMMENT '救助后照片',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='救助反馈';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiuzhufankui`
--

LOCK TABLES `jiuzhufankui` WRITE;
/*!40000 ALTER TABLE `jiuzhufankui` DISABLE KEYS */;
INSERT INTO `jiuzhufankui` VALUES (1,'2026-03-04 10:21:09','闹闹','纯种血统证书编号吉CKU2023022','犬类','公','8个月','2026-03-04 18:21:09','117','高思涵','2026-03-04 18:21:09','救助过程1','宠物当前状态1','后续安排1','file/jiuzhufankuiJiuzhuhouzhaopian1.jpg,file/jiuzhufankuiJiuzhuhouzhaopian2.jpg,file/jiuzhufankuiJiuzhuhouzhaopian3.jpg','是',''),(2,'2026-03-04 10:21:09','虎子','纯种血统证书编号鄂CKU2023007','犬类','公','2岁','2026-03-04 18:21:09','113','夏浩然','2026-03-04 18:21:09','救助过程2','宠物当前状态2','后续安排2','file/jiuzhufankuiJiuzhuhouzhaopian2.jpg,file/jiuzhufankuiJiuzhuhouzhaopian3.jpg,file/jiuzhufankuiJiuzhuhouzhaopian4.jpg','是',''),(3,'2026-03-04 10:21:09','鹦鹦','纯种','鸟类','公','3岁','2026-03-04 18:21:09','118','顾清颜','2026-03-04 18:21:09','救助过程3','宠物当前状态3','后续安排3','file/jiuzhufankuiJiuzhuhouzhaopian3.jpg,file/jiuzhufankuiJiuzhuhouzhaopian4.jpg,file/jiuzhufankuiJiuzhuhouzhaopian5.jpg','是',''),(4,'2026-03-04 10:21:09','静静','纯种血统证书编号黑CFA2023023','猫类','公','2岁','2026-03-04 18:21:09','115','冯语涵','2026-03-04 18:21:09','救助过程4','宠物当前状态4','后续安排4','file/jiuzhufankuiJiuzhuhouzhaopian4.jpg,file/jiuzhufankuiJiuzhuhouzhaopian5.jpg,file/jiuzhufankuiJiuzhuhouzhaopian6.jpg','是',''),(5,'2026-03-04 10:21:09','锦鲤','纯种','鱼类','公','1岁','2026-03-04 18:21:09','116','王浩宇','2026-03-04 18:21:09','救助过程5','宠物当前状态5','后续安排5','file/jiuzhufankuiJiuzhuhouzhaopian5.jpg,file/jiuzhufankuiJiuzhuhouzhaopian6.jpg,file/jiuzhufankuiJiuzhuhouzhaopian7.jpg','是',''),(6,'2026-03-04 10:21:09','八哥','纯种','鸟类','公','6个月','2026-03-04 18:21:09','121','杨若菲','2026-03-04 18:21:09','救助过程6','宠物当前状态6','后续安排6','file/jiuzhufankuiJiuzhuhouzhaopian6.jpg,file/jiuzhufankuiJiuzhuhouzhaopian7.jpg,file/jiuzhufankuiJiuzhuhouzhaopian8.jpg','是',''),(7,'2026-03-04 10:21:09','壮壮','串串','犬类','公','4岁','2026-03-04 18:21:09','119','陈思远','2026-03-04 18:21:09','救助过程7','宠物当前状态7','后续安排7','file/jiuzhufankuiJiuzhuhouzhaopian7.jpg,file/jiuzhufankuiJiuzhuhouzhaopian8.jpg,file/jiuzhufankuiJiuzhuhouzhaopian9.jpg','是',''),(8,'2026-03-04 10:21:09','糯米','纯种血统证书编号沪CFA2023002','猫类','公','1岁','2026-03-04 18:21:09','112','吴彦辰','2026-03-04 18:21:09','救助过程8','宠物当前状态8','后续安排8','file/jiuzhufankuiJiuzhuhouzhaopian8.jpg,file/jiuzhufankuiJiuzhuhouzhaopian9.jpg,file/jiuzhufankuiJiuzhuhouzhaopian10.jpg','是',''),(9,'2026-03-04 10:21:09','煤球','串串','犬类','公','1岁','2026-03-04 18:21:09','114','张勋民','2026-03-04 18:21:09','救助过程9','宠物当前状态9','后续安排9','file/jiuzhufankuiJiuzhuhouzhaopian9.jpg,file/jiuzhufankuiJiuzhuhouzhaopian10.jpg,file/jiuzhufankuiJiuzhuhouzhaopian11.jpg','是',''),(10,'2026-03-04 10:21:09','红红','纯种','鱼类','公','2岁','2026-03-04 18:21:09','123','沈泽宇','2026-03-04 18:21:09','救助过程10','宠物当前状态10','后续安排10','file/jiuzhufankuiJiuzhuhouzhaopian10.jpg,file/jiuzhufankuiJiuzhuhouzhaopian11.jpg,file/jiuzhufankuiJiuzhuhouzhaopian12.jpg','是','');
/*!40000 ALTER TABLE `jiuzhufankui` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiuzhurenling`
--

DROP TABLE IF EXISTS `jiuzhurenling`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiuzhurenling` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chongwumingcheng` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物名称',
  `chongwupinzhong` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物品种',
  `chongwufenlei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物分类',
  `chongwuxingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物性别',
  `chongwunianling` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物年龄',
  `jiankangzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '健康状态',
  `shijian` datetime DEFAULT NULL COMMENT '时间',
  `shoujihaoma` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号码',
  `zhiyuanzhezhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '志愿者账号',
  `zhiyuanzhexingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '志愿者姓名',
  `renlingshijian` datetime DEFAULT NULL COMMENT '认领时间',
  `jiuzhuzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '救助状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='救助认领';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiuzhurenling`
--

LOCK TABLES `jiuzhurenling` WRITE;
/*!40000 ALTER TABLE `jiuzhurenling` DISABLE KEYS */;
INSERT INTO `jiuzhurenling` VALUES (1,'2026-03-04 10:21:09','闹闹','纯种血统证书编号吉CKU2023022','犬类','公','8个月','健康状态1','2026-03-04 18:21:09','18112345678','117','高思涵','2026-03-04 18:21:09','已救助'),(2,'2026-03-04 10:21:09','虎子','纯种血统证书编号鄂CKU2023007','犬类','公','2岁','健康状态2','2026-03-04 18:21:09','18411223344','113','夏浩然','2026-03-04 18:21:09','已救助'),(3,'2026-03-04 10:21:09','鹦鹦','纯种','鸟类','公','3岁','健康状态3','2026-03-04 18:21:09','18555667788','118','顾清颜','2026-03-04 18:21:09','已救助'),(4,'2026-03-04 10:21:09','静静','纯种血统证书编号黑CFA2023023','猫类','公','2岁','健康状态4','2026-03-04 18:21:09','15622334455','115','冯语涵','2026-03-04 18:21:09','已救助'),(5,'2026-03-04 10:21:09','锦鲤','纯种','鱼类','公','1岁','健康状态5','2026-03-04 18:21:09','13711223344','116','王浩宇','2026-03-04 18:21:09','已救助'),(6,'2026-03-04 10:21:09','八哥','纯种','鸟类','公','6个月','健康状态6','2026-03-04 18:21:09','14833445566','121','杨若菲','2026-03-04 18:21:09','已救助'),(7,'2026-03-04 10:21:09','壮壮','串串','犬类','公','4岁','健康状态7','2026-03-04 18:21:09','18812345678','119','陈思远','2026-03-04 18:21:09','已救助'),(8,'2026-03-04 10:21:09','糯米','纯种血统证书编号沪CFA2023002','猫类','公','1岁','健康状态8','2026-03-04 18:21:09','15911223344','112','吴彦辰','2026-03-04 18:21:09','已救助'),(9,'2026-03-04 10:21:09','煤球','串串','犬类','公','1岁','健康状态9','2026-03-04 18:21:09','13812345678','114','张勋民','2026-03-04 18:21:09','已救助'),(10,'2026-03-04 10:21:09','红红','纯种','鱼类','公','2岁','健康状态10','2026-03-04 18:21:09','17699887766','123','沈泽宇','2026-03-04 18:21:09','已救助');
/*!40000 ALTER TABLE `jiuzhurenling` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2026-03-04 10:21:09','[{\"backMenu\":[{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"任务认领\"],\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\",\"任务认领\",\"删除\"],\"classname\":\"chongwujiuzhuxinxi\",\"menu\":\"宠物救助信息\",\"menuJump\":\"列表\",\"tableName\":\"chongwujiuzhuxinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"救助反馈\"],\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\",\"救助反馈\",\"删除\"],\"classname\":\"jiuzhurenling\",\"menu\":\"救助认领\",\"menuJump\":\"列表\",\"tableName\":\"jiuzhurenling\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\",\"删除\"],\"classname\":\"jiuzhufankui\",\"menu\":\"救助反馈\",\"menuJump\":\"列表\",\"tableName\":\"jiuzhufankui\"}],\"fontClass\":\"icon-common29\",\"menu\":\"宠物救助管理\",\"unicode\":\"&#xee2e;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"查看\"],\"classname\":\"storeup\",\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common27\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xee2c;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\"],\"classname\":\"fuwuzhongxin\",\"menu\":\"服务中心\",\"menuJump\":\"列表\",\"tableName\":\"fuwuzhongxin\"}],\"fontClass\":\"icon-common36\",\"menu\":\"服务中心管理\",\"unicode\":\"&#xee9f;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"forum\",\"menu\":\"我的发布\",\"menuJump\":\"14\",\"tableName\":\"forum\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\"],\"classname\":\"forumReport\",\"menu\":\"论坛举报\",\"menuJump\":\"列表\",\"tableName\":\"forum_report\"}],\"fontClass\":\"icon-common39\",\"menu\":\"社区管理\",\"unicode\":\"&#xeeba;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"领养\"],\"classname\":\"chongwulingyangxinxi\",\"fontClass\":\"icon-common44\",\"menu\":\"宠物领养信息\",\"menuJump\":\"列表\",\"tableName\":\"chongwulingyangxinxi\",\"unicode\":\"&#xef28;\"}],\"fontClass\":\"icon-common44\",\"menu\":\"宠物领养信息\",\"unicode\":\"&#xef28;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"查看\",\"新增\"],\"classname\":\"chongwujiuzhuxinxi\",\"fontClass\":\"icon-common45\",\"menu\":\"宠物救助信息\",\"menuJump\":\"列表\",\"tableName\":\"chongwujiuzhuxinxi\",\"unicode\":\"&#xef3b;\"}],\"fontClass\":\"icon-common45\",\"menu\":\"宠物救助信息\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"修改\",\"查看评论\",\"查看\",\"新增\",\"删除\"],\"classname\":\"forum\",\"menu\":\"社区\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"pathName\":\"zhiyuanzhe\",\"roleName\":\"志愿者\",\"tableName\":\"zhiyuanzhe\"},{\"backMenu\":[{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\",\"删除\"],\"classname\":\"chongwulingyang\",\"menu\":\"宠物领养\",\"menuJump\":\"列表\",\"tableName\":\"chongwulingyang\"}],\"fontClass\":\"icon-common47\",\"menu\":\"宠物领养管理\",\"unicode\":\"&#xef63;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"查看\"],\"classname\":\"storeup\",\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common27\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xee2c;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"forum\",\"menu\":\"我的发布\",\"menuJump\":\"14\",\"tableName\":\"forum\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\"],\"classname\":\"forumReport\",\"menu\":\"论坛举报\",\"menuJump\":\"列表\",\"tableName\":\"forum_report\"}],\"fontClass\":\"icon-common39\",\"menu\":\"社区管理\",\"unicode\":\"&#xeeba;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"领养\"],\"classname\":\"chongwulingyangxinxi\",\"fontClass\":\"icon-common44\",\"menu\":\"宠物领养信息\",\"menuJump\":\"列表\",\"tableName\":\"chongwulingyangxinxi\",\"unicode\":\"&#xef28;\"}],\"fontClass\":\"icon-common44\",\"menu\":\"宠物领养信息\",\"unicode\":\"&#xef28;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"查看\",\"新增\"],\"classname\":\"chongwujiuzhuxinxi\",\"fontClass\":\"icon-common45\",\"menu\":\"宠物救助信息\",\"menuJump\":\"列表\",\"tableName\":\"chongwujiuzhuxinxi\",\"unicode\":\"&#xef3b;\"}],\"fontClass\":\"icon-common45\",\"menu\":\"宠物救助信息\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"修改\",\"查看评论\",\"查看\",\"新增\",\"删除\"],\"classname\":\"forum\",\"menu\":\"社区\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"pathName\":\"yonghu\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"},{\"backMenu\":[{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"users\",\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"yonghu\",\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"classname\":\"zhiyuanzhe\",\"menu\":\"志愿者\",\"menuJump\":\"列表\",\"tableName\":\"zhiyuanzhe\"}],\"fontClass\":\"icon-user4\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"领养\"],\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"chongwulingyangxinxi\",\"menu\":\"宠物领养信息\",\"menuJump\":\"列表\",\"tableName\":\"chongwulingyangxinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"classname\":\"chongwulingyang\",\"menu\":\"宠物领养\",\"menuJump\":\"列表\",\"tableName\":\"chongwulingyang\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"chongwufenlei\",\"menu\":\"宠物分类\",\"menuJump\":\"列表\",\"tableName\":\"chongwufenlei\"}],\"fontClass\":\"icon-common47\",\"menu\":\"宠物领养管理\",\"unicode\":\"&#xef63;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"任务认领\"],\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"chongwujiuzhuxinxi\",\"menu\":\"宠物救助信息\",\"menuJump\":\"列表\",\"tableName\":\"chongwujiuzhuxinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"救助反馈\"],\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"jiuzhurenling\",\"menu\":\"救助认领\",\"menuJump\":\"列表\",\"tableName\":\"jiuzhurenling\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"classname\":\"jiuzhufankui\",\"menu\":\"救助反馈\",\"menuJump\":\"列表\",\"tableName\":\"jiuzhufankui\"}],\"fontClass\":\"icon-common29\",\"menu\":\"宠物救助管理\",\"unicode\":\"&#xee2e;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"gonggao\",\"menu\":\"公告\",\"menuJump\":\"列表\",\"tableName\":\"gonggao\"}],\"fontClass\":\"icon-common50\",\"menu\":\"公告管理\",\"unicode\":\"&#xef96;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"fuwuzhongxin\",\"menu\":\"服务中心\",\"menuJump\":\"列表\",\"tableName\":\"fuwuzhongxin\"}],\"fontClass\":\"icon-common36\",\"menu\":\"服务中心管理\",\"unicode\":\"&#xee9f;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"查看评论\"],\"classname\":\"forum\",\"menu\":\"社区\",\"tableName\":\"forum\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"forumType\",\"menu\":\"论坛类型\",\"menuJump\":\"列表\",\"tableName\":\"forum_type\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"forumReport\",\"menu\":\"论坛举报\",\"menuJump\":\"列表\",\"tableName\":\"forum_report\"}],\"fontClass\":\"icon-common39\",\"menu\":\"社区管理\",\"unicode\":\"&#xeeba;\"},{\"child\":[{\"allButtons\":[\"菜单管理\"],\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"菜单管理\"],\"classname\":\"menu\",\"menu\":\"菜单\",\"menuJump\":\"列表\",\"tableName\":\"menu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"config\",\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"查看\",\"删除\"],\"classname\":\"syslog\",\"menu\":\"操作日志\",\"menuJump\":\"列表\",\"tableName\":\"syslog\"}],\"fontClass\":\"icon-common39\",\"menu\":\"系统管理\",\"unicode\":\"&#xeeba;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"领养\"],\"classname\":\"chongwulingyangxinxi\",\"fontClass\":\"icon-common44\",\"menu\":\"宠物领养信息\",\"menuJump\":\"列表\",\"tableName\":\"chongwulingyangxinxi\",\"unicode\":\"&#xef28;\"}],\"fontClass\":\"icon-common44\",\"menu\":\"宠物领养信息\",\"unicode\":\"&#xef28;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"查看\",\"新增\"],\"classname\":\"chongwujiuzhuxinxi\",\"fontClass\":\"icon-common45\",\"menu\":\"宠物救助信息\",\"menuJump\":\"列表\",\"tableName\":\"chongwujiuzhuxinxi\",\"unicode\":\"&#xef3b;\"}],\"fontClass\":\"icon-common45\",\"menu\":\"宠物救助信息\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"修改\",\"查看评论\",\"查看\",\"新增\",\"删除\"],\"classname\":\"forum\",\"menu\":\"社区\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"pathName\":\"users\",\"roleName\":\"管理员\",\"tableName\":\"users\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `syslog`
--

DROP TABLE IF EXISTS `syslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `syslog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `operation` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户操作',
  `method` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请求方法',
  `params` longtext COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `time` bigint(20) DEFAULT NULL COMMENT '请求时长(毫秒)',
  `ip` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'ip地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `syslog`
--

LOCK TABLES `syslog` WRITE;
/*!40000 ALTER TABLE `syslog` DISABLE KEYS */;
/*!40000 ALTER TABLE `syslog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2026-03-04 10:21:09','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `yonghuzhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `yonghuxingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户姓名',
  `xingbie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1772619820386 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (41,'2026-03-04 10:21:08','file/yonghuTouxiang1.jpg','117','123456','高思涵','女','18112345678'),(42,'2026-03-04 10:21:08','file/yonghuTouxiang2.jpg','113','123456','夏浩然','男','18411223344'),(43,'2026-03-04 10:21:08','file/yonghuTouxiang3.jpg','118','123456','顾清颜','女','18555667788'),(44,'2026-03-04 10:21:08','file/yonghuTouxiang4.jpg','115','123456','冯语涵','女','15622334455'),(45,'2026-03-04 10:21:08','file/yonghuTouxiang5.jpg','116','123456','王浩宇','男','13711223344'),(46,'2026-03-04 10:21:08','file/yonghuTouxiang6.jpg','121','123456','杨若菲','女','14833445566'),(47,'2026-03-04 10:21:08','file/yonghuTouxiang7.jpg','119','123456','陈思远','男','18812345678'),(48,'2026-03-04 10:21:08','file/yonghuTouxiang8.jpg','112','123456','吴彦辰','男','15911223344'),(49,'2026-03-04 10:21:08','file/yonghuTouxiang9.jpg','114','123456','张勋民','男','13812345678'),(50,'2026-03-04 10:21:08','file/yonghuTouxiang10.jpg','123','123456','沈泽宇','男','17699887766'),(1772619820385,'2026-03-04 10:23:40',NULL,'1','1','1','男',NULL);
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zhiyuanzhe`
--

DROP TABLE IF EXISTS `zhiyuanzhe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zhiyuanzhe` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhiyuanzhezhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '志愿者账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `zhiyuanzhexingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '志愿者姓名',
  `xingbie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `fuwuyixiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '服务意向',
  `juzhudizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '居住地址',
  `kefuwushijian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '可服务时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhiyuanzhezhanghao` (`zhiyuanzhezhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='志愿者';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zhiyuanzhe`
--

LOCK TABLES `zhiyuanzhe` WRITE;
/*!40000 ALTER TABLE `zhiyuanzhe` DISABLE KEYS */;
INSERT INTO `zhiyuanzhe` VALUES (11,'2026-03-04 10:21:08','117','123456','file/zhiyuanzheTouxiang1.jpg','高思涵','女','18112345678','是','','区级区域','太原市杏花岭区府西街','8:00-9:00'),(12,'2026-03-04 10:21:08','113','123456','file/zhiyuanzheTouxiang2.jpg','夏浩然','男','18411223344','是','','市级区域','南宁市青秀区民族大道','11:00-12:00'),(13,'2026-03-04 10:21:08','118','123456','file/zhiyuanzheTouxiang3.jpg','顾清颜','女','18555667788','是','','市级区域','拉萨市城关区北京路','14:00-15:00'),(14,'2026-03-04 10:21:08','115','123456','file/zhiyuanzheTouxiang4.jpg','冯语涵','女','15622334455','是','','社区范围','天津市和平区和平路','10:00-11:00'),(15,'2026-03-04 10:21:08','116','123456','file/zhiyuanzheTouxiang5.jpg','王浩宇','男','13711223344','是','','全国范围','广州市天河区天河路385号','17:00-18:00'),(16,'2026-03-04 10:21:08','121','123456','file/zhiyuanzheTouxiang6.jpg','杨若菲','女','14833445566','是','','全国范围','福州市鼓楼区东街口','13:00-14:00'),(17,'2026-03-04 10:21:08','119','123456','file/zhiyuanzheTouxiang7.jpg','陈思远','男','18812345678','是','','市级区域','苏州市姑苏区平江路','9:00-10:00'),(18,'2026-03-04 10:21:08','112','123456','file/zhiyuanzheTouxiang8.jpg','吴彦辰','男','15911223344','是','','县级区域','成都市锦江区春熙路','15:00-16:00'),(19,'2026-03-04 10:21:08','114','123456','file/zhiyuanzheTouxiang9.jpg','张勋民','男','13812345678','是','','受灾区域','北京市朝阳区建国路88号','12:00-13:00'),(20,'2026-03-04 10:21:08','123','123456','file/zhiyuanzheTouxiang10.jpg','沈泽宇','男','17699887766','是','','省级区域','哈尔滨市南岗区中央大街','16:00-17:00');
/*!40000 ALTER TABLE `zhiyuanzhe` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-06 13:37:49
