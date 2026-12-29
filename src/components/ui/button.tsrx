import type { Children } from "ripple";
import { cva, type VariantProps } from "class-variance-authority";
import { type ClassValue, clsx } from "clsx";
import { twMerge } from "tailwind-merge";

function cn(...inputs: ClassValue[]): string {
	return twMerge(clsx(inputs));
}

/** shadcn/ui button variants with Tailwind utilities and no custom theme. */
export const buttonVariants = cva(
	"inline-flex shrink-0 items-center justify-center gap-2 whitespace-nowrap rounded-md text-sm font-medium outline-none transition-all focus-visible:border-ring focus-visible:ring-[3px] focus-visible:ring-ring/50 disabled:pointer-events-none disabled:opacity-50 [&_svg]:pointer-events-none [&_svg]:shrink-0 [&_svg:not([class*='size-'])]:size-4",
	{
		variants: {
			variant: {
				default: "bg-primary text-primary-foreground shadow-xs hover:bg-primary/90",
				destructive:
					"bg-destructive text-white shadow-xs hover:bg-destructive/90 focus-visible:ring-destructive/20",
				outline: "border bg-background shadow-xs hover:bg-accent hover:text-accent-foreground",
				secondary: "bg-secondary text-secondary-foreground shadow-xs hover:bg-secondary/80",
				ghost: "hover:bg-accent hover:text-accent-foreground",
				link: "text-primary underline-offset-4 hover:underline",
			},
			size: {
				default: "h-9 px-4 py-2 has-[>svg]:px-3",
				sm: "h-8 gap-1.5 rounded-md px-3 has-[>svg]:px-2.5",
				lg: "h-10 rounded-md px-6 has-[>svg]:px-4",
				icon: "size-9",
			},
		},
		defaultVariants: {
			variant: "default",
			size: "default",
		},
	},
);

export type ButtonVariants = VariantProps<typeof buttonVariants>;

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
