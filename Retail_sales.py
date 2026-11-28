import pandas as pd
df = pd.read_csv("Sample - Superstore.csv",
                 encoding="cp1252")
# print(df.head())
# print(df.shape)
# print(df.info())
# print(df.isnull().sum())
# print("duplicates :",df.duplicated().sum())
# print(df.describe())
# print(df[["Sales","Profit","Discount"]].describe())
# print(df.dtypes)

# #Convert date columns
df["Order Date"]=pd.to_datetime(df["Order Date"])
df["Ship Date"]=pd.to_datetime(df["Ship Date"])

# print(df[["Order Date","Ship Date"]].dtypes)
#
# print(df["Category"].unique())
# print(df["Sub-Category"].unique())

##remove extra spaces from text columns
# for col in df.select_dtypes(include="object").columns:
#     df[col]=df[col].str.strip()
##check invalid business values
# print("zero sales :", (df["Sales"]==0).sum())
# print("negative sales :", (df["Sales"]<0).sum())
# print("zero quantity :", (df["Quantity"]==0).sum())
# print("negative quantity :", (df["Quantity"]<0).sum())
# print("negative profit :",(df["Profit"]<0).sum())

loss_orders = df[df["Profit"]<0]
print("total loss :",loss_orders["Profit"].sum())

loss_orders = df[df["Profit"] < 0]
category_loss = loss_orders.groupby("Category")["Profit"].sum()
print(category_loss.sort_values())

subcategory_loss = (
    loss_orders.groupby("Sub-Category")["Profit"]
    .sum()
)
print(subcategory_loss.sort_values())

subcategory_count = (
    loss_orders.groupby("Sub-Category")["Profit"]
    .count()
)
print(subcategory_count.sort_values(ascending=False))

## sales according to region
region_analysis = df.groupby("Region").agg({
    "Sales": "sum",
    "Profit": "sum"
})

print(region_analysis.sort_values(
    by="Sales",
    ascending=False
))

## monthly sales trend
monthly_sales = df.groupby(
    df["Order Date"].dt.month_name()
)["Sales"].sum()
print(monthly_sales.sort_values(ascending=False))

##top 10 products
top_10_products = df.groupby("Product Name")["Sales"].sum()

top_10_products = top_10_products.sort_values(
    ascending=False
).head(10)
print(top_10_products)

##how discount affect profit
discount_analysis = df.groupby("Discount").agg({
    "Sales": "sum",
    "Profit": "sum"
})
discount_analysis["Average_Profit"] = (
    df.groupby("Discount")["Profit"].mean()
)
print(discount_analysis.sort_index())

# Remove unwanted spaces from text columns
for col in df.select_dtypes(include="object").columns:
    df[col] = df[col].str.strip()

# Check final dataset
print("Dataset shape:", df.shape)

print("Missing values:", df.isnull().sum().sum())

print("Duplicate rows:", df.duplicated().sum())


df.to_csv("cleaned3_superstore.csv", index=False, quoting=1)  # quote all fields properly