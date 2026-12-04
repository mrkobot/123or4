// 123or4.com. On load the 1 enters from the left, the 2 drops in from the
// top, the 3 rises from the bottom and the 4 slides in from the right;
// "or" and ".com" stay still. Runs once. With reduced motion set, it
// simply appears in place (see .wordmark-digit in globals.css).
export function Wordmark({ className = "" }: { className?: string }) {
  return (
    <span className={`wordmark ${className}`} aria-label="123or4.com" role="img">
      <span aria-hidden className="wordmark-digit wordmark-from-left">1</span>
      <span aria-hidden className="wordmark-digit wordmark-from-top">2</span>
      <span aria-hidden className="wordmark-digit wordmark-from-bottom">3</span>
      <span aria-hidden>or</span>
      <span aria-hidden className="wordmark-digit wordmark-from-right">4</span>
      <span aria-hidden>.com</span>
    </span>
  );
}
