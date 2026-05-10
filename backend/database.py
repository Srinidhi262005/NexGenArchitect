from flask_sqlalchemy import SQLAlchemy

# Initialize SQLAlchemy with no app context yet
# This allows models to import 'db' without circular dependency issues
db = SQLAlchemy()

def init_app(app):
    """Binds the database instance to the Flask application."""
    db.init_app(app)
