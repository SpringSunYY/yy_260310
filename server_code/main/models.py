#coding:utf-8
__author__ = "ila"
from django.db import models

from .model import BaseModel

from datetime import datetime



class zhiyuanzhe(BaseModel):
    __doc__ = u'''zhiyuanzhe'''
    __tablename__ = 'zhiyuanzhe'

    __loginUser__='zhiyuanzhezhanghao'


    __authTables__={}
    __authPeople__='是'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __loginUserColumn__='zhiyuanzhezhanghao'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='是'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    zhiyuanzhezhanghao=models.CharField ( max_length=255,null=False,unique=True, verbose_name='志愿者账号',db_column='zhiyuanzhezhanghao')
    mima=models.CharField ( max_length=255,null=False, unique=False, verbose_name='密码',db_column='mima')
    touxiang=models.TextField   (  null=True, unique=False, verbose_name='头像',db_column='touxiang')
    zhiyuanzhexingming=models.CharField ( max_length=255,null=False, unique=False, verbose_name='志愿者姓名',db_column='zhiyuanzhexingming')
    xingbie=models.CharField ( max_length=255, null=True, unique=False, verbose_name='性别',db_column='xingbie')
    lianxidianhua=models.CharField ( max_length=255, null=True, unique=False, verbose_name='联系电话',db_column='lianxidianhua')
    sfsh=models.CharField ( max_length=255, null=True, unique=False,default='待审核', verbose_name='是否审核',db_column='sfsh')
    shhf=models.TextField   (  null=True, unique=False, verbose_name='回复内容',db_column='shhf')
    fuwuyixiang=models.TextField   (  null=True, unique=False, verbose_name='服务意向',db_column='fuwuyixiang')
    juzhudizhi=models.CharField ( max_length=255, null=True, unique=False, verbose_name='居住地址',db_column='juzhudizhi')
    kefuwushijian=models.CharField ( max_length=255, null=True, unique=False, verbose_name='可服务时间',db_column='kefuwushijian')
    '''
    zhiyuanzhezhanghao=VARCHAR
    mima=VARCHAR
    touxiang=Text
    zhiyuanzhexingming=VARCHAR
    xingbie=VARCHAR
    lianxidianhua=VARCHAR
    sfsh=VARCHAR
    shhf=Text
    fuwuyixiang=Text
    juzhudizhi=VARCHAR
    kefuwushijian=VARCHAR
    '''
    class Meta:
        db_table = 'zhiyuanzhe'
        verbose_name = verbose_name_plural = '志愿者'
class config(BaseModel):
    __doc__ = u'''config'''
    __tablename__ = 'config'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    name=models.CharField ( max_length=255,null=False, unique=False, verbose_name='名称',db_column='name')
    value=models.TextField   (  null=True, unique=False, verbose_name='值',db_column='value')
    '''
    name=VARCHAR
    value=Text
    '''
    class Meta:
        db_table = 'config'
        verbose_name = verbose_name_plural = '轮播图'
class users(BaseModel):
    __doc__ = u'''users'''
    __tablename__ = 'users'



    __authTables__={}
    __authPeople__='是'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __loginUserColumn__='username'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='是' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    username=models.CharField ( max_length=255,null=False, unique=False, verbose_name='用户名',db_column='username')
    password=models.CharField ( max_length=255,null=False, unique=False, verbose_name='密码',db_column='password')
    role=models.CharField ( max_length=255, null=True, unique=False, verbose_name='角色',db_column='role')
    '''
    username=VARCHAR
    password=VARCHAR
    role=VARCHAR
    '''
    class Meta:
        db_table = 'users'
        verbose_name = verbose_name_plural = '管理员'
