import_module "task";

walker main {
    can entry {
        print("🚀 Starting Task Manager...");

        TaskManager tman = spawn here --> TaskManager;
        tman.add_task();
        tman.list_tasks();

        print("👋 Exiting Task Manager. Goodbye!");
    }
}
