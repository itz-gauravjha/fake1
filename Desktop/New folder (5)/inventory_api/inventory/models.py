from django.db import models
import uuid

class InventoryItem(models.Model):
    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    name = models.CharField(max_length=30)
    packets_per_box = models.PositiveIntegerField()
    box_quantity = models.PositiveIntegerField() 
    batch_number = models.CharField(max_length=12)
    entry_date = models.DateField(auto_now_add=True)
    expiry_date = models.DateField()
    trade_price = models.DecimalField(max_digits=10, decimal_places=2)
    sell_rate = models.DecimalField(max_digits=10, decimal_places=2)
    bill_no = models.CharField(max_length=6)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return self.name

    class Meta:
        ordering = ['-created_at']