class yonghu(BaseModel):
    __doc__ = u'''yonghu'''
    __tablename__ = 'yonghu'

    __loginUser__='yonghuzhanghao'


    __authTables__={}
    __authPeople__='是'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __loginUserColumn__='yonghuzhanghao'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    touxiang=models.TextField   (  null=True, unique=False, verbose_name='头像',db_column='touxiang')
    yonghuzhanghao=models.CharField ( max_length=255,null=False,unique=True, verbose_name='用户账号',db_column='yonghuzhanghao')
    mima=models.CharField ( max_length=255,null=False, unique=False, verbose_name='密码',db_column='mima')
    yonghuxingming=models.CharField ( max_length=255,null=False, unique=False, verbose_name='用户姓名',db_column='yonghuxingming')
    xingbie=models.CharField ( max_length=255, null=True, unique=False, verbose_name='性别',db_column='xingbie')
    shoujihaoma=models.CharField ( max_length=255, null=True, unique=False, verbose_name='手机号码',db_column='shoujihaoma')
    '''
    touxiang=Text
    yonghuzhanghao=VARCHAR
    mima=VARCHAR
    yonghuxingming=VARCHAR
    xingbie=VARCHAR
    shoujihaoma=VARCHAR
    '''
    class Meta:
        db_table = 'yonghu'
        verbose_name = verbose_name_plural = '用户'
class chongwulingyangxinxi(BaseModel):
    __doc__ = u'''chongwulingyangxinxi'''
    __tablename__ = 'chongwulingyangxinxi'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    chongwumingcheng=models.CharField ( max_length=255,null=False, unique=False, verbose_name='宠物名称',db_column='chongwumingcheng')
    chongwutupian=models.TextField   (  null=True, unique=False, verbose_name='宠物图片',db_column='chongwutupian')
    chongwupinzhong=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物品种',db_column='chongwupinzhong')
    chongwuxingbie=models.CharField ( max_length=255,null=False, unique=False, verbose_name='宠物性别',db_column='chongwuxingbie')
    shifoujueyu=models.CharField ( max_length=255, null=True, unique=False, verbose_name='是否绝育',db_column='shifoujueyu')
    chongwunianling=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物年龄',db_column='chongwunianling')
    lingyangdidian=models.CharField ( max_length=255, null=True, unique=False, verbose_name='领养地点',db_column='lingyangdidian')
    lianxidianhua=models.CharField ( max_length=255, null=True, unique=False, verbose_name='联系电话',db_column='lianxidianhua')
    chongwuxiangqing=models.TextField   (  null=True, unique=False, verbose_name='宠物详情',db_column='chongwuxiangqing')
    chongwuzhuangtai=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物状态',db_column='chongwuzhuangtai')
    storeupNumber=models.IntegerField  (  null=True, unique=False, verbose_name='收藏数量',db_column='storeup_number')
    '''
    chongwumingcheng=VARCHAR
    chongwutupian=Text
    chongwupinzhong=VARCHAR
    chongwuxingbie=VARCHAR
    shifoujueyu=VARCHAR
    chongwunianling=VARCHAR
    lingyangdidian=VARCHAR
    lianxidianhua=VARCHAR
    chongwuxiangqing=Text
    chongwuzhuangtai=VARCHAR
    storeupNumber=Integer
    '''
    class Meta:
        db_table = 'chongwulingyangxinxi'
        verbose_name = verbose_name_plural = '宠物领养信息'
class storeup(BaseModel):
    __doc__ = u'''storeup'''
    __tablename__ = 'storeup'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='是'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    userid=models.BigIntegerField  ( null=False, unique=False, verbose_name='用户id',db_column='userid')
    refid=models.BigIntegerField  (  null=True, unique=False, verbose_name='refid',db_column='refid')
    tablename=models.CharField ( max_length=255, null=True, unique=False, verbose_name='表名',db_column='tablename')
    name=models.CharField ( max_length=255,null=False, unique=False, verbose_name='名称',db_column='name')
    picture=models.TextField   ( null=False, unique=False, verbose_name='图片',db_column='picture')
    type=models.CharField ( max_length=255, null=True, unique=False, verbose_name='类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',db_column='type')
    inteltype=models.CharField ( max_length=255, null=True, unique=False, verbose_name='推荐类型',db_column='inteltype')
    remark=models.CharField ( max_length=255, null=True, unique=False, verbose_name='备注',db_column='remark')
    '''
    userid=BigInteger
    refid=BigInteger
    tablename=VARCHAR
    name=VARCHAR
    picture=Text
    type=VARCHAR
    inteltype=VARCHAR
    remark=VARCHAR
    '''
    class Meta:
        db_table = 'storeup'
        verbose_name = verbose_name_plural = '我的收藏'
