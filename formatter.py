import pandas as pd

def generate_blockchain_csv(
    input_filename="iot_data.csv",
    output_filename="formatted_environmental_data.csv"
):
    try:
        df_orig = pd.read_csv(input_filename)
    except FileNotFoundError:
        print(f"❌ Error: Could not find '{input_filename}'.")
        return

    metrics = [
        "CO2", "PM2.5", "PM10", "O3", "NO2", "AQI",
        "Temperature", "Humidity", "Soil Moisture", "pH", "Turbidity"
    ]

    formatted_records = []

    # For every row in the original CSV
    for _, row in df_orig.iterrows():

        # Create a blockchain record for every metric
        for metric in metrics:
            record = {
                "date": str(row["Date"]),
                "device_id": str(row["Sensor ID"]),
                "data_type": metric,
                "data_value": str(row[metric])
            }

            formatted_records.append(record)

    df_formatted = pd.DataFrame(formatted_records)
    df_formatted.to_csv(output_filename, index=False)

    print(f"✅ Successfully generated '{output_filename}'")
    print(f"Total records: {len(df_formatted)}")
    print("\nPreview:")
    print(df_formatted.head(10))


# Run
generate_blockchain_csv()