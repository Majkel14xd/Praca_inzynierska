import requests


def water_sensor_data_api():
    response = requests.get(
        "https://blynk.cloud/external/api/get?token=***REMOVED_BLYNK_AUTH_TOKEN***&V4"
    )
    if response.status_code == 200:
        data = response.json()
        return data
