from datetime import datetime
from database import db

class Product(db.Model):
    """
    Product model representing the 'products' table.
    Matches the schema requirements for id, name, price, and created_at.
    """
    __tablename__ = 'products'

    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    name = db.Column(db.String(100), nullable=False)
    price = db.Column(db.Numeric(10, 2), nullable=False)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)

    def to_dict(self):
        """Converts the object to a dictionary for JSON serialization."""
        return {
            "id": self.id,
            "name": self.name,
            "price": float(self.price), # Decimal is not JSON serializable
            "created_at": self.created_at.strftime('%Y-%m-%d %H:%M:%S')
        }

    # CRUD Helper Functions
    @classmethod
    def get_all(cls):
        return cls.query.all()

    @classmethod
    def find_by_id(cls, product_id):
        return cls.query.get(product_id)

    def save(self):
        db.session.add(self)
        db.session.commit()

    def delete(self):
        db.session.delete(self)
        db.session.commit()
