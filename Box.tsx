import React from "react";

type BoxProps = {
  children?: React.ReactNode;
  width?: string | number;
  height?: string | number;
  padding?: string | number;
  background?: string;
  border?: string;
  borderRadius?: string | number;
  style?: React.CSSProperties;
  className?: string;
};

export default function Box({
  children,
  width,
  height,
  padding,
  background,
  border,
  borderRadius,
  style,
  className,
}: BoxProps) {
  return (
    <div
      className={className}
      style={{
        width,
        height,
        padding,
        background,
        border,
        borderRadius,
        boxSizing: "border-box",
        ...style,
      }}
    >
      {children}
    </div>
  );
}
