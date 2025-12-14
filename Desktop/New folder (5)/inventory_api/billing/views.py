from drf_yasg.utils import swagger_auto_schema
from rest_framework import generics
from .models import Bill, Customer
from .serializers import BillSerializer, CustomerSerializer
from django.shortcuts import get_object_or_404

class BillListCreateView(generics.ListCreateAPIView):
    """
    get:
    Return a list of all bills.
    
    post:
    Create a new bill with items.
    
    Example request body:
    {
        "customer": "customer-uuid-here",
        "discount_percentage": 10.0,
        "items": [
            {
                "inventory_item": "inventory-item-uuid",
                "quantity": 5,
                "sell_rate": 15.75
            }
        ]
    }
    """
    queryset = Bill.objects.all()
    serializer_class = BillSerializer

class BillRetrieveUpdateDestroyView(generics.RetrieveUpdateDestroyAPIView):
    """
    get:
    Retrieve a bill by ID.
    
    put:
    Update a bill by ID.
    
    delete:
    Delete a bill by ID.
    """
    queryset = Bill.objects.all()
    serializer_class = BillSerializer
    lookup_field = 'id'

class CustomerListCreateView(generics.ListCreateAPIView):
    """
    get:
    Return a list of all customers.
    
    post:
    Create a new customer.
    """
    queryset = Customer.objects.all()
    serializer_class = CustomerSerializer

class CustomerRetrieveUpdateDestroyView(generics.RetrieveUpdateDestroyAPIView):
    """
    get:
    Retrieve a customer by ID.
    
    put:
    Update a customer by ID.
    
    delete:
    Delete a customer by ID.
    """
    queryset = Customer.objects.all()
    serializer_class = CustomerSerializer
    lookup_field = 'id'