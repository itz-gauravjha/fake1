from django.db import models

class Medicine(models.Model):
    name = models.CharField(max_length=100)
    quantity = models.PositiveIntegerField()
    batch = models.CharField(max_length=50)
    manufacture = models.DateField()
    expiry = models.DateField()
    purchase_price = models.DecimalField(max_digits=10, decimal_places=2)
    selling_price = models.DecimalField(max_digits=10, decimal_places=2)
    Bill_No = models.PositiveIntegerField()

    def __str__(self):
        return self.name


class Bill(models.Model):
    customer_name = models.CharField(max_length=100)
    date = models.DateField(auto_now_add=True)
    total_amount = models.DecimalField(max_digits=10, decimal_places=2)
    
    def __str__(self):
        return f"Bill for {self.customer_name} on {self.date}"


class BillItem(models.Model):
    bill = models.ForeignKey(Bill, related_name="items", on_delete=models.CASCADE)  # remove this line
    medicine = models.ForeignKey(Medicine, on_delete=models.CASCADE)
    quantity = models.PositiveIntegerField()
    total = models.DecimalField(max_digits=10, decimal_places=2)   # this use to price per item 

    def __str__(self):
        return f"{self.quantity} x {self.medicine.name} in bill {self.bill.id}"
