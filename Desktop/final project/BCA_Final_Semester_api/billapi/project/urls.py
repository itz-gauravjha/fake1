from django.urls import path, include
from rest_framework.routers import DefaultRouter # type: ignore
from .views import MedicineViewSet, BillViewSet, BillItemViewSet

# Create a router and register the viewsets
router = DefaultRouter()
router.register(r'medicines', MedicineViewSet)  # Correct URL is /api/medicines/
router.register(r'bills', BillViewSet)
router.register(r'bill-items', BillItemViewSet)

# Include the router's URLs in urlpatterns
urlpatterns = [
    path('', include(router.urls)),  # Base URL for the API
]
