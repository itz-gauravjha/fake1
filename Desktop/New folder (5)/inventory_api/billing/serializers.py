from rest_framework import serializers
from .models import Customer, Bill, BillItem
from inventory.models import InventoryItem
from inventory.serializers import InventoryItemSerializer

class CustomerSerializer(serializers.ModelSerializer):
    class Meta:
        model = Customer
        fields = '__all__'

class BillItemSerializer(serializers.ModelSerializer):
    inventory_item_details = InventoryItemSerializer(source='inventory_item', read_only=True)
    
    class Meta:
        model = BillItem
        fields = ['id', 'inventory_item', 'inventory_item_details', 'quantity', 'sell_rate']
        read_only_fields = ['id']

class BillSerializer(serializers.ModelSerializer):
    items = BillItemSerializer(many=True)
    customer_details = CustomerSerializer(source='customer', read_only=True)
    
    class Meta:
        model = Bill
        fields = [
            'id', 'bill_number', 'bill_date', 'customer', 'customer_details', 
            'items', 'total_amount', 'discount_percentage', 'final_amount'
        ]
        read_only_fields = ['id', 'bill_number', 'bill_date', 'total_amount', 'final_amount']

    def create(self, validated_data):
        items_data = validated_data.pop('items')
        bill = Bill.objects.create(**validated_data)
        
        total_amount = 0
        for item_data in items_data:
            BillItem.objects.create(bill=bill, **item_data)
            total_amount += item_data['quantity'] * item_data['sell_rate']
        
        bill.total_amount = total_amount
        bill.final_amount = total_amount * (1 - bill.discount_percentage / 100)
        bill.save()
        
        return bill

    def update(self, instance, validated_data):
        items_data = validated_data.pop('items', None)
        
        instance.customer = validated_data.get('customer', instance.customer)
        instance.discount_percentage = validated_data.get('discount_percentage', instance.discount_percentage)
        
        if items_data is not None:
            instance.items.all().delete()
            total_amount = 0
            for item_data in items_data:
                BillItem.objects.create(bill=instance, **item_data)
                total_amount += item_data['quantity'] * item_data['sell_rate']
            
            instance.total_amount = total_amount
            instance.final_amount = total_amount * (1 - instance.discount_percentage / 100)
        
        instance.save()
        return instance