class chongwulingyang(BaseModel):
    __doc__ = u'''chongwulingyang'''
    __tablename__ = 'chongwulingyang'



    __authTables__={'yonghuzhanghao':'yonghu',}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='是'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    chongwumingcheng=models.CharField ( max_length=255,null=False, unique=False, verbose_name='宠物名称',db_column='chongwumingcheng')
    chongwupinzhong=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物品种',db_column='chongwupinzhong')
    chongwuxingbie=models.CharField ( max_length=255,null=False, unique=False, verbose_name='宠物性别',db_column='chongwuxingbie')
    chongwunianling=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物年龄',db_column='chongwunianling')
    shenqingshijian=models.DateTimeField  (  null=True, unique=False, verbose_name='申请时间',db_column='shenqingshijian')
    shenqingshuoming=models.TextField   (  null=True, unique=False, verbose_name='申请说明',db_column='shenqingshuoming')
    huanjingtupian=models.TextField   (  null=True, unique=False, verbose_name='环境图片',db_column='huanjingtupian')
    yonghuzhanghao=models.CharField ( max_length=255, null=True, unique=False, verbose_name='用户账号',db_column='yonghuzhanghao')
    yonghuxingming=models.CharField ( max_length=255, null=True, unique=False, verbose_name='用户姓名',db_column='yonghuxingming')
    shoujihaoma=models.CharField ( max_length=255, null=True, unique=False, verbose_name='手机号码',db_column='shoujihaoma')
    sfsh=models.CharField ( max_length=255, null=True, unique=False, verbose_name='是否审核',db_column='sfsh')
    shhf=models.TextField   (  null=True, unique=False, verbose_name='回复内容',db_column='shhf')
    jiatinghuanjingmiaoshu=models.TextField   (  null=True, unique=False, verbose_name='家庭环境描述',db_column='jiatinghuanjingmiaoshu')
    '''
    chongwumingcheng=VARCHAR
    chongwupinzhong=VARCHAR
    chongwuxingbie=VARCHAR
    chongwunianling=VARCHAR
    shenqingshijian=DateTime
    shenqingshuoming=Text
    huanjingtupian=Text
    yonghuzhanghao=VARCHAR
    yonghuxingming=VARCHAR
    shoujihaoma=VARCHAR
    sfsh=VARCHAR
    shhf=Text
    jiatinghuanjingmiaoshu=Text
    '''
    class Meta:
        db_table = 'chongwulingyang'
        verbose_name = verbose_name_plural = '宠物领养'
class gonggao(BaseModel):
    __doc__ = u'''gonggao'''
    __tablename__ = 'gonggao'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    biaoti=models.CharField ( max_length=255,null=False, unique=False, verbose_name='标题',db_column='biaoti')
    fengmian=models.TextField   (  null=True, unique=False, verbose_name='封面',db_column='fengmian')
    jianjie=models.TextField   (  null=True, unique=False, verbose_name='简介',db_column='jianjie')
    neirong=models.TextField   (  null=True, unique=False, verbose_name='内容',db_column='neirong')
    faburiqi=models.DateField   (  null=True, unique=False, verbose_name='发布日期',db_column='faburiqi')
    '''
    biaoti=VARCHAR
    fengmian=Text
    jianjie=Text
    neirong=Text
    faburiqi=Date
    '''
    class Meta:
        db_table = 'gonggao'
        verbose_name = verbose_name_plural = '公告'
class chongwufenlei(BaseModel):
    __doc__ = u'''chongwufenlei'''
    __tablename__ = 'chongwufenlei'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    chongwufenlei=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物分类',db_column='chongwufenlei')
    '''
    chongwufenlei=VARCHAR
    '''
    class Meta:
        db_table = 'chongwufenlei'
        verbose_name = verbose_name_plural = '宠物分类'
