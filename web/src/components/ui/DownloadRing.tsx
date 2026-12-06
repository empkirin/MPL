import { Download } from 'lucide-react';
import type { CSSProperties } from 'react';

type DownloadRingProps = {
  label: string;
  state: 'idle' | 'loading' | 'done' | 'error';
  progress?: number;
  onClick: () => void;
  disabled?: boolean;
  title?: string;
};

/**
 * Download Ring adapted from UI Moments (MIT).
 * https://github.com/guanmo-ai/ui-moments
 */
export function DownloadRing({
  label,
  state,
  progress = 0,
  onClick,
  disabled = false,
  title,
}: DownloadRingProps) {
  const percent = Math.max(0, Math.min(1, progress));
  return (
    <button
      type="button"
      className="download-ring"
      data-state={state}
      onClick={onClick}
      disabled={disabled || state === 'loading'}
      title={title ?? label}
      aria-label={state === 'loading' ? `${label} ${Math.round(percent * 100)}%` : label}
      style={{ '--ring-progress': percent } as CSSProperties}
    >
      <span className="download-ring__label">
        <Download size={10} />
        {label}
      </span>
      {state === 'loading' && (
        <svg className="download-ring__ring" viewBox="0 0 24 24" aria-hidden="true">
          <circle className="track" cx="12" cy="12" r="9" />
          <circle className="bar" cx="12" cy="12" r="9" />
        </svg>
      )}
      <svg className="download-ring__check" viewBox="0 0 20 20" fill="none" aria-hidden="true">
        <path d="M4 10.5 8 14.5 16 5.5" strokeLinecap="round" strokeLinejoin="round" />
      </svg>
    </button>
  );
}
