"use client"

import * as React from "react"
import { cn } from "@/lib/utils"

export interface CalendarProps extends React.HTMLAttributes<HTMLDivElement> {
  selected?: Date
  onSelect?: (date: Date | undefined) => void
}

function Calendar({
  className,
  selected,
  onSelect,
  ...props
}: CalendarProps) {
  const today = new Date()
  const currentMonth = today.getMonth()
  const currentYear = today.getFullYear()

  return (
    <div className={cn("p-3", className)} {...props}>
      <div className="flex justify-center items-center mb-4">
        <h3 className="text-sm font-medium">
          {today.toLocaleDateString('en-US', { month: 'long', year: 'numeric' })}
        </h3>
      </div>
      <div className="text-center text-sm text-muted-foreground">
        Calendar component temporarily simplified for deployment compatibility.
        <br />
        Selected date: {selected?.toLocaleDateString() || 'None'}
      </div>
    </div>
  )
}
Calendar.displayName = "Calendar"

export { Calendar }
