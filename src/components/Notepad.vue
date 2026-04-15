<template>
  <div class="notepad-app">
    <h2>Блокнот</h2>

    <div class="search-box">
      <input 
        v-model="searchQuery" 
        placeholder="Поиск по тексту записей"
      >
    </div>

    <div class="notepad-layout">
      <div class="notes-menu">
        <button class="add-btn" @click="addNote">+ Новая запись</button>
        
        <div v-if="filteredNotes.length === 0" class="empty-msg">
          Записей не найдено.
        </div>

        <div 
          v-for="note in filteredNotes" 
          :key="note.id" 
          class="menu-item"
          :class="{ active: activeNote && activeNote.id === note.id }"
          @click="setActiveNote(note)"
        >
          <span class="note-preview">
            {{ note.text.substring(0, 15) || 'Новая запись...' }}
          </span>
          <button @click.stop="deleteNote(note.id)" class="mini-delete">✖</button>
        </div>
      </div>

      <div class="editor-area">
        <textarea 
          v-if="activeNote"
          v-model="activeNote.text" 
          placeholder="Текст записи..."
        ></textarea>
        
        <div v-else class="placeholder-text" style="padding: 0 20px;">
          Выберите запись слева или создайте новую
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'

const searchQuery = ref('')
const nextId = ref(3)
const activeNote = ref(null)

const notes = ref([])

const filteredNotes = computed(() => {
  if (!searchQuery.value) return notes.value
  const query = searchQuery.value.toLowerCase()
  return notes.value.filter(note => note.text.toLowerCase().includes(query))
})

const addNote = () => {
  const newNote = { 
    id: nextId.value++,
    text: '', 
    date: new Date().toLocaleString() 
  }
  notes.value.unshift(newNote)
  activeNote.value = newNote
}

const setActiveNote = (note) => {
  activeNote.value = note
}

const deleteNote = (id) => {
  notes.value = notes.value.filter(note => note.id !== id)
  if (activeNote.value && activeNote.value.id === id) {
    activeNote.value = null
  }
}
</script>

<style scoped>
.notepad-app {
  margin: 20px auto;
  font-family: sans-serif;
  max-width: 800px;
}

.search-box {
  margin-bottom: 15px;
}

.search-box input {
  width: 100%;
  padding: 10px;
  box-sizing: border-box;
  border: 1px solid #ccc;
  border-radius: 4px;
}

.notepad-layout {
  display: flex;
  height: 400px;
  border: 1px solid #ddd;
  border-radius: 8px;
  overflow: hidden;
}

.notes-menu {
  width: 200px;
  border-right: 1px solid #ddd;
  background: #f9f9f9;
  display: flex;
  flex-direction: column;
  overflow-y: auto;
}

.add-btn {
  padding: 10px;
  background: #42b983;
  color: white;
  border: none;
  cursor: pointer;
  font-weight: bold;
}

.menu-item {
  padding: 12px 10px;
  border-bottom: 1px solid #eee;
  cursor: pointer;
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 14px;
}

.menu-item:hover {
  background: #f0f0f0;
}

.menu-item.active {
  background: #e7f3ef;
  border-left: 4px solid #42b983;
}

.note-preview {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  flex-grow: 1;
}

.mini-delete {
  background: none;
  border: none;
  color: #ff4d4d;
  cursor: pointer;
  font-size: 14px;
  padding: 0 5px;
}

.editor-area {
  flex-grow: 1;
  background: white;
}

.editor-area textarea {
  width: 100%;
  height: 100%;
  padding: 20px;
  box-sizing: border-box;
  border: none;
  resize: none;
  font-size: 16px;
  outline: none;
  font-family: inherit;
}

.placeholder-text {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: #999;
}

.empty-msg {
  padding: 20px;
  text-align: center;
  color: #999;
  font-size: 13px;
}
</style>