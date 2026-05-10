from flask import Flask
from config import Config
from database import db, init_app
from models import Product

def setup_database():
    """Initializes the database schema and inserts sample data."""
    app = Flask(__name__)
    app.config.from_object(Config)
    init_app(app)

    with app.app_context():
        print("Creating database tables...")
        db.create_all()

        # Check if sample data already exists
        if Product.query.count() == 0:
            print("Seeding sample data...")
            samples = [
                Product(name="Laptop", price=55000.00),
                Product(name="Mouse", price=799.00),
                Product(name="Keyboard", price=1499.00)
            ]
            db.session.bulk_save_objects(samples)
            db.session.commit()
            print("Database initialized successfully with sample data.")
        else:
            print("Database already contains data. Skipping seeding.")

if __name__ == "__main__":
    setup_database()