class menu(BaseModel):
    __doc__ = u'''menu'''
    __tablename__ = 'menu'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='是'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    menujson=models.TextField   ( null=False, unique=False, verbose_name='菜单',db_column='menujson')
    '''
    menujson=Text
    '''
    class Meta:
        db_table = 'menu'
        verbose_name = verbose_name_plural = '菜单'
class syslog(BaseModel):
    __doc__ = u'''syslog'''
    __tablename__ = 'syslog'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    username=models.CharField ( max_length=255,null=False, unique=False, verbose_name='用户名',db_column='username')
    operation=models.CharField ( max_length=255,null=False, unique=False, verbose_name='用户操作',db_column='operation')
    method=models.CharField ( max_length=255, null=True, unique=False, verbose_name='请求方法',db_column='method')
    params=models.TextField   (  null=True, unique=False, verbose_name='请求参数',db_column='params')
    time=models.BigIntegerField  (  null=True, unique=False, verbose_name='请求时长(毫秒)',db_column='time')
    ip=models.CharField ( max_length=255, null=True, unique=False, verbose_name='ip地址',db_column='ip')
    '''
    username=VARCHAR
    operation=VARCHAR
    method=VARCHAR
    params=Text
    time=BigInteger
    ip=VARCHAR
    '''
    class Meta:
        db_table = 'syslog'
        verbose_name = verbose_name_plural = '操作日志'
class chongwujiuzhuxinxi(BaseModel):
    __doc__ = u'''chongwujiuzhuxinxi'''
    __tablename__ = 'chongwujiuzhuxinxi'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    chongwumingcheng=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物名称',db_column='chongwumingcheng')
    xianchangzhaopian=models.TextField   (  null=True, unique=False, verbose_name='现场照片',db_column='xianchangzhaopian')
    chongwupinzhong=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物品种',db_column='chongwupinzhong')
    chongwufenlei=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物分类',db_column='chongwufenlei')
    chongwuxingbie=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物性别',db_column='chongwuxingbie')
    chongwunianling=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物年龄',db_column='chongwunianling')
    jiankangzhuangtai=models.CharField ( max_length=255, null=True, unique=False, verbose_name='健康状态',db_column='jiankangzhuangtai')
    shijian=models.DateTimeField  (  null=True, unique=False, verbose_name='时间',db_column='shijian')
    jiuzhuzhuangtai=models.CharField ( max_length=255, null=True, unique=False, verbose_name='救助状态',db_column='jiuzhuzhuangtai')
    shoujihaoma=models.CharField ( max_length=255, null=True, unique=False, verbose_name='手机号码',db_column='shoujihaoma')
    longitude=models.FloatField   (  null=True, unique=False, verbose_name='经度',db_column='longitude')
    latitude=models.FloatField   (  null=True, unique=False, verbose_name='纬度',db_column='latitude')
    fulladdress=models.CharField ( max_length=255, null=True, unique=False, verbose_name='地址',db_column='fulladdress')
    '''
    chongwumingcheng=VARCHAR
    xianchangzhaopian=Text
    chongwupinzhong=VARCHAR
    chongwufenlei=VARCHAR
    chongwuxingbie=VARCHAR
    chongwunianling=VARCHAR
    jiankangzhuangtai=VARCHAR
    shijian=DateTime
    jiuzhuzhuangtai=VARCHAR
    shoujihaoma=VARCHAR
    longitude=Float
    latitude=Float
    fulladdress=VARCHAR
    '''
    class Meta:
        db_table = 'chongwujiuzhuxinxi'
        verbose_name = verbose_name_plural = '宠物救助信息'
