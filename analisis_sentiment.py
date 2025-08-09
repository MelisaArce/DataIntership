# Necesito una expresión regular en Python,
# para obtener el puntaje de cada una de las líneas de este texto:
# "¡Excelente producto, muy rápido! (rating: 5)"
# "El servicio fue regular, tardó en llegar. (rating: 3)"
# "No me gustó para nada, vino roto. (rating: 1)"
# "mal servicio"
# "Muy buena atención al cliente. (rating: 4)"
# "Fatal, no lo recomiendo. (rating: 1)"
# "rating: 5"
# "Cumplió con las expectativas. (rating: 4)"
with open('fragmento.txt', 'r') as f:
    contenido = f.read()    

def analizar_sentimiento(texto):
    import re

    contenido = texto.split('\n')
    patron = re.compile(r"(?:\(|\s*)rating:\s*([1-5])\)?")
    lista_puntaje = []
    dic = {"Positivos": 0, "Neutros": 0, "Negativos": 0}

    for linea in contenido:
        match = patron.search(linea)
        if match:
            puntaje = int(match.group(1))
            lista_puntaje.append(puntaje)

    for numero in lista_puntaje:
        if numero >= 4:
            dic["Positivos"] += 1
        elif numero == 3:
            dic["Neutros"] +=1
        elif numero <= 2:
            dic["Negativos"] +=1

    return dic

analizar_sentimiento(contenido)
