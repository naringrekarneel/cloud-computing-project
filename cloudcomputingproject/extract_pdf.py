import sys
import subprocess

try:
    from pypdf import PdfReader
except ImportError:
    subprocess.check_call([sys.executable, "-m", "pip", "install", "pypdf"])
    from pypdf import PdfReader

def extract():
    try:
        reader = PdfReader(r"C:\Users\ASUS\Downloads\rdn-movie-recommender-dma.pdf")
        text = []
        for i, page in enumerate(reader.pages):
            text.append(f"\n\n--- PAGE {i+1} ---\n\n")
            text.append(page.extract_text() or "")
            
        with open(r"c:\cloudcomputingproject\pdf_text.txt", "w", encoding="utf-8") as f:
            f.write("".join(text))
        print("EXTRACTION_SUCCESS")
    except Exception as e:
        print("EXTRACTION_ERROR:", str(e))

if __name__ == "__main__":
    extract()