class jiuzhurenling(BaseModel):
    __doc__ = u'''jiuzhurenling'''
    __tablename__ = 'jiuzhurenling'



    __authTables__={'zhiyuanzhezhanghao':'zhiyuanzhe',}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    chongwumingcheng=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物名称',db_column='chongwumingcheng')
    chongwupinzhong=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物品种',db_column='chongwupinzhong')
    chongwufenlei=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物分类',db_column='chongwufenlei')
    chongwuxingbie=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物性别',db_column='chongwuxingbie')
    chongwunianling=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物年龄',db_column='chongwunianling')
    jiankangzhuangtai=models.CharField ( max_length=255, null=True, unique=False, verbose_name='健康状态',db_column='jiankangzhuangtai')
    shijian=models.DateTimeField  (  null=True, unique=False, verbose_name='时间',db_column='shijian')
    shoujihaoma=models.CharField ( max_length=255, null=True, unique=False, verbose_name='手机号码',db_column='shoujihaoma')
    zhiyuanzhezhanghao=models.CharField ( max_length=255, null=True, unique=False, verbose_name='志愿者账号',db_column='zhiyuanzhezhanghao')
    zhiyuanzhexingming=models.CharField ( max_length=255, null=True, unique=False, verbose_name='志愿者姓名',db_column='zhiyuanzhexingming')
    renlingshijian=models.DateTimeField  (  null=True, unique=False, verbose_name='认领时间',db_column='renlingshijian')
    jiuzhuzhuangtai=models.CharField ( max_length=255, null=True, unique=False, verbose_name='救助状态',db_column='jiuzhuzhuangtai')
    '''
    chongwumingcheng=VARCHAR
    chongwupinzhong=VARCHAR
    chongwufenlei=VARCHAR
    chongwuxingbie=VARCHAR
    chongwunianling=VARCHAR
    jiankangzhuangtai=VARCHAR
    shijian=DateTime
    shoujihaoma=VARCHAR
    zhiyuanzhezhanghao=VARCHAR
    zhiyuanzhexingming=VARCHAR
    renlingshijian=DateTime
    jiuzhuzhuangtai=VARCHAR
    '''
    class Meta:
        db_table = 'jiuzhurenling'
        verbose_name = verbose_name_plural = '救助认领'
class jiuzhufankui(BaseModel):
    __doc__ = u'''jiuzhufankui'''
    __tablename__ = 'jiuzhufankui'



    __authTables__={'zhiyuanzhezhanghao':'zhiyuanzhe',}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='是'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    chongwumingcheng=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物名称',db_column='chongwumingcheng')
    chongwupinzhong=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物品种',db_column='chongwupinzhong')
    chongwufenlei=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物分类',db_column='chongwufenlei')
    chongwuxingbie=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物性别',db_column='chongwuxingbie')
    chongwunianling=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物年龄',db_column='chongwunianling')
    shijian=models.DateTimeField  (  null=True, unique=False, verbose_name='时间',db_column='shijian')
    zhiyuanzhezhanghao=models.CharField ( max_length=255, null=True, unique=False, verbose_name='志愿者账号',db_column='zhiyuanzhezhanghao')
    zhiyuanzhexingming=models.CharField ( max_length=255, null=True, unique=False, verbose_name='志愿者姓名',db_column='zhiyuanzhexingming')
    fankuishijian=models.DateTimeField  (  null=True, unique=False, verbose_name='反馈时间',db_column='fankuishijian')
    jiuzhuguocheng=models.TextField   (  null=True, unique=False, verbose_name='救助过程',db_column='jiuzhuguocheng')
    chongwudangqianzhuangtai=models.CharField ( max_length=255, null=True, unique=False, verbose_name='宠物当前状态',db_column='chongwudangqianzhuangtai')
    houxuanpai=models.CharField ( max_length=255, null=True, unique=False, verbose_name='后续安排',db_column='houxuanpai')
    jiuzhuhouzhaopian=models.TextField   (  null=True, unique=False, verbose_name='救助后照片',db_column='jiuzhuhouzhaopian')
    sfsh=models.CharField ( max_length=255, null=True, unique=False,default='待审核', verbose_name='是否审核',db_column='sfsh')
    shhf=models.TextField   (  null=True, unique=False, verbose_name='回复内容',db_column='shhf')
    '''
    chongwumingcheng=VARCHAR
    chongwupinzhong=VARCHAR
    chongwufenlei=VARCHAR
    chongwuxingbie=VARCHAR
    chongwunianling=VARCHAR
    shijian=DateTime
    zhiyuanzhezhanghao=VARCHAR
    zhiyuanzhexingming=VARCHAR
    fankuishijian=DateTime
    jiuzhuguocheng=Text
    chongwudangqianzhuangtai=VARCHAR
    houxuanpai=VARCHAR
    jiuzhuhouzhaopian=Text
    sfsh=VARCHAR
    shhf=Text
    '''
    class Meta:
        db_table = 'jiuzhufankui'
        verbose_name = verbose_name_plural = '救助反馈'
