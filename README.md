# Car Installments (คำนวณงวดรถ)

ต้องใช้ Flutter 3.47 ขึ้นไป (ใช้แพ็กเกจ material_ui)

## วิธีรัน
```
flutter pub get
flutter run
```

## โครงสร้าง
- `lib/views/splash_screen_ui.dart` แสดง 3 วินาที แล้วไป CarInputUi (ย้อนกลับไม่ได้)
- `lib/views/car_input_ui.dart` ฟอร์มกรอกข้อมูล, ปุ่มคำนวณ, ปุ่มยกเลิก, แสดงผล
- `lib/services/car_installment_calculator.dart` สูตรคำนวณ

## สูตรคำนวณ
เงินดาวน์ = ราคารถ * เงินดาวน์ (%) / 100
<br>
ยอดจัด = ราคารถ - เงินดาวน์
<br>
ดอกเบี้ยทั้งหมด = ยอดจัด * (ดอกเบี้ย (ร้อยละต่อปี) / 100 ) * (ระยะเวลาผ่อน (เดือน) / 12)
<br>
ค่างวดรถ = ( ยอดจัด + ดอกเบี้ยทั้งหมด) / ระยะเวลาผ่อน (เดือน)

## Screenshots

<kbd>
  <img width="300"  alt="localhost_7777_(iPhone 16 Pro Max) (4)" src="https://github.com/user-attachments/assets/da4624e2-3017-4ed2-8517-a5c7104fe4fd" />
</kbd>
&nbsp; &nbsp; &nbsp; &nbsp;
<kbd>
  <img width="300"  alt="localhost_7777_(iPhone 16 Pro Max) (5)" src="https://github.com/user-attachments/assets/26e0bf58-801f-430d-9d78-75b5eae7dac5" />
</kbd>

<br><br>

<kbd>
  <img width="300"  alt="localhost_7777_(iPhone 16 Pro Max) (6)" src="https://github.com/user-attachments/assets/a079a282-786f-4158-8b04-398ff3f6000a" />
</kbd>
&nbsp; &nbsp; &nbsp; &nbsp;
<kbd>
  <img width="300"  alt="localhost_7777_(iPhone 16 Pro Max) (7)" src="https://github.com/user-attachments/assets/5a73d244-f982-47c2-b9e3-80647b64e113" />
</kbd>
