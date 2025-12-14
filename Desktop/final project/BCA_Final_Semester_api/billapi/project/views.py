from django.shortcuts import render

# Create your views here.
from rest_framework import viewsets # type: ignore
from .models import Medicine, Bill, BillItem
from .serializers import MedicineSerializer, BillSerializer, BillItemSerializer

class MedicineViewSet(viewsets.ModelViewSet):
    queryset = Medicine.objects.all()
    serializer_class = MedicineSerializer


class BillViewSet(viewsets.ModelViewSet):
    queryset = Bill.objects.all()
    serializer_class = BillSerializer


class BillItemViewSet(viewsets.ModelViewSet):
    queryset = BillItem.objects.all()
    serializer_class = BillItemSerializer