class forum(BaseModel):
    __doc__ = u'''forum'''
    __tablename__ = 'forum'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='是'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='是'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    title=models.CharField ( max_length=255, null=True, unique=False, verbose_name='帖子标题',db_column='title')
    content=models.TextField   ( null=False, unique=False, verbose_name='帖子内容',db_column='content')
    parentid=models.BigIntegerField  (  null=True, unique=False, verbose_name='父节点id',db_column='parentid')
    userid=models.BigIntegerField  ( null=False, unique=False, verbose_name='用户id',db_column='userid')
    username=models.CharField ( max_length=255, null=True, unique=False, verbose_name='用户名',db_column='username')
    avatarurl=models.TextField   (  null=True, unique=False, verbose_name='头像',db_column='avatarurl')
    isdone=models.CharField ( max_length=255, null=True, unique=False, verbose_name='状态',db_column='isdone')
    isTop=models.IntegerField  (  null=True, unique=False,default='0', verbose_name='是否置顶',db_column='is_top')
    topTime=models.DateTimeField  (  null=True, unique=False, verbose_name='置顶时间',db_column='top_time')
    typeName=models.CharField ( max_length=255, null=True, unique=False, verbose_name='分类名称',db_column='type_name')
    cover=models.TextField   (  null=True, unique=False, verbose_name='封面',db_column='cover')
    isAnonymous=models.IntegerField  (  null=True, unique=False,default='0', verbose_name='是否匿名',db_column='is_anonymous')
    isDel=models.IntegerField  (  null=True, unique=False,default='0', verbose_name='是否删除',db_column='is_del')
    '''
    title=VARCHAR
    content=Text
    parentid=BigInteger
    userid=BigInteger
    username=VARCHAR
    avatarurl=Text
    isdone=VARCHAR
    isTop=Integer
    topTime=DateTime
    typeName=VARCHAR
    cover=Text
    isAnonymous=Integer
    isDel=Integer
    '''
    class Meta:
        db_table = 'forum'
        verbose_name = verbose_name_plural = '社区'
class forum_type(BaseModel):
    __doc__ = u'''forum_type'''
    __tablename__ = 'forumType'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    typeName=models.CharField ( max_length=255, null=True, unique=False, verbose_name='分类名称',db_column='type_name')
    '''
    typeName=VARCHAR
    '''
    class Meta:
        db_table = 'forum_type'
        verbose_name = verbose_name_plural = '论坛类型'
class forum_report(BaseModel):
    __doc__ = u'''forum_report'''
    __tablename__ = 'forumReport'



    __authTables__={}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='是'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    forumId=models.BigIntegerField  (  null=True, unique=False, verbose_name='论坛Id',db_column='forum_id')
    title=models.CharField ( max_length=255, null=True, unique=False, verbose_name='帖子标题',db_column='title')
    reportUserid=models.BigIntegerField  ( null=False, unique=False, verbose_name='举报人id',db_column='report_userid')
    reportUsername=models.CharField ( max_length=255, null=True, unique=False, verbose_name='举报人账号',db_column='report_username')
    reportedUserid=models.BigIntegerField  ( null=False, unique=False, verbose_name='被举报人id',db_column='reported_userid')
    reportedUsername=models.CharField ( max_length=255, null=True, unique=False, verbose_name='被举报人账号',db_column='reported_username')
    reason=models.TextField   ( null=False, unique=False, verbose_name='举报原因',db_column='reason')
    images=models.TextField   (  null=True, unique=False, verbose_name='举报图片',db_column='images')
    suggestion=models.TextField   ( null=False, unique=False, verbose_name='处理建议',db_column='suggestion')
    status=models.CharField ( max_length=255, null=True, unique=False,default='待处理', verbose_name='处理状态',db_column='status')
    reportType=models.CharField ( max_length=255, null=True, unique=False,default='主题帖举报', verbose_name='举报类型',db_column='report_type')
    userid=models.BigIntegerField  ( null=False, unique=False, verbose_name='用户id',db_column='userid')
    '''
    forumId=BigInteger
    title=VARCHAR
    reportUserid=BigInteger
    reportUsername=VARCHAR
    reportedUserid=BigInteger
    reportedUsername=VARCHAR
    reason=Text
    images=Text
    suggestion=Text
    status=VARCHAR
    reportType=VARCHAR
    userid=BigInteger
    '''
    class Meta:
        db_table = 'forum_report'
        verbose_name = verbose_name_plural = '论坛举报'
