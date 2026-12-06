import { useState } from 'react';
import { Check, Copy } from 'lucide-react';

type CopyButtonProps = {
  value: string;
  onCopied?: () => void;
  label?: string;
};

/**
 * Copy Button adapted from UI Moments (MIT).
 * https://github.com/guanmo-ai/ui-moments
 */
export function CopyButton({ value, onCopied, label = 'Copy source' }: CopyButtonProps) {
  const [copied, setCopied] = useState(false);

  const copy = async () => {
    try {
      await navigator.clipboard.writeText(value);
    } catch {
      const textarea = document.createElement('textarea');
      textarea.value = value;
      textarea.style.position = 'fixed';
      textarea.style.opacity = '0';
      document.body.appendChild(textarea);
      textarea.select();
      document.execCommand('copy');
      textarea.remove();
    }
    setCopied(true);
    onCopied?.();
    window.setTimeout(() => setCopied(false), 1400);
  };

  return (
    <button
      type="button"
      className="copy-morph"
      data-copied={copied ? 'true' : 'false'}
      onClick={() => void copy()}
      title={copied ? 'Copied' : label}
      aria-label={copied ? 'Copied' : label}
    >
      <span className="copy-morph__icons" aria-hidden="true">
        <Copy className="copy-clip" size={11} />
        <Check className="copy-check" size={11} />
      </span>
    </button>
  );
}
