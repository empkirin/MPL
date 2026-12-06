type InkSwitchProps = {
  checked: boolean;
  onChange: (checked: boolean) => void;
  label: string;
};

/**
 * Ink Switch adapted from UI Moments (MIT).
 * https://github.com/guanmo-ai/ui-moments
 */
export function InkSwitch({ checked, onChange, label }: InkSwitchProps) {
  return (
    <button
      type="button"
      role="switch"
      aria-checked={checked}
      aria-label={label}
      className="ink-switch"
      onClick={() => onChange(!checked)}
    >
      <span className="ink-switch__fill" aria-hidden="true" />
      <span className="ink-switch__knob" aria-hidden="true" />
    </button>
  );
}
