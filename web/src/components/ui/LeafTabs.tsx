import { useEffect, useRef, useState, type KeyboardEvent, type ReactNode } from 'react';

export type LeafTab<T extends string> = {
  key: T;
  label: string;
  icon?: ReactNode;
  count?: number;
  alert?: boolean;
};

type LeafTabsProps<T extends string> = {
  tabs: LeafTab<T>[];
  active: T;
  onChange: (key: T) => void;
  label?: string;
};

/**
 * Leaf Tabs adapted from UI Moments (MIT).
 * https://github.com/guanmo-ai/ui-moments
 */
export function LeafTabs<T extends string>({ tabs, active, onChange, label = 'Inspector panels' }: LeafTabsProps<T>) {
  const buttons = useRef<Array<HTMLButtonElement | null>>([]);
  const [moving, setMoving] = useState(false);
  const index = Math.max(0, tabs.findIndex((tab) => tab.key === active));

  useEffect(() => {
    if (!moving) return undefined;
    const timer = window.setTimeout(() => setMoving(false), 480);
    return () => window.clearTimeout(timer);
  }, [moving]);

  const select = (next: number) => {
    const target = tabs[(next + tabs.length) % tabs.length];
    if (!target || target.key === active) return;
    setMoving(true);
    onChange(target.key);
  };

  const onKeyDown = (event: KeyboardEvent<HTMLButtonElement>, position: number) => {
    let next: number | null = null;
    if (event.key === 'ArrowRight' || event.key === 'ArrowDown') next = position + 1;
    if (event.key === 'ArrowLeft' || event.key === 'ArrowUp') next = position - 1;
    if (event.key === 'Home') next = 0;
    if (event.key === 'End') next = tabs.length - 1;
    if (next === null) return;
    event.preventDefault();
    select(next);
    const target = (next + tabs.length) % tabs.length;
    window.setTimeout(() => buttons.current[target]?.focus(), 0);
  };

  return (
    <div
      className="leaf-tabs"
      role="tablist"
      aria-label={label}
      data-moving={moving ? 'true' : 'false'}
      style={{ '--leaf-index': index, '--leaf-count': tabs.length } as React.CSSProperties}
    >
      <span className="leaf-tabs__leaf" aria-hidden="true" />
      {tabs.map((tab, position) => (
        <button
          key={tab.key}
          ref={(node) => {
            buttons.current[position] = node;
          }}
          type="button"
          role="tab"
          aria-selected={tab.key === active}
          tabIndex={tab.key === active ? 0 : -1}
          onClick={() => select(position)}
          onKeyDown={(event) => onKeyDown(event, position)}
        >
          {tab.icon}
          <span>{tab.label}</span>
          {tab.count !== undefined && tab.count > 0 && (
            <span className={`leaf-tabs__count${tab.alert ? ' leaf-tabs__count--alert' : ''}`}>{tab.count}</span>
          )}
        </button>
      ))}
    </div>
  );
}
