import os
import redis 
from flask import Flask, jsonify 

app = Flask(__name__)

r = redis.Redis(host=os.environ.get("REDIS_HOST", "redis"), port=6379, decode_responses=True)

# incriment the visit counter
@app.route("/")
def index():
    count = r.incr("visits")
    return jsonify({"visits": count})

# return the number of visits so far
@app.route("/count")
def count(): 
    visits = r.get("visits")
    if visits:
        return jsonify({"visits": int(visits)})
    else:
        return jsonify({"visits": 0})

# checks if redis is responding properly 
@app.route("/health")
def health():
    try:
        r.ping()
        return jsonify({"status": "ok"})
    except redis.exceptions.RedisError:
        return jsonify({"status":"error"}),503

if __name__ == "__main__":
    app.run(host="0.0.0.0", port = 5000)