pip install requests
import requests
import time
import os
from datetime import datetime
from urllib.parse import urlparse

INTERVALO = 5
TIMEOUT = 8

def limpar():
    os.system("cls" if os.name == "nt" else "clear")

def preparar_url(site):
    site = site.strip()

    if not site.startswith(("http://", "https://")):
        site = "https://" + site

    parsed = urlparse(site)

    if not parsed.hostname:
        raise ValueError("Endereço inválido.")

    return site

def monitorar(url):
    while True:
        inicio = time.perf_counter()

        try:
            resposta = requests.get(
                url,
                timeout=TIMEOUT,
                allow_redirects=True
            )

            latencia = (time.perf_counter() - inicio) * 1000

            status = resposta.status_code
            descricao = resposta.reason

            if 200 <= status < 300:
                estado = "ONLINE"
            elif 300 <= status < 400:
                estado = "REDIRECIONAMENTO"
            elif 400 <= status < 500:
                estado = "ERRO HTTP DO CLIENTE"
            else:
                estado = "ERRO HTTP DO SERVIDOR"

            codigo = f"{status} - {descricao}"

        except requests.exceptions.Timeout:
            estado = "TIMEOUT"
            codigo = "Sem resposta no tempo limite"
            latencia = (time.perf_counter() - inicio) * 1000

        except requests.exceptions.RequestException as erro:
            estado = "FALHA DE CONEXÃO"
            codigo = str(erro)[:55]
            latencia = (time.perf_counter() - inicio) * 1000

        limpar()

        print("=" * 42)
        print("          HTTP MONITOR v1.0")
        print("=" * 42)
        print(f"\nSITE: {url}")
        print(f"ESTADO: {estado}")
        print(f"HTTP: {codigo}")
        print(f"LATÊNCIA: {latencia:.2f} ms")
        print(f"ÚLTIMA VERIFICAÇÃO: {datetime.now():%H:%M:%S}")
        print("\n" + "=" * 42)
        print(f"Próxima verificação em {INTERVALO}s")
        print("Pressione CTRL+C para sair.")

        time.sleep(INTERVALO)

if __name__ == "__main__":
    try:
        site = input("Digite o site (ex: google.com.br): ")
        url = preparar_url(site)

        print("\nIniciando monitoramento...")
        time.sleep(1)

        monitorar(url)

    except KeyboardInterrupt:
        print("\nMonitoramento encerrado.")

    except ValueError as erro:
        print(f"\nErro: {erro}")
