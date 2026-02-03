from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import status
from rest_framework.parsers import MultiPartParser, FormParser
from django.conf import settings
from django.core.mail import send_mail

from drf_yasg.utils import swagger_auto_schema
from drf_yasg import openapi

from .serializers import ResumeSerializer


class ResumeUploadAPIView(APIView):
    parser_classes = (MultiPartParser, FormParser)

    @swagger_auto_schema(
        operation_summary="Upload Resume",
        operation_description="Upload resume (PDF/DOCX) and notify admin by email",
        manual_parameters=[
            openapi.Parameter(
                name='name',
                in_=openapi.IN_FORM,
                type=openapi.TYPE_STRING,
                required=True,
                description='Candidate full name',
            ),
            openapi.Parameter(
                name='email',
                in_=openapi.IN_FORM,
                type=openapi.TYPE_STRING,
                required=True,
                description='Candidate email address',
            ),
            openapi.Parameter(
                name='resume_file',
                in_=openapi.IN_FORM,
                type=openapi.TYPE_FILE,
                required=True,
                description='Resume file (PDF or DOCX)',
            ),
        ],
        responses={
            201: "Resume uploaded successfully",
            400: "Validation error",
        },
    )
    def post(self, request):
        serializer = ResumeSerializer(data=request.data)

        if serializer.is_valid():
            serializer.save()

            send_mail(
                subject="New Resume Accepted",
                message=(
                    "A new resume has been submitted.\n\n"
                    f"Name: {serializer.validated_data['name']}\n"
                    f"Email: {serializer.validated_data['email']}"
                ),
                from_email=settings.DEFAULT_FROM_EMAIL,
                recipient_list=["gauravkumar.it@zohomail.in"],
                fail_silently=False,
            )

            return Response(
                {"message": "Resume uploaded successfully"},
                status=status.HTTP_201_CREATED
            )

        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
