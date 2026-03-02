from django.http import HttpResponse

def teste_view(request):
    return HttpResponse("Teste de URL")

def index_view(request):
    return HttpResponse("Página inicial")