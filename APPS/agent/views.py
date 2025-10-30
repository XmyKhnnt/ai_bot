from django.shortcuts import render
from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt

from APPS.helper import Agent


AGENT = Agent()

@csrf_exempt
def converse(request):

    context = "You are a GIS AI Agent."

    if request.method == 'POST':
        message = request.POST.get("message")
        response = AGENT.converse(context,message) 
        return JsonResponse({
            'response': response,
            'prompt': message
        })
    else:
        JsonResponse({
            'status': 500,
        })
