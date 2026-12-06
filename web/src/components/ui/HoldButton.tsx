import { useRef, useState, type KeyboardEvent, type PointerEvent, type ReactNode } from 'react';

type HoldButtonProps = {
  label: string;
  icon?: ReactNode;
  onConfirm: () => void;
  hint?: string;
};

const HOLD_MS = 900;

/**
 * Hold to Confirm adapted from UI Moments (MIT).
 * https://github.com/guanmo-ai/ui-moments
 */
export function HoldButton({ label, icon, onConfirm, hint = 'keep holding' }: HoldButtonProps) {
  const [progress, setProgress] = useState(0);
  const frame = useRef<number | null>(null);
  const startedAt = useRef(0);
  const done = useRef(false);
  const completed = useRef(false);

  const stop = (cancelled: boolean) => {
    if (frame.current !== null) cancelAnimationFrame(frame.current);
    frame.current = null;
    if (cancelled) {
      done.current = false;
      setProgress(0);
    }
  };

  const tick = (now: number) => {
    if (!done.current) return;
    const elapsed = now - startedAt.current;
    const next = Math.min(1, elapsed / HOLD_MS);
    setProgress(next);
    if (next >= 1 && !completed.current) {
      completed.current = true;
      done.current = false;
      window.setTimeout(() => {
        setProgress(0);
        completed.current = false;
      }, 620);
      onConfirm();
      return;
    }
    frame.current = requestAnimationFrame(tick);
  };

  const start = () => {
    if (done.current) return;
    done.current = true;
    startedAt.current = performance.now();
    frame.current = requestAnimationFrame(tick);
  };

  const pointerDown = (event: PointerEvent<HTMLButtonElement>) => {
    if (event.button !== 0) return;
    event.currentTarget.setPointerCapture(event.pointerId);
    start();
  };

  const pointerUp = () => {
    stop(true);
  };

  const keyDown = (event: KeyboardEvent<HTMLButtonElement>) => {
    if (event.key !== ' ' && event.key !== 'Enter') return;
    event.preventDefault();
    if (!event.repeat) start();
  };

  const keyUp = (event: KeyboardEvent<HTMLButtonElement>) => {
    if (event.key === ' ' || event.key === 'Enter') stop(true);
  };

  return (
    <button
      type="button"
      className="hold-button"
      data-holding={progress > 0 && progress < 1 ? 'true' : 'false'}
      style={{ '--hold-progress': progress } as React.CSSProperties}
      onPointerDown={pointerDown}
      onPointerUp={pointerUp}
      onPointerCancel={() => stop(true)}
      onPointerLeave={() => stop(true)}
      onKeyDown={keyDown}
      onKeyUp={keyUp}
      onBlur={() => stop(true)}
      aria-label={`${label}. ${hint}.`}
    >
      <span className="hold-button__fill" aria-hidden="true" />
      <span className="hold-button__label">
        {icon}
        {label}
      </span>
      <span className="hold-button__hint" aria-live="polite">{hint}</span>
    </button>
  );
}
