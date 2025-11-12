import { useEffect, useState } from 'react';
import { Line } from 'react-chartjs-2';
import axios from 'axios';
import {
  Chart as ChartJS,
  CategoryScale,
  LinearScale,
  PointElement,
  LineElement,
  Title,
  Tooltip,
  Legend,
} from 'chart.js';

// Register Chart.js components
ChartJS.register(
  CategoryScale,
  LinearScale,
  PointElement,
  LineElement,
  Title,
  Tooltip,
  Legend
);

function Dashboard() {
  const [posts, setPosts] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    axios.get('http://localhost:8000/api/posts/')
      .then(res => {
        setPosts(res.data);
        setLoading(false);
      })
      .catch(err => {
        console.error('Error fetching posts:', err);
        setError('Failed to load data');
        setLoading(false);
      });
  }, []);

  if (loading) {
    return <div style={styles.container}><h2>Loading...</h2></div>;
  }

  if (error) {
    return <div style={styles.container}><h2>{error}</h2></div>;
  }

  const chartData = {
    labels: posts.map(p => new Date(p.timestamp).toLocaleString()),
    datasets: [
      {
        label: 'Sentiment Score',
        data: posts.map(p => p.analyticsresult ? p.analyticsresult.sentiment_score : null),
        borderColor: 'rgba(75,192,192,1)',
        backgroundColor: 'rgba(75,192,192,0.2)',
        fill: false,
        tension: 0.1,
      },
      {
        label: 'Likes',
        data: posts.map(p => p.likes),
        borderColor: 'rgba(255,99,132,1)',
        backgroundColor: 'rgba(255,99,132,0.2)',
        fill: false,
        tension: 0.1,
      },
    ],
  };

  const chartOptions = {
    responsive: true,
    plugins: {
      legend: {
        position: 'top',
      },
      title: {
        display: true,
        text: 'Social Media Analytics Dashboard',
      },
    },
    scales: {
      y: {
        beginAtZero: true,
      },
    },
  };

  return (
    <div style={styles.container}>
      <h1 style={styles.title}>🚀 AI Social Media Analytics</h1>
      
      <div style={styles.stats}>
        <div style={styles.statCard}>
          <h3>Total Posts</h3>
          <p style={styles.statNumber}>{posts.length}</p>
        </div>
        <div style={styles.statCard}>
          <h3>Total Likes</h3>
          <p style={styles.statNumber}>{posts.reduce((sum, p) => sum + p.likes, 0)}</p>
        </div>
        <div style={styles.statCard}>
          <h3>Total Shares</h3>
          <p style={styles.statNumber}>{posts.reduce((sum, p) => sum + p.shares, 0)}</p>
        </div>
        <div style={styles.statCard}>
          <h3>Avg Sentiment</h3>
          <p style={styles.statNumber}>
            {posts.filter(p => p.analyticsresult).length > 0
              ? (posts.reduce((sum, p) => sum + (p.analyticsresult?.sentiment_score || 0), 0) / 
                 posts.filter(p => p.analyticsresult).length).toFixed(2)
              : 'N/A'}
          </p>
        </div>
      </div>

      <div style={styles.chartContainer}>
        <Line data={chartData} options={chartOptions} />
      </div>

      <div style={styles.postsSection}>
        <h2>Recent Posts</h2>
        <div style={styles.postsList}>
          {posts.map(post => (
            <div key={post.id} style={styles.postCard}>
              <p style={styles.postContent}>{post.content}</p>
              <div style={styles.postMeta}>
                <span>❤️ {post.likes}</span>
                <span>🔄 {post.shares}</span>
                {post.analyticsresult && (
                  <span>📊 Sentiment: {post.analyticsresult.sentiment_score.toFixed(2)}</span>
                )}
              </div>
              <small style={styles.timestamp}>
                {new Date(post.timestamp).toLocaleString()}
              </small>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}

const styles = {
  container: {
    padding: '20px',
    maxWidth: '1400px',
    margin: '0 auto',
    fontFamily: 'Arial, sans-serif',
  },
  title: {
    textAlign: 'center',
    color: '#333',
    marginBottom: '30px',
  },
  stats: {
    display: 'grid',
    gridTemplateColumns: 'repeat(auto-fit, minmax(200px, 1fr))',
    gap: '20px',
    marginBottom: '30px',
  },
  statCard: {
    backgroundColor: '#f8f9fa',
    padding: '20px',
    borderRadius: '8px',
    textAlign: 'center',
    boxShadow: '0 2px 4px rgba(0,0,0,0.1)',
  },
  statNumber: {
    fontSize: '2em',
    fontWeight: 'bold',
    color: '#4CAF50',
    margin: '10px 0',
  },
  chartContainer: {
    backgroundColor: 'white',
    padding: '20px',
    borderRadius: '8px',
    boxShadow: '0 2px 4px rgba(0,0,0,0.1)',
    marginBottom: '30px',
  },
  postsSection: {
    marginTop: '30px',
  },
  postsList: {
    display: 'grid',
    gridTemplateColumns: 'repeat(auto-fill, minmax(300px, 1fr))',
    gap: '20px',
  },
  postCard: {
    backgroundColor: 'white',
    padding: '15px',
    borderRadius: '8px',
    boxShadow: '0 2px 4px rgba(0,0,0,0.1)',
    border: '1px solid #e0e0e0',
  },
  postContent: {
    fontSize: '14px',
    marginBottom: '10px',
    color: '#333',
  },
  postMeta: {
    display: 'flex',
    justifyContent: 'space-around',
    marginBottom: '10px',
    fontSize: '14px',
    color: '#666',
  },
  timestamp: {
    color: '#999',
    fontSize: '12px',
  },
};

export default Dashboard;
