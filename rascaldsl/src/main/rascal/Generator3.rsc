module Generator3

import IO;
import Set;
import List;
import AST;
import Syntax;
import String;

import Parser;
import Implode;

str generator3(cast) {
    ast = implode(cast);

    str rVal =
        "Info of the planning DepartmentABC\n"
      + "All Persons:\n"
      + "<for (person <- { name | /personTasks(str name, _) := ast }) {><person>\n<}>\n"
      + "All actions of tasks:\n"
      + "======\n"
      + "        <printTaskWithDuration(ast)>\n"
      + "======\n"
      + "Other way of listing all tasks:\n"
      + "        <printTaskWithoutDuration(ast)>\n";

    return rVal;
}

str printTaskWithDuration(ast) {
    list[str] rVal = [];
    for (<a, p, d> <- [ <action, prio, duration> | /task(action, int prio, duration) := ast ]) {
        rVal += "<printAction(a)> <p> <printDuration(d)>";
    }
    return intercalate(" &\n", rVal);
}

str printTaskWithoutDuration(ast) {
    list[str] rVal = [];
    for (<a, p> <- [ <action, prio> | /task(action, int prio, _) := ast ]) {
        rVal += "<printAction(a)> <p>";
    }
    return intercalate(" ,\n", rVal);
}

str printAction(action) {
    if (/lunch(lunchAction(str location)) := action)
        return "Lunch at location <location>";

    if (/meeting(meetingAction(str topic)) := action) {
        str cleanTopic = replaceAll(topic, "\"", "");
        return "Meeting with topic <cleanTopic>";
    }

    if (/paper(paperAction(str report)) := action)
        return "Paper for journal <report>";

    if (/payment(paymentAction(int amount)) := action)
        return "Pay <amount> Euro";

    return "Unknown action!";
}

str printDuration(duration) {
    if (/duration(int dl, unit) := duration) {
        str u = "";
        if (/minute(_) := unit) u = "m";
        if (/hour(_)   := unit) u = "h";
        if (/day(_)    := unit) u = "d";
        if (/week(_)   := unit) u = "w";
        return "with duration: <dl> <u>";
    }
    return ""; // duration is optional
}
