# 🎯 Quiz Game (Python)

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.x-blue?style=for-the-badge&logo=python">
  <img src="https://img.shields.io/badge/MySQL-Database-orange?style=for-the-badge&logo=mysql">
  <img src="https://img.shields.io/badge/GUI-TTkBootstrap-green?style=for-the-badge">
  <img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge">
</p>

A modern **Python Quiz Game** built with **Tkinter + ttkbootstrap** and **MySQL**. The application loads quiz questions from a database, displays multiple-choice questions through an attractive graphical interface, evaluates answers instantly, calculates the final score, and shows the user's performance.

---

# 📌 Features

- 🎯 Interactive Multiple Choice Quiz
- 🖥️ Modern GUI using ttkbootstrap
- 🗄️ Questions stored in MySQL Database
- 📊 Automatic Score Calculation
- 📈 Performance Evaluation
- ⚡ Fast and Responsive Interface
- ✔️ Answer Validation
- 🔄 Automatic Question Navigation
- 💡 Easy to Customize Questions

---

# 📂 Project Structure

```
Quiz_Game_py/
│
├── Quiz App/
│   ├── Quiz game.py
│   └── quiz database.sql
│
├── README.md
└── .gitignore
```

---

# 🛠 Technologies Used

- Python 3
- Tkinter
- ttkbootstrap
- MySQL
- mysql-connector-python

---

# 📦 Required Libraries

Install the required packages before running the project.

```bash
pip install ttkbootstrap
pip install mysql-connector-python
```

Or install both together:

```bash
pip install ttkbootstrap mysql-connector-python
```

---

# 🗄 Database Setup

### Step 1

Open MySQL Workbench or phpMyAdmin.

### Step 2

Create a new database.

```sql
CREATE DATABASE quiz_game_pp;
```

### Step 3

Import the provided SQL file.

```
quiz database.sql
```

### Step 4

Update the database credentials inside:

```python
DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "YOUR_PASSWORD",
    "database": "quiz_game_pp"
}
```

---

# ▶️ How to Run

Clone the repository

```bash
git clone https://github.com/GamecraftRahul/Quiz_Game_py.git
```

Move into the project directory

```bash
cd Quiz_Game_py
```

Run the application

```bash
python "Quiz App/Quiz game.py"
```

---

# 🎮 How It Works

1. Application connects to MySQL.
2. Questions are fetched from the database.
3. One question is displayed at a time.
4. User selects an option.
5. Correct answers increase the score.
6. After the last question:
   - Final Score is calculated
   - Percentage is generated
   - Performance remark is displayed.

---

# 📊 Performance System

| Score | Performance |
|--------|-------------|
| 80% and Above | 🎉 Excellent |
| 50% - 79% | 🙂 Good Job |
| Below 50% | 💪 Keep Practicing |

---



# 🚀 Future Improvements

- Timer for each question
- Difficulty Levels
- Random Question Shuffle
- User Login System
- Leaderboard
- High Score Storage
- Sound Effects
- Dark/Light Theme
- Image-based Questions
- Online Multiplayer Quiz

---

# 🤝 Contributing

Contributions are welcome.

1. Fork the repository
2. Create a new branch

```bash
git checkout -b feature-name
```

3. Commit your changes

```bash
git commit -m "Added new feature"
```

4. Push to GitHub

```bash
git push origin feature-name
```

5. Open a Pull Request

---

# 🐞 Known Issues

- MySQL Server must be running.
- Database credentials must be configured correctly.
- Missing database connection will prevent the application from loading questions.

---

# 📄 License

This project is developed for educational and learning purposes.

Feel free to modify and use it in your own projects.

---

# 👨‍💻 Author

**Rahul Kulkarni**

Python Developer • Database Enthusiast • GUI Application Developer

---

## ⭐ Support

If you found this project useful, please consider giving it a **Star ⭐** on GitHub.

It helps others discover the project and motivates future development.

---

<p align="center">
Made with ❤️ using Python, MySQL and ttkbootstrap
</p>
