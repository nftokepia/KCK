# -*- coding: utf-8 -*-
# from odoo import http


# class OdooAssistant(http.Controller):
#     @http.route('/odoo_assistant/odoo_assistant', auth='public')
#     def index(self, **kw):
#         return "Hello, world"

#     @http.route('/odoo_assistant/odoo_assistant/objects', auth='public')
#     def list(self, **kw):
#         return http.request.render('odoo_assistant.listing', {
#             'root': '/odoo_assistant/odoo_assistant',
#             'objects': http.request.env['odoo_assistant.odoo_assistant'].search([]),
#         })

#     @http.route('/odoo_assistant/odoo_assistant/objects/<model("odoo_assistant.odoo_assistant"):obj>', auth='public')
#     def object(self, obj, **kw):
#         return http.request.render('odoo_assistant.object', {
#             'object': obj
#         })

