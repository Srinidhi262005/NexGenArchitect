import os
from dotenv import load_dotenv

load_dotenv()

class Config:
    """Production-grade configuration management using environment variables."""
    
    # Database Connection Parameters
    DB_USER = os.getenv('DB_USER', 'root')
    DB_PASSWORD = os.getenv('DB_PASSWORD', '')
    DB_HOST = os.getenv('DB_HOST', 'localhost')
    DB_PORT = os.getenv('DB_PORT', '3306')
    DB_NAME = os.getenv('DB_NAME', 'productdb')

    # Construct SQLAlchemy URI
    # Fallback to SQLite for local development if MySQL variables aren't provided
    if all([DB_USER, DB_HOST, DB_NAME]):
        SQLALCHEMY_DATABASE_URI = f"mysql+pymysql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
    else:
        SQLALCHEMY_DATABASE_URI = 'sqlite:///local.db'

    SQLALCHEMY_TRACK_MODIFICATIONS = False
    
    # Flask settings
    PORT = int(os.getenv('PORT', 5000))
    DEBUG = os.getenv('FLASK_DEBUG', 'False').lower() == 'true'
    SECRET_KEY = os.getenv('SECRET_KEY', 'dev-secret-key-123')
