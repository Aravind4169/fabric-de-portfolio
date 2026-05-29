from openpyxl import load_workbook
p = r"C:\Users\arbathula\OneDrive - Microsoft\Desktop\SDE roadmap\DataEngineer_Roadmap.xlsx"
wb = load_workbook(p)
ws = wb["Tasks"]
ticked = []
for row in ws.iter_rows(min_row=2, values_only=False):
    if row[1].value == "1.4":
        row[9].value = True  # Done column (J = 10th, index 9)
        ticked.append(row[2].value)
wb.save(p)
print("Ticked:", ticked)
