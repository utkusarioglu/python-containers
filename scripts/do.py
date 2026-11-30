
import vectorbt as vbt
import datetime as dt
import os
import pandas as pd

env_name = os.environ.get("CONDA_DEFAULT_ENV")
print(f"py evn: {env_name}")

print("also this")

end = dt.datetime.now()
start = dt.datetime - dt.timedelta(days=2)

close = vbt.YFData.download(["BTC-USD", "ETH-USD"], start=start, end=end, interval="1m", missing_index="drop").get("Close")

print("Close")

with pd.option_context("display.expand_frame_repr", None, "display.max_columns", None, "display.max_rows", None, "display.max_colwidth", None):
    print(close)
