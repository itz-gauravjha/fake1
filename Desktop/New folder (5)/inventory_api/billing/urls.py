from django.urls import path
from .views import (
    BillListCreateView, BillRetrieveUpdateDestroyView,
    CustomerListCreateView, CustomerRetrieveUpdateDestroyView
)

urlpatterns = [
    path('bills/', BillListCreateView.as_view(), name='bill-list-create'),
    path('bills/<uuid:id>/', BillRetrieveUpdateDestroyView.as_view(), name='bill-retrieve-update-destroy'),
    path('customers/', CustomerListCreateView.as_view(), name='customer-list-create'),
    path('customers/<uuid:id>/', CustomerRetrieveUpdateDestroyView.as_view(), name='customer-retrieve-update-destroy'),
]