<template>
  <div class="checklist-app">
    <h2>Чеклист</h2>
    
    <div class="add-task">
      <input 
        v-model="newTaskText" 
        @keyup.enter="addTask" 
        placeholder="Введите новую задачу..."
      >
      <button @click="addTask">Добавить</button>
    </div>

    <ul>
      <li v-for="task in tasks" :key="task.id" class="task-item">
        <input type="checkbox" v-model="task.isDone">
        
        <span 
          v-if="!task.isEditing" 
          :class="{ done: task.isDone }" 
          @click="task.isEditing = true"
          class="task-text"
        >
          {{ task.text }}
        </span>
        <input 
          v-else 
          v-model="task.text" 
          @blur="task.isEditing = false" 
          @keyup.enter="task.isEditing = false"
          class="edit-input"
          autofocus
        >
        
        <button @click="removeTask(task.id)" class="delete-btn">✖</button>
      </li>
    </ul>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const newTaskText = ref('')
const nextId = ref(3)
const tasks = ref([])

const addTask = () => {
  if (newTaskText.value.trim() === '') return
  
  tasks.value.push({
    id: nextId.value++,
    text: newTaskText.value,
    isDone: false,
    isEditing: false
  })
  newTaskText.value = ''
}

const removeTask = (id) => {
  tasks.value = tasks.value.filter(task => task.id !== id)
}
</script>

<style scoped>
.checklist-app {
  margin: 20px 0;
  font-family: sans-serif;
}
.add-task {
  display: flex;
  gap: 10px;
  margin-bottom: 20px;
}
.add-task input {
  flex-grow: 1;
  padding: 8px;
}
.task-item {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 10px;
  list-style-type: none;
}
ul {
  padding-left: 0;
}
.task-text {
  cursor: pointer;
  flex-grow: 1;
}
.edit-input {
  flex-grow: 1;
  padding: 4px;
}
.done {
  text-decoration: line-through;
  color: gray;
}
.delete-btn {
  background: #ff4d4d;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  padding: 4px 8px;
}
</style>