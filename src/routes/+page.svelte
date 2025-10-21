<script lang="ts">
  import { onMount } from 'svelte'
  import { supabase } from '$lib/supabase/client'
  import type { Database } from '$lib/supabase/types'
  import TaskList from '$lib/components/TaskList.svelte'
  import AddTask from '$lib/components/AddTask.svelte'
  import Header from '$lib/components/Header.svelte'

  type Task = Database['public']['Tables']['tasks']['Row']

  let tasks: Task[] = []
  let loading = true

  async function loadTasks() {
    loading = true
    const { data, error } = await supabase
      .from('tasks')
      .select('*')
      .order('created_at', { ascending: false })

    if (error) {
      console.error('Error loading tasks:', error)
    } else {
      tasks = data || []
    }
    loading = false
  }

  async function addTask(title: string) {
    const { error } = await supabase
      .from('tasks')
      .insert({ title })

    if (error) {
      console.error('Error adding task:', error)
    } else {
      await loadTasks()
    }
  }

  async function toggleTask(id: string, completed: boolean) {
    const { error } = await supabase
      .from('tasks')
      .update({ completed })
      .eq('id', id)

    if (error) {
      console.error('Error updating task:', error)
    } else {
      tasks = tasks.map(t => t.id === id ? { ...t, completed } : t)
    }
  }

  async function deleteTask(id: string) {
    const { error } = await supabase
      .from('tasks')
      .delete()
      .eq('id', id)

    if (error) {
      console.error('Error deleting task:', error)
    } else {
      tasks = tasks.filter(t => t.id !== id)
    }
  }

  onMount(() => {
    loadTasks()

    const channel = supabase
      .channel('tasks-changes')
      .on(
        'postgres_changes',
        { event: '*', schema: 'public', table: 'tasks' },
        () => {
          loadTasks()
        }
      )
      .subscribe()

    return () => {
      supabase.removeChannel(channel)
    }
  })
</script>

<div class="container mx-auto px-4 py-8 lg:py-12 max-w-4xl">
  <Header />

  <div class="bg-white dark:bg-slate-800 rounded-2xl shadow-xl p-6 md:p-8 lg:p-10 space-y-6">
    <AddTask onAdd={addTask} />

    {#if loading}
      <div class="flex justify-center py-12">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-primary-600"></div>
      </div>
    {:else}
      <TaskList
        {tasks}
        onToggle={toggleTask}
        onDelete={deleteTask}
      />
    {/if}
  </div>

  <footer class="mt-8 text-center text-sm text-slate-600 dark:text-slate-400">
    <p>Built with SvelteKit, Supabase, and TailwindCSS 4</p>
  </footer>
</div>
