<script lang="ts">
  export let onAdd: (title: string) => void

  let title = ''
  let isAdding = false

  async function handleSubmit() {
    if (!title.trim()) return

    isAdding = true
    await onAdd(title.trim())
    title = ''
    isAdding = false
  }

  function handleKeyPress(e: KeyboardEvent) {
    if (e.key === 'Enter') {
      handleSubmit()
    }
  }
</script>

<div class="space-y-2">
  <label for="task-input" class="block text-sm font-medium text-slate-700 dark:text-slate-300">
    Add a new task
  </label>
  <div class="flex flex-col sm:flex-row gap-3">
    <input
      id="task-input"
      type="text"
      bind:value={title}
      on:keypress={handleKeyPress}
      disabled={isAdding}
      placeholder="What needs to be done?"
      class="flex-1 px-4 py-3 rounded-lg border border-slate-300 dark:border-slate-600 bg-white dark:bg-slate-700 text-slate-900 dark:text-white placeholder-slate-400 dark:placeholder-slate-500 focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent transition-all disabled:opacity-50 disabled:cursor-not-allowed"
    />
    <button
      on:click={handleSubmit}
      disabled={!title.trim() || isAdding}
      class="px-6 py-3 bg-primary-600 hover:bg-primary-700 disabled:bg-slate-400 dark:disabled:bg-slate-600 text-white font-medium rounded-lg transition-all duration-200 focus:outline-none focus:ring-2 focus:ring-primary-500 focus:ring-offset-2 disabled:cursor-not-allowed transform hover:scale-105 active:scale-95 whitespace-nowrap"
    >
      {isAdding ? 'Adding...' : 'Add Task'}
    </button>
  </div>
</div>
