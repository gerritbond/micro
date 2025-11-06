import { useState } from 'preact/hooks';

export function App() {
  const [count, setCount] = useState(0);

  return (
    <div className="app">
      <header className="app-header">
        <h1>Microfrontend Sample</h1>
        <p>Built with Preact</p>
      </header>
      <main className="app-main">
        <div className="counter">
          <button onClick={() => setCount(count - 1)}>-</button>
          <span className="count">{count}</span>
          <button onClick={() => setCount(count + 1)}>+</button>
        </div>
        <p className="info">
          Edit <code>src/app.tsx</code> and save to test HMR
        </p>
      </main>
    </div>
  );
}
