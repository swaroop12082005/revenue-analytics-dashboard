"use client"

import { useTransition } from "react"
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select"
import { toast } from "sonner"
import { Check, X } from "lucide-react"
import { Button } from "@/components/ui/button"
import { updateTaskStatusAction } from "@/app/actions/tasks"
import type { TaskStatus } from "@/lib/types"

export function TaskStatusControl({
  id,
  status,
}: {
  id: string
  status: TaskStatus
}) {
  const [pending, startTransition] = useTransition()

  function onChange(value: string | null) {
    if (!value || value === status) return
    startTransition(async () => {
      try {
        const fd = new FormData()
        fd.set("id", id)
        fd.set("status", value)
        await updateTaskStatusAction(fd)
        toast.success("Status updated")
      } catch (e) {
        toast.error(e instanceof Error ? e.message : "Failed to update")
      }
    })
  }

  // Overdue is derived automatically; allow setting working states + completed
  return (
    <div className="flex items-center gap-1">
      <Select value={status === "overdue" ? "pending" : status} onValueChange={onChange} disabled={pending}>
        <SelectTrigger size="sm" className="w-[110px]">
          <SelectValue />
        </SelectTrigger>
        <SelectContent>
          <SelectItem value="pending">Pending</SelectItem>
          <SelectItem value="in_progress">In Progress</SelectItem>
          <SelectItem value="completed">Completed</SelectItem>
          <SelectItem value="cancelled">Cancelled</SelectItem>
        </SelectContent>
      </Select>
      <Button
        variant="ghost"
        size="icon"
        className="h-8 w-8 text-green-600 hover:text-green-700 hover:bg-green-100"
        onClick={() => onChange("completed")}
        disabled={pending || status === "completed"}
        title="Mark as completed"
      >
        <Check className="h-4 w-4" />
      </Button>
      <Button
        variant="ghost"
        size="icon"
        className="h-8 w-8 text-red-600 hover:text-red-700 hover:bg-red-100"
        onClick={() => onChange("cancelled")}
        disabled={pending || status === "cancelled"}
        title="Mark as cancelled"
      >
        <X className="h-4 w-4" />
      </Button>
    </div>
  )
}
