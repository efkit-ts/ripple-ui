import type { Children } from "ripple";
import type { ButtonVariants } from "../../lib/button-variants.lib";
import { buttonVariants } from "../../lib/button-variants.lib";
import { cn } from "../../lib/cn.lib";

export interface ButtonProps extends ButtonVariants {
	readonly type?: "button" | "submit" | "reset";
	readonly disabled?: boolean;
	readonly className?: string;
	readonly classNames?: { readonly root?: string; readonly label?: string };
	readonly onclick?: (event: MouseEvent & { readonly currentTarget: HTMLButtonElement }) => void;
	readonly children?: Children;
}

/** shadcn-style button: cva variants, twMerge class merging and a slot-based classNames override. */
export function Button({
	variant,
	size,
	type = "button",
	disabled,
	className,
	classNames,
	onclick,
	children,
}: ButtonProps) @{
	<button
		type={type}
		disabled={disabled}
		onclick={onclick}
		data-slot="button"
		class={cn(buttonVariants({ variant, size }), classNames?.root, className)}
	>
		<span data-slot="button-label" class={cn(classNames?.label)}>{children}</span>
	</button>
}