class fuwuzhongxin(BaseModel):
    __doc__ = u'''fuwuzhongxin'''
    __tablename__ = 'fuwuzhongxin'



    __authTables__={'zhiyuanzhezhanghao':'zhiyuanzhe',}
    __authPeople__='否'#用户表，表属性loginUserColumn对应的值就是用户名字段，mima就是密码字段
    __sfsh__='否'#表sfsh(是否审核，”是”或”否”)字段和sfhf(审核回复)字段，后台列表(page)的操作中要多一个”审核”按钮，点击”审核”弹出一个页面，包含”是否审核”和”审核回复”，点击确定调用update接口，修改sfsh和sfhf两个字段。
    __authSeparate__='否'#后台列表权限
    __thumbsUp__='否'#表属性thumbsUp[是/否]，新增thumbsupnum赞和crazilynum踩字段
    __intelRecom__='否'#智能推荐功能(表属性：[intelRecom（是/否）],新增clicktime[前端不显示该字段]字段（调用info/detail接口的时候更新），按clicktime排序查询)
    __browseClick__='否'#表属性[browseClick:是/否]，点击字段（clicknum），调用info/detail接口的时候后端自动+1）、投票功能（表属性[vote:是/否]，投票字段（votenum）,调用vote接口后端votenum+1
    __foreEndListAuth__='否'#前台列表权限foreEndListAuth[是/否]；当foreEndListAuth=是，刷的表新增用户字段userid，前台list列表接口仅能查看自己的记录和add接口后台赋值userid的值
    __foreEndList__='否'#表属性[foreEndList]前台list:和后台默认的list列表页相似,只是摆在前台,否:指没有此页,是:表示有此页(不需要登陆即可查看),前要登:表示有此页且需要登陆后才能查看
    __isAdmin__='否' #表属性isAdmin=”是”,刷出来的用户表也是管理员，即page和list可以查看所有人的考试记录(同时应用于其他表)
    addtime = models.DateTimeField(auto_now_add=False, verbose_name=u'创建时间')
    zhiyuanzhezhanghao=models.CharField ( max_length=255, null=True, unique=False, verbose_name='志愿者账号',db_column='zhiyuanzhezhanghao')
    zhiyuanzhexingming=models.CharField ( max_length=255, null=True, unique=False, verbose_name='志愿者姓名',db_column='zhiyuanzhexingming')
    fuwucishu=models.IntegerField  (  null=True, unique=False, verbose_name='服务次数',db_column='fuwucishu')
    fuwushizhang=models.FloatField   (  null=True, unique=False, verbose_name='服务时长',db_column='fuwushizhang')
    pingjunpingjiaxingji=models.FloatField   (  null=True, unique=False, verbose_name='平均评价星极',db_column='pingjunpingjiaxingji')
    pingjia=models.TextField   (  null=True, unique=False, verbose_name='评价',db_column='pingjia')
    fuwushijian=models.DateTimeField  (  null=True, unique=False, verbose_name='服务时间',db_column='fuwushijian')
    '''
    zhiyuanzhezhanghao=VARCHAR
    zhiyuanzhexingming=VARCHAR
    fuwucishu=Integer
    fuwushizhang=Float
    pingjunpingjiaxingji=Float
    pingjia=Text
    fuwushijian=DateTime
    '''
    class Meta:
        db_table = 'fuwuzhongxin'
        verbose_name = verbose_name_plural = '服务中心'
