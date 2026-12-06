import { useEffect, useRef, type ReactNode } from 'react';

type ShakeBoundaryProps = {
  trigger: string;
  children: ReactNode;
};

/**
 * Code Shake adapted from UI Moments (MIT).
 * https://github.com/guanmo-ai/ui-moments
 */
export function ShakeBoundary({ trigger, children }: ShakeBoundaryProps) {
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!trigger || !ref.current) return;
    if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
    const node = ref.current;
    node.animate(
      [
        { transform: 'translateX(0)' },
        { transform: 'translateX(-3px)' },
        { transform: 'translateX(3px)' },
        { transform: 'translateX(-2px)' },
        { transform: 'translateX(0)' },
      ],
      { duration: 300, easing: 'cubic-bezier(.36,.07,.19,.97)' },
    );
  }, [trigger]);

  return (
    <div ref={ref} className="shake-boundary">
      {children}
    </div>
  );
}
