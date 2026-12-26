import numpy
x = numpy.array([1, 2, 3])
print(x)

import requests
url = "https://api.github.com"

response = requests.get(url)

print(response.status_code)
print(response.json())