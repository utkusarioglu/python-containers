
import vectorbt as vbt
import datetime as dt
import os
import pandas as pd

env_name = os.environ.get("CONDA_DEFAULT_ENV")

with open(".artifacts/add.txt", "w") as f:
    f.write(f"py evn: {env_name}")

end = dt.datetime.now()
start = end - dt.timedelta(days=2)

close = vbt.YFData.download(["BTC-USD", "ETH-USD"], start=start, end=end, interval="1m", missing_index="drop").get("Close")

# print("Close")
# print(end)

with pd.option_context("display.expand_frame_repr", None, "display.max_columns", None, "display.max_rows", None, "display.max_colwidth", None):
    pd.to_string(".artifacts/close.txt")
    # print(close)
