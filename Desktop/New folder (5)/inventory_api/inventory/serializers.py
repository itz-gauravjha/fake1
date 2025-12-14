from rest_framework import serializers
from .models import InventoryItem

class InventoryItemSerializer(serializers.ModelSerializer):
    """
    Serializer for Inventory Items
    
    Fields:
    - id: UUID (read-only)
    - name: string (1-30 characters)
    - packets_per_box: integer (1-9223372036854776000)
    - box_quantity: integer (0-9223372036854776000)
    - batch_number: string (exactly 12 characters)
    - entry_date: date (auto-set on creation, read-only)
    - expiry_date: date (YYYY-MM-DD)
    - trade_price: decimal
    - sell_rate: decimal
    - bill_no: string (exactly 6 characters)
    - created_at: datetime (auto-set, read-only)
    - updated_at: datetime (auto-updated, read-only)
    """
    class Meta:
        model = InventoryItem
        fields = '__all__'
        read_only_fields = ('id', 'entry_date', 'created_at', 'updated_at')
        extra_kwargs = {
            'name': {'min_length': 1, 'max_length': 30},
            'packets_per_box': {'min_value': 1, 'max_value': 9223372036854776000},
            'box_quantity': {'min_value': 0, 'max_value': 9223372036854776000},
            'batch_number': {'min_length': 12, 'max_length': 12},
            'bill_no': {'min_length': 6, 'max_length': 6},
        }