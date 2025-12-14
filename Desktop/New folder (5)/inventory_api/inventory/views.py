from drf_yasg.utils import swagger_auto_schema
from rest_framework import generics, status
from rest_framework.response import Response
from .models import InventoryItem
from .serializers import InventoryItemSerializer
from django.shortcuts import get_object_or_404

class InventoryListCreateView(generics.ListCreateAPIView):
    """
    get:
    Return a list of all inventory items.
    
    post:
    Create a new inventory item.
    
    Required fields:
    - name: string (1-30 characters)
    - packets_per_box: integer (1-9223372036854776000)
    - box_quantity: integer (0-9223372036854776000)
    - batch_number: string (exactly 12 characters)
    - expiry_date: date (YYYY-MM-DD)
    - trade_price: decimal
    - sell_rate: decimal
    - bill_no: string (exactly 6 characters)
    """
    queryset = InventoryItem.objects.all()
    serializer_class = InventoryItemSerializer
    filterset_fields = ['name', 'batch_number', 'bill_no']

class InventoryRetrieveUpdateDestroyView(generics.RetrieveUpdateDestroyAPIView):
    """
    get:
    Retrieve an inventory item by name.
    
    put:
    Update an inventory item by name.
    
    delete:
    Delete an inventory item by name.
    """
    queryset = InventoryItem.objects.all()
    serializer_class = InventoryItemSerializer
    lookup_field = 'name'

    def get_object(self):
        queryset = self.get_queryset()
        obj = get_object_or_404(queryset, name=self.kwargs['name'])
        return obj