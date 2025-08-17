from odoo import models, fields

class MyThing(models.Model):
    _name = "odoo_assistant.thing"
    _description = "Odoo Assistant Thing"
    name = fields.Char(required=True)
