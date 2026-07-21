import os
import tkinter as tk
from tkinter import ttk, messagebox, filedialog

class CamScannerApp(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("CamScanner - Comprehensive Document Manager")
        self.geometry("450x800")
        self.configure(bg="#f5f6f8")
        
        # Color Palette
        self.primary_blue = "#007aff"
        self.bg_light = "#f5f6f8"
        self.text_dark = "#1c1c1e"
        
        # Dummy Document Storage
        self.documents = [
            {"name": "Doc_2026_07_21.pdf", "pages": 3, "date": "21 Jul"},
            {"name": "ID_Card_Front.pdf", "pages": 1, "date": "19 Jul"},
            {"name": "Assignment_Final.pdf", "pages": 8, "date": "15 Jul"}
        ]
        
        self.create_home_screen()

    def clear_window(self):
        for widget in self.winfo_children():
            widget.destroy()

    # ================= 1. HOME SCREEN / DASHBOARD =================
    def create_home_screen(self):
        self.clear_window()
        
        # Top Bar
        top_bar = tk.Frame(self, bg=self.primary_blue, height=60)
        top_bar.pack(fill=tk.X, side=tk.TOP)
        top_bar.pack_propagate(False)
        
        menu_btn = tk.Button(top_bar, text="☰", font=("Arial", 14), bg=self.primary_blue, fg="white", bd=0, command=self.open_side_drawer)
        menu_btn.pack(side=tk.LEFT, padx=15)
        
        title_lbl = tk.Label(top_bar, text="CamScanner", font=("Arial", 16, "bold"), bg=self.primary_blue, fg="white")
        title_lbl.pack(side=tk.LEFT, padx=5)
        
        cloud_btn = tk.Button(top_bar, text="☁", font=("Arial", 14), bg=self.primary_blue, fg="white", bd=0)
        cloud_btn.pack(side=tk.RIGHT, padx=15)

        # Search Bar Area
        search_frame = tk.Frame(self, bg=self.primary_blue, pady=10)
        search_frame.pack(fill=tk.X)
        
        search_box = tk.Frame(search_frame, bg="white", height=38)
        search_box.pack(fill=tk.X, padx=16)
        search_box.pack_propagate(False)
        
        search_lbl = tk.Label(search_box, text="🔍  Search documents, notes, OCR", fg="#8e8e93", bg="white", font=("Arial", 11))
        search_lbl.pack(side=tk.LEFT, padx=12)

        # Main Body (Recent Documents)
        body_frame = tk.Frame(self, bg=self.bg_light)
        body_frame.pack(fill=tk.BOTH, expand=True, padx=16, pady=10)
        
        header_row = tk.Frame(body_frame, bg=self.bg_light)
        header_row.pack(fill=tk.X, pady=5)
        
        sec_title = tk.Label(header_row, text="RECENT DOCUMENTS", font=("Arial", 10, "bold"), fg="#6e6e73", bg=self.bg_light)
        sec_title.pack(side=tk.LEFT)
        
        # Grid Container for Documents
        grid_frame = tk.Frame(body_frame, bg=self.bg_light)
        grid_frame.pack(fill=tk.BOTH, expand=True, pady=5)
        
        for index, doc in enumerate(self.documents):
            row = index // 2
            col = index % 2
            
            card = tk.Frame(grid_frame, bg="white", bd=1, relief=tk.SOLID)
            card.grid(row=row, column=col, padx=6, pady=6, sticky="nsew")
            
            thumb = tk.Label(card, text="📄\n[Preview]", bg="#f4f6f8", fg="#8e8e93", font=("Arial", 11), height=5)
            thumb.pack(fill=tk.X)
            
            info_frame = tk.Frame(card, bg="white", padx=8, pady=6)
            info_frame.pack(fill=tk.X)
            
            name_lbl = tk.Label(info_frame, text=doc["name"], font=("Arial", 10, "bold"), fg=self.text_dark, bg="white")
            name_lbl.pack(anchor="w")
            
            details_lbl = tk.Label(info_frame, text=f"{doc['date']} • {doc['pages']} pages", font=("Arial", 8), fg="#8e8e93", bg="white")
            details_lbl.pack(anchor="w")
            
            card.bind("<Button-1>", lambda e, d=doc: self.open_document_workspace(d))
            thumb.bind("<Button-1>", lambda e, d=doc: self.open_document_workspace(d))

        grid_frame.columnconfigure(0, weight=1)
        grid_frame.columnconfigure(1, weight=1)

        # Floating Action Button (Camera Shutter)
        fab_btn = tk.Button(self, text="📷", font=("Arial", 20), bg=self.primary_blue, fg="white", bd=0, relief=tk.RAISED, command=self.open_capture_modes)
        fab_btn.place(x=360, y=700, width=60, height=60)

        # Bottom Navigation Bar
        bottom_nav = tk.Frame(self, bg="white", height=60)
        bottom_nav.pack(fill=tk.X, side=tk.BOTTOM)
        bottom_nav.pack_propagate(False)
        
        tabs = [("📁 Docs", True), ("📂 Folders", False), ("⚡ Tools", False), ("👤 Me", False)]
        for label, active in tabs:
            color = self.primary_blue if active else "#8e8e93"
            t_btn = tk.Button(bottom_nav, text=label, font=("Arial", 10, "bold"), fg=color, bg="white", bd=0)
            t_btn.pack(side=tk.LEFT, expand=True, fill=tk.BOTH)

    # ================= 2. SIDE DRAWER / MENU =================
    def open_side_drawer(self):
        drawer = tk.Toplevel(self)
        drawer.title("Menu & Settings")
        drawer.geometry("300x800")
        drawer.configure(bg="white")
        
        tk.Label(drawer, text="Account & Settings", font=("Arial", 14, "bold"), bg="white", fg=self.text_dark).pack(anchor="w", padx=20, pady=20)
        
        options = [
            "☁ Cloud Storage (2.4 GB / 10 GB)",
            "🆔 ID Card / Passport Mode",
            "📖 Book Mode (Split Spread)",
            "🗑 Recycle Bin",
            "⭐ Premium Subscription Manager",
            "⚙ Settings & Preferences"
        ]
        
        for opt in options:
            btn = tk.Button(drawer, text=opt, font=("Arial", 11), bg="white", fg="#333", anchor="w", bd=0, padx=10, pady=10)
            btn.pack(fill=tk.X, padx=10)

    # ================= 3. STEP A & B: CAPTURE MODES =================
    def open_capture_modes(self):
        capture_win = tk.Toplevel(self)
        capture_win.title("Capture & Auto-Detection Window")
        capture_win.geometry("450x700")
        capture_win.configure(bg="black")
        
        tk.Label(capture_win, text="[ Live Camera Viewfinder ]\nAuto Edge Detection Active", fg="white", bg="black", font=("Arial", 14)).pack(expand=True)
        
        # Horizontal Capture Mode Selector
        mode_frame = tk.Frame(capture_win, bg="black", height=50)
        mode_frame.pack(fill=tk.X, side=tk.BOTTOM, pady=10)
        
        modes = ["Single", "Batch", "ID Card", "Book", "OCR"]
        for m in modes:
            tk.Button(mode_frame, text=m, font=("Arial", 9, "bold"), bg="#333", fg="white", padx=8, pady=4).pack(side=tk.LEFT, expand=True)
            
        shutter_btn = tk.Button(capture_win, text="🔘", font=("Arial", 30), bg="white", fg="black", bd=0, command=lambda: [capture_win.destroy(), self.open_enhancement_window()])
        shutter_btn.pack(side=tk.BOTTOM, pady=20)

    # ================= 4. STEP C: POST-SCAN ENHANCEMENT WINDOW =================
    def open_enhancement_window(self):
        enhance_win = tk.Toplevel(self)
        enhance_win.title("Post-Scan Processing & Filters")
        enhance_win.geometry("450x700")
        enhance_win.configure(bg="#222")
        
        tk.Label(enhance_win, text="[ Cropped & Border-Aligned Document ]", fg="white", bg="#222", font=("Arial", 12)).pack(expand=True)
        
        filter_toolbar = tk.Frame(enhance_win, bg="#111", height=60)
        filter_toolbar.pack(fill=tk.X, side=tk.BOTTOM)
        
        filters = ["Magic Color", "Original", "Lighten / B&W", "Gray Mode"]
        for f in filters:
            tk.Button(filter_toolbar, text=f, font=("Arial", 9), bg="#333", fg="white", padx=8, pady=10).pack(side=tk.LEFT, expand=True, padx=2)
            
        save_btn = tk.Button(enhance_win, text="✔ Save Page", font=("Arial", 12, "bold"), bg=self.primary_blue, fg="white", command=lambda: [enhance_win.destroy(), self.create_home_screen()])
        save_btn.pack(side=tk.BOTTOM, fill=tk.X, padx=20, pady=10)

    # ================= 5. STEP D: DOCUMENT MANAGEMENT WORKSPACE =================
    def open_document_workspace(self, doc):
        ws_win = tk.Toplevel(self)
        ws_win.title(f"Workspace - {doc['name']}")
        ws_win.geometry("450x750")
        ws_win.configure(bg=self.bg_light)
        
        # Top Header Control
        top_h = tk.Frame(ws_win, bg=self.primary_blue, height=50)
        top_h.pack(fill=tk.X)
        top_h.pack_propagate(False)
        
        tk.Label(top_h, text=doc['name'], font=("Arial", 12, "bold"), bg=self.primary_blue, fg="white").pack(side=tk.LEFT, padx=15)
        
        # Main View Area
        tk.Label(ws_win, text=f"Viewing Multi-Page Set\nTotal Pages: {doc['pages']}", font=("Arial", 14), bg=self.bg_light, fg=self.text_dark).pack(expand=True)
        
        # Bottom Export & Utility Hub
        toolbar = tk.Frame(ws_win, bg="white", height=70)
        toolbar.pack(fill=tk.X, side=tk.BOTTOM)
        
        tools = [
            ("📤 Share", lambda: messagebox.สำเร็จ("Exported as PDF/JPG/Word successfully!") if hasattr(messagebox, 'สำเร็จ') else messagebox.showinfo("Export", "Document exported successfully!")),
            ("🔍 OCR", lambda: messagebox.showinfo("OCR Result", "Extracted Text: Sample document text payload...")),
            ("✍ Sign", lambda: messagebox.showinfo("Digital Signature", "Signature overlay applied successfully.")),
            ("🔒 Tools", lambda: messagebox.showinfo("PDF Tools", "File compressed & password protected."))
        ]
        
        for t_name, t_action in tools:
            tk.Button(toolbar, text=t_name, font=("Arial", 10, "bold"), bg="#f0f2f5", fg=self.text_dark, bd=0, command=t_action).pack(side=tk.LEFT, expand=True, fill=tk.BOTH, padx=2, pady=10)

if __name__ == "__main__":
    app = CamScannerApp()
    app.mainloop()
