# coding:utf-8
__author__ = "ila"

import os
from django.urls import path
from main import schema_v
from dj2 import views
# from dj2.settings import dbName as schemaName

# url规则列表
urlpatterns = [
]
# main app的路径
mainDir = os.path.join(os.getcwd(), "main")

# 过滤文件的列表
excludeList = [
    "schema_v.py",
]

# 循环当前目录下的py文件

view_tuple = set()
for i in os.listdir(mainDir):
    if i not in excludeList and i[-5:] == "_v.py":
        viewName = i[:-3]  # 去掉.py后缀字符串
        view_tuple.add("from main import {}".format(viewName))

# 组合成import字符串
import_str = '\n'.join(view_tuple)
# print(import_str)
exec(import_str)

urlpatterns.extend(
    [
        path(r'zhiyuanzhe/register',eval("Zhiyuanzhe_v.zhiyuanzhe_register")),
        path(r'zhiyuanzhe/login',eval("Zhiyuanzhe_v.zhiyuanzhe_login")),
        path(r'zhiyuanzhe/resetPass',eval("Zhiyuanzhe_v.zhiyuanzhe_resetPass")),
        path(r'zhiyuanzhe/session',eval("Zhiyuanzhe_v.zhiyuanzhe_session")),
        path(r'zhiyuanzhe/default',eval("Zhiyuanzhe_v.zhiyuanzhe_default")),
        path(r'zhiyuanzhe/page',eval("Zhiyuanzhe_v.zhiyuanzhe_page")),
        path(r'zhiyuanzhe/autoSort',eval("Zhiyuanzhe_v.zhiyuanzhe_autoSort")),
        path(r'zhiyuanzhe/autoSort2',eval("Zhiyuanzhe_v.zhiyuanzhe_autoSort2")),
        path(r'zhiyuanzhe/save',eval("Zhiyuanzhe_v.zhiyuanzhe_save")),
        path(r'zhiyuanzhe/add',eval("Zhiyuanzhe_v.zhiyuanzhe_add")),
        path(r'zhiyuanzhe/default',eval("Zhiyuanzhe_v.zhiyuanzhe_default")),
        path(r'zhiyuanzhe/update',eval("Zhiyuanzhe_v.zhiyuanzhe_update")),
        path(r'zhiyuanzhe/delete',eval("Zhiyuanzhe_v.zhiyuanzhe_delete")),
        path(r'zhiyuanzhe/importExcel',eval("Zhiyuanzhe_v.zhiyuanzhe_importExcel")),
        path(r'zhiyuanzhe/sendemail',eval("Zhiyuanzhe_v.zhiyuanzhe_sendemail")),
        path(r'zhiyuanzhe/thumbsup/<id_>',eval("Zhiyuanzhe_v.zhiyuanzhe_thumbsup")),
        path(r'zhiyuanzhe/info/<id_>',eval("Zhiyuanzhe_v.zhiyuanzhe_info")),
        path(r'zhiyuanzhe/detail/<id_>',eval("Zhiyuanzhe_v.zhiyuanzhe_detail")),
        path(r'zhiyuanzhe/vote/<id_>',eval("Zhiyuanzhe_v.zhiyuanzhe_vote")),

        path(r'zhiyuanzhe/lists',eval("Zhiyuanzhe_v.zhiyuanzhe_lists")),
        path(r'zhiyuanzhe/query',eval("Zhiyuanzhe_v.zhiyuanzhe_query")),

        path(r'zhiyuanzhe/list',eval("Zhiyuanzhe_v.zhiyuanzhe_list")),

        path(r'config/default',eval("Config_v.config_default")),
        path(r'config/page',eval("Config_v.config_page")),
        path(r'config/autoSort',eval("Config_v.config_autoSort")),
        path(r'config/autoSort2',eval("Config_v.config_autoSort2")),
        path(r'config/save',eval("Config_v.config_save")),
        path(r'config/add',eval("Config_v.config_add")),
        path(r'config/default',eval("Config_v.config_default")),
        path(r'config/update',eval("Config_v.config_update")),
        path(r'config/delete',eval("Config_v.config_delete")),
        path(r'config/importExcel',eval("Config_v.config_importExcel")),
        path(r'config/sendemail',eval("Config_v.config_sendemail")),
        path(r'config/thumbsup/<id_>',eval("Config_v.config_thumbsup")),
        path(r'config/info/<id_>',eval("Config_v.config_info")),
        path(r'config/detail/<id_>',eval("Config_v.config_detail")),
        path(r'config/vote/<id_>',eval("Config_v.config_vote")),

        path(r'config/lists',eval("Config_v.config_lists")),
        path(r'config/query',eval("Config_v.config_query")),

        path(r'config/list',eval("Config_v.config_list")),

        path(r'users/register',eval("Users_v.users_register")),
        path(r'users/login',eval("Users_v.users_login")),
        path(r'users/resetPass',eval("Users_v.users_resetPass")),
        path(r'users/session',eval("Users_v.users_session")),
        path(r'users/default',eval("Users_v.users_default")),
        path(r'users/page',eval("Users_v.users_page")),
        path(r'users/autoSort',eval("Users_v.users_autoSort")),
        path(r'users/autoSort2',eval("Users_v.users_autoSort2")),
        path(r'users/save',eval("Users_v.users_save")),
        path(r'users/add',eval("Users_v.users_add")),
        path(r'users/default',eval("Users_v.users_default")),
        path(r'users/update',eval("Users_v.users_update")),
        path(r'users/delete',eval("Users_v.users_delete")),
        path(r'users/importExcel',eval("Users_v.users_importExcel")),
        path(r'users/sendemail',eval("Users_v.users_sendemail")),
        path(r'users/thumbsup/<id_>',eval("Users_v.users_thumbsup")),
        path(r'users/info/<id_>',eval("Users_v.users_info")),
        path(r'users/detail/<id_>',eval("Users_v.users_detail")),
        path(r'users/vote/<id_>',eval("Users_v.users_vote")),

        path(r'users/lists',eval("Users_v.users_lists")),
        path(r'users/query',eval("Users_v.users_query")),

        path(r'users/list',eval("Users_v.users_list")),

        path(r'yonghu/register',eval("Yonghu_v.yonghu_register")),
        path(r'yonghu/login',eval("Yonghu_v.yonghu_login")),
        path(r'yonghu/resetPass',eval("Yonghu_v.yonghu_resetPass")),
        path(r'yonghu/session',eval("Yonghu_v.yonghu_session")),
        path(r'yonghu/default',eval("Yonghu_v.yonghu_default")),
        path(r'yonghu/page',eval("Yonghu_v.yonghu_page")),
        path(r'yonghu/autoSort',eval("Yonghu_v.yonghu_autoSort")),
        path(r'yonghu/autoSort2',eval("Yonghu_v.yonghu_autoSort2")),
        path(r'yonghu/save',eval("Yonghu_v.yonghu_save")),
        path(r'yonghu/add',eval("Yonghu_v.yonghu_add")),
        path(r'yonghu/default',eval("Yonghu_v.yonghu_default")),
        path(r'yonghu/update',eval("Yonghu_v.yonghu_update")),
        path(r'yonghu/delete',eval("Yonghu_v.yonghu_delete")),
        path(r'yonghu/importExcel',eval("Yonghu_v.yonghu_importExcel")),
        path(r'yonghu/sendemail',eval("Yonghu_v.yonghu_sendemail")),
        path(r'yonghu/thumbsup/<id_>',eval("Yonghu_v.yonghu_thumbsup")),
        path(r'yonghu/info/<id_>',eval("Yonghu_v.yonghu_info")),
        path(r'yonghu/detail/<id_>',eval("Yonghu_v.yonghu_detail")),
        path(r'yonghu/vote/<id_>',eval("Yonghu_v.yonghu_vote")),

        path(r'yonghu/lists',eval("Yonghu_v.yonghu_lists")),
        path(r'yonghu/query',eval("Yonghu_v.yonghu_query")),

        path(r'yonghu/list',eval("Yonghu_v.yonghu_list")),

        path(r'chongwulingyangxinxi/default',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_default")),
        path(r'chongwulingyangxinxi/page',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_page")),
        path(r'chongwulingyangxinxi/autoSort',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_autoSort")),
        path(r'chongwulingyangxinxi/autoSort2',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_autoSort2")),
        path(r'chongwulingyangxinxi/save',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_save")),
        path(r'chongwulingyangxinxi/add',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_add")),
        path(r'chongwulingyangxinxi/default',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_default")),
        path(r'chongwulingyangxinxi/update',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_update")),
        path(r'chongwulingyangxinxi/delete',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_delete")),
        path(r'chongwulingyangxinxi/importExcel',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_importExcel")),
        path(r'chongwulingyangxinxi/sendemail',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_sendemail")),
        path(r'chongwulingyangxinxi/thumbsup/<id_>',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_thumbsup")),
        path(r'chongwulingyangxinxi/info/<id_>',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_info")),
        path(r'chongwulingyangxinxi/detail/<id_>',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_detail")),
        path(r'chongwulingyangxinxi/vote/<id_>',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_vote")),

        path(r'chongwulingyangxinxi/lists',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_lists")),
        path(r'chongwulingyangxinxi/query',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_query")),

        path(r'chongwulingyangxinxi/list',eval("Chongwulingyangxinxi_v.chongwulingyangxinxi_list")),

        path(r'storeup/default',eval("Storeup_v.storeup_default")),
        path(r'storeup/page',eval("Storeup_v.storeup_page")),
        path(r'storeup/autoSort',eval("Storeup_v.storeup_autoSort")),
        path(r'storeup/autoSort2',eval("Storeup_v.storeup_autoSort2")),
        path(r'storeup/save',eval("Storeup_v.storeup_save")),
        path(r'storeup/add',eval("Storeup_v.storeup_add")),
        path(r'storeup/default',eval("Storeup_v.storeup_default")),
        path(r'storeup/update',eval("Storeup_v.storeup_update")),
        path(r'storeup/delete',eval("Storeup_v.storeup_delete")),
        path(r'storeup/importExcel',eval("Storeup_v.storeup_importExcel")),
        path(r'storeup/sendemail',eval("Storeup_v.storeup_sendemail")),
        path(r'storeup/thumbsup/<id_>',eval("Storeup_v.storeup_thumbsup")),
        path(r'storeup/info/<id_>',eval("Storeup_v.storeup_info")),
        path(r'storeup/detail/<id_>',eval("Storeup_v.storeup_detail")),
        path(r'storeup/vote/<id_>',eval("Storeup_v.storeup_vote")),

        path(r'storeup/lists',eval("Storeup_v.storeup_lists")),
        path(r'storeup/query',eval("Storeup_v.storeup_query")),

        path(r'storeup/list',eval("Storeup_v.storeup_list")),

        path(r'chongwulingyang/default',eval("Chongwulingyang_v.chongwulingyang_default")),
        path(r'chongwulingyang/page',eval("Chongwulingyang_v.chongwulingyang_page")),
        path(r'chongwulingyang/autoSort',eval("Chongwulingyang_v.chongwulingyang_autoSort")),
        path(r'chongwulingyang/autoSort2',eval("Chongwulingyang_v.chongwulingyang_autoSort2")),
        path(r'chongwulingyang/save',eval("Chongwulingyang_v.chongwulingyang_save")),
        path(r'chongwulingyang/add',eval("Chongwulingyang_v.chongwulingyang_add")),
        path(r'chongwulingyang/default',eval("Chongwulingyang_v.chongwulingyang_default")),
        path(r'chongwulingyang/update',eval("Chongwulingyang_v.chongwulingyang_update")),
        path(r'chongwulingyang/delete',eval("Chongwulingyang_v.chongwulingyang_delete")),
        path(r'chongwulingyang/importExcel',eval("Chongwulingyang_v.chongwulingyang_importExcel")),
        path(r'chongwulingyang/sendemail',eval("Chongwulingyang_v.chongwulingyang_sendemail")),
        path(r'chongwulingyang/thumbsup/<id_>',eval("Chongwulingyang_v.chongwulingyang_thumbsup")),
        path(r'chongwulingyang/info/<id_>',eval("Chongwulingyang_v.chongwulingyang_info")),
        path(r'chongwulingyang/detail/<id_>',eval("Chongwulingyang_v.chongwulingyang_detail")),
        path(r'chongwulingyang/vote/<id_>',eval("Chongwulingyang_v.chongwulingyang_vote")),

        path(r'chongwulingyang/lists',eval("Chongwulingyang_v.chongwulingyang_lists")),
        path(r'chongwulingyang/query',eval("Chongwulingyang_v.chongwulingyang_query")),

        path(r'chongwulingyang/list',eval("Chongwulingyang_v.chongwulingyang_list")),

        path(r'gonggao/default',eval("Gonggao_v.gonggao_default")),
        path(r'gonggao/page',eval("Gonggao_v.gonggao_page")),
        path(r'gonggao/autoSort',eval("Gonggao_v.gonggao_autoSort")),
        path(r'gonggao/autoSort2',eval("Gonggao_v.gonggao_autoSort2")),
        path(r'gonggao/save',eval("Gonggao_v.gonggao_save")),
        path(r'gonggao/add',eval("Gonggao_v.gonggao_add")),
        path(r'gonggao/default',eval("Gonggao_v.gonggao_default")),
        path(r'gonggao/update',eval("Gonggao_v.gonggao_update")),
        path(r'gonggao/delete',eval("Gonggao_v.gonggao_delete")),
        path(r'gonggao/importExcel',eval("Gonggao_v.gonggao_importExcel")),
        path(r'gonggao/sendemail',eval("Gonggao_v.gonggao_sendemail")),
        path(r'gonggao/thumbsup/<id_>',eval("Gonggao_v.gonggao_thumbsup")),
        path(r'gonggao/info/<id_>',eval("Gonggao_v.gonggao_info")),
        path(r'gonggao/detail/<id_>',eval("Gonggao_v.gonggao_detail")),
        path(r'gonggao/vote/<id_>',eval("Gonggao_v.gonggao_vote")),

        path(r'gonggao/lists',eval("Gonggao_v.gonggao_lists")),
        path(r'gonggao/query',eval("Gonggao_v.gonggao_query")),

        path(r'gonggao/list',eval("Gonggao_v.gonggao_list")),

        path(r'chongwufenlei/default',eval("Chongwufenlei_v.chongwufenlei_default")),
        path(r'chongwufenlei/page',eval("Chongwufenlei_v.chongwufenlei_page")),
        path(r'chongwufenlei/autoSort',eval("Chongwufenlei_v.chongwufenlei_autoSort")),
        path(r'chongwufenlei/autoSort2',eval("Chongwufenlei_v.chongwufenlei_autoSort2")),
        path(r'chongwufenlei/save',eval("Chongwufenlei_v.chongwufenlei_save")),
        path(r'chongwufenlei/add',eval("Chongwufenlei_v.chongwufenlei_add")),
        path(r'chongwufenlei/default',eval("Chongwufenlei_v.chongwufenlei_default")),
        path(r'chongwufenlei/update',eval("Chongwufenlei_v.chongwufenlei_update")),
        path(r'chongwufenlei/delete',eval("Chongwufenlei_v.chongwufenlei_delete")),
        path(r'chongwufenlei/importExcel',eval("Chongwufenlei_v.chongwufenlei_importExcel")),
        path(r'chongwufenlei/sendemail',eval("Chongwufenlei_v.chongwufenlei_sendemail")),
        path(r'chongwufenlei/thumbsup/<id_>',eval("Chongwufenlei_v.chongwufenlei_thumbsup")),
        path(r'chongwufenlei/info/<id_>',eval("Chongwufenlei_v.chongwufenlei_info")),
        path(r'chongwufenlei/detail/<id_>',eval("Chongwufenlei_v.chongwufenlei_detail")),
        path(r'chongwufenlei/vote/<id_>',eval("Chongwufenlei_v.chongwufenlei_vote")),

        path(r'chongwufenlei/lists',eval("Chongwufenlei_v.chongwufenlei_lists")),
        path(r'chongwufenlei/query',eval("Chongwufenlei_v.chongwufenlei_query")),

        path(r'chongwufenlei/list',eval("Chongwufenlei_v.chongwufenlei_list")),

        path(r'menu/default',eval("Menu_v.menu_default")),
        path(r'menu/page',eval("Menu_v.menu_page")),
        path(r'menu/autoSort',eval("Menu_v.menu_autoSort")),
        path(r'menu/autoSort2',eval("Menu_v.menu_autoSort2")),
        path(r'menu/save',eval("Menu_v.menu_save")),
        path(r'menu/add',eval("Menu_v.menu_add")),
        path(r'menu/default',eval("Menu_v.menu_default")),
        path(r'menu/update',eval("Menu_v.menu_update")),
        path(r'menu/delete',eval("Menu_v.menu_delete")),
        path(r'menu/importExcel',eval("Menu_v.menu_importExcel")),
        path(r'menu/sendemail',eval("Menu_v.menu_sendemail")),
        path(r'menu/thumbsup/<id_>',eval("Menu_v.menu_thumbsup")),
        path(r'menu/info/<id_>',eval("Menu_v.menu_info")),
        path(r'menu/detail/<id_>',eval("Menu_v.menu_detail")),
        path(r'menu/vote/<id_>',eval("Menu_v.menu_vote")),

        path(r'menu/lists',eval("Menu_v.menu_lists")),
        path(r'menu/query',eval("Menu_v.menu_query")),

        path(r'menu/list',eval("Menu_v.menu_list")),

        path(r'syslog/default',eval("Syslog_v.syslog_default")),
        path(r'syslog/page',eval("Syslog_v.syslog_page")),
        path(r'syslog/autoSort',eval("Syslog_v.syslog_autoSort")),
        path(r'syslog/autoSort2',eval("Syslog_v.syslog_autoSort2")),
        path(r'syslog/save',eval("Syslog_v.syslog_save")),
        path(r'syslog/add',eval("Syslog_v.syslog_add")),
        path(r'syslog/default',eval("Syslog_v.syslog_default")),
        path(r'syslog/update',eval("Syslog_v.syslog_update")),
        path(r'syslog/delete',eval("Syslog_v.syslog_delete")),
        path(r'syslog/importExcel',eval("Syslog_v.syslog_importExcel")),
        path(r'syslog/sendemail',eval("Syslog_v.syslog_sendemail")),
        path(r'syslog/thumbsup/<id_>',eval("Syslog_v.syslog_thumbsup")),
        path(r'syslog/info/<id_>',eval("Syslog_v.syslog_info")),
        path(r'syslog/detail/<id_>',eval("Syslog_v.syslog_detail")),
        path(r'syslog/vote/<id_>',eval("Syslog_v.syslog_vote")),

        path(r'syslog/lists',eval("Syslog_v.syslog_lists")),
        path(r'syslog/query',eval("Syslog_v.syslog_query")),

        path(r'syslog/list',eval("Syslog_v.syslog_list")),

        path(r'chongwujiuzhuxinxi/default',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_default")),
        path(r'chongwujiuzhuxinxi/page',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_page")),
        path(r'chongwujiuzhuxinxi/autoSort',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_autoSort")),
        path(r'chongwujiuzhuxinxi/autoSort2',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_autoSort2")),
        path(r'chongwujiuzhuxinxi/save',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_save")),
        path(r'chongwujiuzhuxinxi/add',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_add")),
        path(r'chongwujiuzhuxinxi/default',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_default")),
        path(r'chongwujiuzhuxinxi/update',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_update")),
        path(r'chongwujiuzhuxinxi/delete',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_delete")),
        path(r'chongwujiuzhuxinxi/importExcel',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_importExcel")),
        path(r'chongwujiuzhuxinxi/sendemail',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_sendemail")),
        path(r'chongwujiuzhuxinxi/thumbsup/<id_>',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_thumbsup")),
        path(r'chongwujiuzhuxinxi/info/<id_>',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_info")),
        path(r'chongwujiuzhuxinxi/detail/<id_>',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_detail")),
        path(r'chongwujiuzhuxinxi/vote/<id_>',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_vote")),

        path(r'chongwujiuzhuxinxi/lists',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_lists")),
        path(r'chongwujiuzhuxinxi/query',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_query")),

        path(r'chongwujiuzhuxinxi/list',eval("Chongwujiuzhuxinxi_v.chongwujiuzhuxinxi_list")),

        path(r'jiuzhurenling/default',eval("Jiuzhurenling_v.jiuzhurenling_default")),
        path(r'jiuzhurenling/page',eval("Jiuzhurenling_v.jiuzhurenling_page")),
        path(r'jiuzhurenling/autoSort',eval("Jiuzhurenling_v.jiuzhurenling_autoSort")),
        path(r'jiuzhurenling/autoSort2',eval("Jiuzhurenling_v.jiuzhurenling_autoSort2")),
        path(r'jiuzhurenling/save',eval("Jiuzhurenling_v.jiuzhurenling_save")),
        path(r'jiuzhurenling/add',eval("Jiuzhurenling_v.jiuzhurenling_add")),
        path(r'jiuzhurenling/default',eval("Jiuzhurenling_v.jiuzhurenling_default")),
        path(r'jiuzhurenling/update',eval("Jiuzhurenling_v.jiuzhurenling_update")),
        path(r'jiuzhurenling/delete',eval("Jiuzhurenling_v.jiuzhurenling_delete")),
        path(r'jiuzhurenling/importExcel',eval("Jiuzhurenling_v.jiuzhurenling_importExcel")),
        path(r'jiuzhurenling/sendemail',eval("Jiuzhurenling_v.jiuzhurenling_sendemail")),
        path(r'jiuzhurenling/thumbsup/<id_>',eval("Jiuzhurenling_v.jiuzhurenling_thumbsup")),
        path(r'jiuzhurenling/info/<id_>',eval("Jiuzhurenling_v.jiuzhurenling_info")),
        path(r'jiuzhurenling/detail/<id_>',eval("Jiuzhurenling_v.jiuzhurenling_detail")),
        path(r'jiuzhurenling/vote/<id_>',eval("Jiuzhurenling_v.jiuzhurenling_vote")),

        path(r'jiuzhurenling/lists',eval("Jiuzhurenling_v.jiuzhurenling_lists")),
        path(r'jiuzhurenling/query',eval("Jiuzhurenling_v.jiuzhurenling_query")),

        path(r'jiuzhurenling/list',eval("Jiuzhurenling_v.jiuzhurenling_list")),

        path(r'jiuzhufankui/default',eval("Jiuzhufankui_v.jiuzhufankui_default")),
        path(r'jiuzhufankui/page',eval("Jiuzhufankui_v.jiuzhufankui_page")),
        path(r'jiuzhufankui/autoSort',eval("Jiuzhufankui_v.jiuzhufankui_autoSort")),
        path(r'jiuzhufankui/autoSort2',eval("Jiuzhufankui_v.jiuzhufankui_autoSort2")),
        path(r'jiuzhufankui/save',eval("Jiuzhufankui_v.jiuzhufankui_save")),
        path(r'jiuzhufankui/add',eval("Jiuzhufankui_v.jiuzhufankui_add")),
        path(r'jiuzhufankui/default',eval("Jiuzhufankui_v.jiuzhufankui_default")),
        path(r'jiuzhufankui/update',eval("Jiuzhufankui_v.jiuzhufankui_update")),
        path(r'jiuzhufankui/delete',eval("Jiuzhufankui_v.jiuzhufankui_delete")),
        path(r'jiuzhufankui/importExcel',eval("Jiuzhufankui_v.jiuzhufankui_importExcel")),
        path(r'jiuzhufankui/sendemail',eval("Jiuzhufankui_v.jiuzhufankui_sendemail")),
        path(r'jiuzhufankui/thumbsup/<id_>',eval("Jiuzhufankui_v.jiuzhufankui_thumbsup")),
        path(r'jiuzhufankui/info/<id_>',eval("Jiuzhufankui_v.jiuzhufankui_info")),
        path(r'jiuzhufankui/detail/<id_>',eval("Jiuzhufankui_v.jiuzhufankui_detail")),
        path(r'jiuzhufankui/vote/<id_>',eval("Jiuzhufankui_v.jiuzhufankui_vote")),

        path(r'jiuzhufankui/lists',eval("Jiuzhufankui_v.jiuzhufankui_lists")),
        path(r'jiuzhufankui/query',eval("Jiuzhufankui_v.jiuzhufankui_query")),

        path(r'jiuzhufankui/list',eval("Jiuzhufankui_v.jiuzhufankui_list")),

        path(r'forum/default',eval("Forum_v.forum_default")),
        path(r'forum/page',eval("Forum_v.forum_page")),
        path(r'forum/autoSort',eval("Forum_v.forum_autoSort")),
        path(r'forum/autoSort2',eval("Forum_v.forum_autoSort2")),
        path(r'forum/save',eval("Forum_v.forum_save")),
        path(r'forum/add',eval("Forum_v.forum_add")),
        path(r'forum/default',eval("Forum_v.forum_default")),
        path(r'forum/update',eval("Forum_v.forum_update")),
        path(r'forum/delete',eval("Forum_v.forum_delete")),
        path(r'forum/importExcel',eval("Forum_v.forum_importExcel")),
        path(r'forum/sendemail',eval("Forum_v.forum_sendemail")),
        path(r'forum/thumbsup/<id_>',eval("Forum_v.forum_thumbsup")),
        path(r'forum/info/<id_>',eval("Forum_v.forum_info")),
        path(r'forum/detail/<id_>',eval("Forum_v.forum_detail")),
        path(r'forum/vote/<id_>',eval("Forum_v.forum_vote")),

        path(r'forum/lists',eval("Forum_v.forum_lists")),
        path(r'forum/query',eval("Forum_v.forum_query")),

        path(r'forum/flist',eval("Forum_v.forum_flist")),
        path(r'forum/list/<id_>',eval("Forum_v.forum_list_id")),
        path(r'forum/list',eval("Forum_v.forum_list")),
        path(r'forumtype/default',eval("ForumType_v.forum_type_default")),
        path(r'forumtype/page',eval("ForumType_v.forum_type_page")),
        path(r'forumtype/autoSort',eval("ForumType_v.forum_type_autoSort")),
        path(r'forumtype/autoSort2',eval("ForumType_v.forum_type_autoSort2")),
        path(r'forumtype/save',eval("ForumType_v.forum_type_save")),
        path(r'forumtype/add',eval("ForumType_v.forum_type_add")),
        path(r'forumtype/default',eval("ForumType_v.forum_type_default")),
        path(r'forumtype/update',eval("ForumType_v.forum_type_update")),
        path(r'forumtype/delete',eval("ForumType_v.forum_type_delete")),
        path(r'forumtype/importExcel',eval("ForumType_v.forum_type_importExcel")),
        path(r'forumtype/sendemail',eval("ForumType_v.forum_type_sendemail")),
        path(r'forumtype/thumbsup/<id_>',eval("ForumType_v.forum_type_thumbsup")),
        path(r'forumtype/info/<id_>',eval("ForumType_v.forum_type_info")),
        path(r'forumtype/detail/<id_>',eval("ForumType_v.forum_type_detail")),
        path(r'forumtype/vote/<id_>',eval("ForumType_v.forum_type_vote")),

        path(r'forumtype/lists',eval("ForumType_v.forum_type_lists")),
        path(r'forumtype/query',eval("ForumType_v.forum_type_query")),

        path(r'forumtype/list',eval("ForumType_v.forum_type_list")),

        path(r'forumreport/default',eval("ForumReport_v.forum_report_default")),
        path(r'forumreport/page',eval("ForumReport_v.forum_report_page")),
        path(r'forumreport/autoSort',eval("ForumReport_v.forum_report_autoSort")),
        path(r'forumreport/autoSort2',eval("ForumReport_v.forum_report_autoSort2")),
        path(r'forumreport/save',eval("ForumReport_v.forum_report_save")),
        path(r'forumreport/add',eval("ForumReport_v.forum_report_add")),
        path(r'forumreport/default',eval("ForumReport_v.forum_report_default")),
        path(r'forumreport/update',eval("ForumReport_v.forum_report_update")),
        path(r'forumreport/delete',eval("ForumReport_v.forum_report_delete")),
        path(r'forumreport/importExcel',eval("ForumReport_v.forum_report_importExcel")),
        path(r'forumreport/sendemail',eval("ForumReport_v.forum_report_sendemail")),
        path(r'forumreport/thumbsup/<id_>',eval("ForumReport_v.forum_report_thumbsup")),
        path(r'forumreport/info/<id_>',eval("ForumReport_v.forum_report_info")),
        path(r'forumreport/detail/<id_>',eval("ForumReport_v.forum_report_detail")),
        path(r'forumreport/vote/<id_>',eval("ForumReport_v.forum_report_vote")),

        path(r'forumreport/lists',eval("ForumReport_v.forum_report_lists")),
        path(r'forumreport/query',eval("ForumReport_v.forum_report_query")),

        path(r'forumreport/list',eval("ForumReport_v.forum_report_list")),

        path(r'fuwuzhongxin/default',eval("Fuwuzhongxin_v.fuwuzhongxin_default")),
        path(r'fuwuzhongxin/page',eval("Fuwuzhongxin_v.fuwuzhongxin_page")),
        path(r'fuwuzhongxin/autoSort',eval("Fuwuzhongxin_v.fuwuzhongxin_autoSort")),
        path(r'fuwuzhongxin/autoSort2',eval("Fuwuzhongxin_v.fuwuzhongxin_autoSort2")),
        path(r'fuwuzhongxin/save',eval("Fuwuzhongxin_v.fuwuzhongxin_save")),
        path(r'fuwuzhongxin/add',eval("Fuwuzhongxin_v.fuwuzhongxin_add")),
        path(r'fuwuzhongxin/default',eval("Fuwuzhongxin_v.fuwuzhongxin_default")),
        path(r'fuwuzhongxin/update',eval("Fuwuzhongxin_v.fuwuzhongxin_update")),
        path(r'fuwuzhongxin/delete',eval("Fuwuzhongxin_v.fuwuzhongxin_delete")),
        path(r'fuwuzhongxin/importExcel',eval("Fuwuzhongxin_v.fuwuzhongxin_importExcel")),
        path(r'fuwuzhongxin/sendemail',eval("Fuwuzhongxin_v.fuwuzhongxin_sendemail")),
        path(r'fuwuzhongxin/thumbsup/<id_>',eval("Fuwuzhongxin_v.fuwuzhongxin_thumbsup")),
        path(r'fuwuzhongxin/info/<id_>',eval("Fuwuzhongxin_v.fuwuzhongxin_info")),
        path(r'fuwuzhongxin/detail/<id_>',eval("Fuwuzhongxin_v.fuwuzhongxin_detail")),
        path(r'fuwuzhongxin/vote/<id_>',eval("Fuwuzhongxin_v.fuwuzhongxin_vote")),

        path(r'fuwuzhongxin/lists',eval("Fuwuzhongxin_v.fuwuzhongxin_lists")),
        path(r'fuwuzhongxin/query',eval("Fuwuzhongxin_v.fuwuzhongxin_query")),

        path(r'fuwuzhongxin/list',eval("Fuwuzhongxin_v.fuwuzhongxin_list")),

])

urlpatterns.extend(
    [
        path(r'cal/<str:tableName>/<str:columnName>', schema_v.schemaName_cal),
        path(r'file/download', schema_v.schemaName_file_download),
        path(r'file/upload', schema_v.schemaName_file_upload),
        path(r'file/<fileName>', schema_v.schemaName_upload),
        path(r'file/<tableName>/<fileName>', schema_v.schemaName_upload_forecast),
        path(r'follow/<tableName>/<columnName>/<level>/<parent>', schema_v.schemaName_follow_level),
        path(r'follow/<tableName>/<columnName>', schema_v.schemaName_follow),
        path(r'location', schema_v.schemaName_location),
        path(r'matchFace', schema_v.schemaName_matchface),
        path(r'option/<tableName>/<columnName>', schema_v.schemaName_option),
        path(r'remind/<tableName>/<columnName>/<type>', schema_v.schemaName_remind_tablename_columnname_type),
        # 前台提醒接口（通用接口，不需要登陆）
        path(r'<tableName>/remind/<columnName>/<type>', schema_v.schemaName_tablename_remind_columnname_type),
        # 后台提醒接口 (每个表的单独接口，需登录)
        path(r'sh/<tableName>', schema_v.schemaName_sh),
        path(r'group/<tableName>/<columnName>', schema_v.schemaName_group_quyu),
        path(r'value/<tableName>/<xColumnName>/<yColumnName>', schema_v.schemaName_value_quyu),
        path(r'value/<tableName>/<xColumnName>/<yColumnName>/<timeStatType>', schema_v.schemaName_value_riqitj),
        path(r'spider/<tableName>', schema_v.schemaName_spider),
        path(r'mysqldump', schema_v.schemaName_mysqldump),
        path(r'updateColumn/<tableName>/<type>', schema_v.schemaName_updateColumn),
        path(r'deleteColumn/<tableName>', schema_v.schemaName_deleteColumn),
    ]
)

