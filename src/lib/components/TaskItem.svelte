<script lang="ts">
  import type { Database } from '$lib/supabase/types'

  type Task = Database['public']['Tables']['tasks']['Row']

  export let task: Task
  export let onToggle: () => void
  export let onDelete: () => void

  let isDeleting = false

  async function handleDelete() {
    isDeleting = true
    await onDelete()
  }
</script>

<div
  class="group flex flex-col sm:flex-row sm:items-center gap-3 p-4 rounded-lg border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-700/50 hover:bg-slate-100 dark:hover:bg-slate-700 transition-all duration-200"
  class:opacity-60={task.completed}
>
  <div class="flex items-center gap-3 flex-1 min-w-0">
    <input
      type="checkbox"
      checked={task.completed}
      on:change={onToggle}
      class="w-5 h-5 rounded border-slate-300 dark:border-slate-600 text-primary-600 focus:ring-2 focus:ring-primary-500 focus:ring-offset-2 dark:focus:ring-offset-slate-800 cursor-pointer transition-all"
    />
    <span
      class="flex-1 text-slate-800 dark:text-white break-words"
      class:line-through={task.completed}
      class:text-slate-500={task.completed}
      class:dark:text-slate-400={task.completed}
    >
      {task.title}
    </span>
  </div>

  <div class="flex items-center gap-2 sm:gap-3 sm:ml-auto">
    <time class="text-xs text-slate-500 dark:text-slate-400 whitespace-nowrap">
      {new Date(task.created_at).toLocaleDateString()}
    </time>
    <button
      on:click={handleDelete}
      disabled={isDeleting}
      class="p-2 text-slate-400 hover:text-red-600 dark:hover:text-red-400 transition-colors duration-200 rounded-md hover:bg-red-50 dark:hover:bg-red-900/20 focus:outline-none focus:ring-2 focus:ring-red-500 disabled:opacity-50 disabled:cursor-not-allowed"
      title="Delete task"
    >
      <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
      </svg>
    </button>
  </div>
</div>
