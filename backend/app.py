import logging
from flask import Flask, jsonify, request
from flask_cors import CORS

from config import Config
from database import db, init_app
from models import Product

# 1. App Setup
app = Flask(__name__)
app.config.from_object(Config)
CORS(app)

# 2. Database & Logging Setup
init_app(app)

logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    handlers=[logging.FileHandler("app.log"), logging.StreamHandler()]
)
logger = logging.getLogger(__name__)

# 3. Error Handlers
@app.errorhandler(404)
def not_found(error):
    return jsonify({"error": "Resource not found"}), 404

@app.errorhandler(400)
def bad_request(error):
    return jsonify({"error": "Bad request"}), 400

@app.errorhandler(500)
def internal_error(error):
    logger.error(f"Server Error: {error}")
    return jsonify({"error": "Internal server error"}), 500

# 4. API Endpoints
@app.route('/api/health', methods=['GET'])
def health_check():
    return jsonify({
        "status": "healthy",
        "database_uri": Config.SQLALCHEMY_DATABASE_URI.split('@')[-1], # Mask credentials
        "environment": "production" if not Config.DEBUG else "development"
    }), 200

@app.route('/api/products', methods=['GET'])
def get_products():
    try:
        products = Product.get_all()
        return jsonify([p.to_dict() for p in products]), 200
    except Exception as e:
        logger.error(f"Error fetching products: {e}")
        return jsonify({"error": "Could not retrieve products"}), 500

@app.route('/api/products', methods=['POST'])
def add_product():
    data = request.get_json()
    
    if not data or 'name' not in data or 'price' not in data:
        return jsonify({"error": "Name and Price are required"}), 400

    try:
        new_product = Product(
            name=data['name'],
            price=float(data['price']),
            description=data.get('description', '') # Optional if added to model later
        )
        new_product.save()
        
        logger.info(f"Product added: {new_product.name}")
        return jsonify(new_product.to_dict()), 201
    except Exception as e:
        logger.error(f"Failed to add product: {e}")
        return jsonify({"error": "Database error"}), 500

# 5. Execution
if __name__ == '__main__':
    logger.info(f"Starting NexGen API on port {Config.PORT}")
    app.run(host='0.0.0.0', port=Config.PORT, debug=Config.DEBUG)
