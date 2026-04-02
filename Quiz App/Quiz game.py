import mysql.connector
import ttkbootstrap as tb
from ttkbootstrap.constants import *
from tkinter import messagebox


# ------------------------ DATABASE CONFIG -------------------------
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': 'RAHUL123',   # <-- CHANGE THIS
    'database': 'quiz_game_pp'
}


# ------------------------ LOAD QUESTIONS --------------------------
def fetch_questions():
    try:
        con = mysql.connector.connect(**DB_CONFIG)
        cur = con.cursor()
        cur.execute("SELECT * FROM questions")
        data = cur.fetchall()
        con.close()
        return data
    except Exception as e:
        messagebox.showerror("Database Error", str(e))
        return []


# ------------------------ QUIZ APPLICATION ------------------------
class QuizGame:
    def __init__(self, root):
        self.root = root
        self.root.title("Quiz Game PP")
        self.root.geometry("800x500")

        self.questions = fetch_questions()
        self.index = 0
        self.score = 0
        self.selected_option = tb.StringVar()

        # ------------------------ GUI ELEMENTS --------------------
        self.header = tb.Label(root, text="QUIZ GAME", font=("Arial", 32, "bold"))
        self.header.pack(pady=20)

        self.question_label = tb.Label(root, text="", font=("Arial", 18), wraplength=750)
        self.question_label.pack(pady=20)

        self.options = []
        for i in range(4):
            rb = tb.Radiobutton(
                root,
                text="",
                variable=self.selected_option,
                value="",
                bootstyle="info"      # FIXED (no outline)
            )
            rb.pack(anchor="w", padx=80, pady=5)
            self.options.append(rb)

        self.next_btn = tb.Button(root, text="Next >", bootstyle="success", command=self.next_question)
        self.next_btn.pack(pady=30)

        self.load_question()

    # ------------------------ LOAD QUESTION ----------------------
    def load_question(self):
        if self.index >= len(self.questions):
            self.show_result()
            return

        q = self.questions[self.index]
        self.question_label.config(text=f"Q{self.index + 1}. {q[1]}")

        choices = [q[2], q[3], q[4], q[5]]
        letters = ["A", "B", "C", "D"]

        for i, rb in enumerate(self.options):
            rb.config(text=f"{letters[i]}. {choices[i]}", value=letters[i])

        self.selected_option.set("")

    # ------------------------ NEXT QUESTION ----------------------
    def next_question(self):
        if self.selected_option.get() == "":
            messagebox.showwarning("Warning", "Please select an option!")
            return

        correct_ans = self.questions[self.index][6]

        if self.selected_option.get() == correct_ans:
            self.score += 1

        self.index += 1
        self.load_question()

    # ------------------------ SHOW RESULT ------------------------
    def show_result(self):
        for widget in self.root.winfo_children():
            widget.destroy()

        tb.Label(self.root, text="QUIZ COMPLETED!", font=("Arial", 30, "bold")).pack(pady=40)

        total_q = len(self.questions)
        tb.Label(self.root, text=f"Your Score: {self.score} / {total_q}",
                 font=("Arial", 22)).pack(pady=20)

        percentage = (self.score / total_q) * 100

        if percentage >= 80:
            remark = "Excellent! 🎉"
        elif percentage >= 50:
            remark = "Good Job! 🙂"
        else:
            remark = "Keep Practicing! 💪"

        tb.Label(self.root, text=f"Performance: {remark}",
                 font=("Arial", 20, "italic")).pack(pady=10)


# ------------------------ RUN APP -------------------------------
root = tb.Window(themename="superhero")
QuizGame(root)
root.mainloop()
