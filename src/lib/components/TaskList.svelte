<script lang="ts">
  import type { Database } from '$lib/supabase/types'
  import TaskItem from './TaskItem.svelte'

  type Task = Database['public']['Tables']['tasks']['Row']

  export let tasks: Task[]
  export let onToggle: (id: string, completed: boolean) => void
  export let onDelete: (id: string) => void

  $: completedCount = tasks.filter(t => t.completed).length
  $: totalCount = tasks.length
</script>

<div class="space-y-4">
  {#if tasks.length === 0}
    <div class="text-center py-12">
      <svg class="mx-auto h-16 w-16 text-slate-400 dark:text-slate-600 mb-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
      </svg>
      <p class="text-slate-600 dark:text-slate-400 text-lg">No tasks yet. Add one to get started!</p>
    </div>
  {:else}
    <div class="flex items-center justify-between px-2 py-3 border-b border-slate-200 dark:border-slate-700">
      <h2 class="text-lg font-semibold text-slate-800 dark:text-white">
        Your Tasks
      </h2>
      <span class="text-sm text-slate-600 dark:text-slate-400">
        {completedCount} of {totalCount} completed
      </span>
    </div>

    <div class="space-y-2">
      {#each tasks as task (task.id)}
        <TaskItem
          {task}
          onToggle={() => onToggle(task.id, !task.completed)}
          onDelete={() => onDelete(task.id)}
        />
      {/each}
    </div>
  {/if}
</div>
