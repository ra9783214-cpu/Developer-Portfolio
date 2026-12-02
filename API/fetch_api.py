import json
import urllib.request

url = "https://jsonplaceholder.typicode.com/posts/1"

try:
    with urllib.request.urlopen(url, timeout=10) as response:
        data = json.loads(response.read().decode("utf-8"))

    with open("api_data.json", "w", encoding="utf-8") as file:
        json.dump(data, file, indent=4)

    print("API data fetched successfully!")
    print(json.dumps(data, indent=4))

except Exception as error:
    print("Error fetching API data:", error)
