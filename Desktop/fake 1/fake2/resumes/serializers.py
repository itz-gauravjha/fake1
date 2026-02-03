from rest_framework import serializers
from .models import Resume


class ResumeSerializer(serializers.ModelSerializer):
    class Meta:
        model = Resume
        fields = '__all__'

    def validate_resume_file(self, file):
        if not file.name.lower().endswith(('.pdf', '.docx')):
            raise serializers.ValidationError("Only PDF or DOCX files are allowed.")
        return file
