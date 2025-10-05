node Task {
    has description: str;
    has completed: bool = false;
}

walker TaskManager {
    can add_task entry {
        description = std.input("Enter task description: ");
        new_task = spawn here --> Task(description=description);
        report "✅ Added task: " + description;
    }

    can list_tasks entry {
        for t in here.outnodes {
            report "📋 Task: " + t.description + ", Completed: " + str(t.completed);
        }
    }

    can complete_task entry {
        description = std.input("Enter task to complete: ");
        for t in here.outnodes {
            if t.description == description {
                t.completed = true;
                report "🎯 Completed task: " + description;
            }
        }
    }
}
