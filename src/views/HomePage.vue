<template>
  <main class="projects-container">
    <Checklist />
    
    <hr class="divider">
    
    <Notepad />
  </main>
</template>

<script setup lang="ts">
// Стандартные компоненты шаблона
import TheWelcome from "@/components/TheWelcome.vue";
import HelloWorld from "@/components/HelloWorld.vue";

// Импортируем наши новые компоненты
// Символ @ заменяет путь к папке src
import Checklist from "@/components/Checklist.vue";
import Notepad from "@/components/Notepad.vue";
</script>

<style scoped>
.projects-container {
  padding: 20px;
  max-width: 800px;
  margin: 0 auto;
}
.divider {
  margin: 40px 0;
  border: none;
  border-top: 2px dashed #666;
}
</style>