module Generator2

import IO;
import Set;
import List;
import AST;
import Syntax;
import String;

import Parser;
import Implode;

str generator2(cast) {
    ast = implode(cast);

    str rVal =
        "Info of the planning DepartmentABC\n"
      + "All Persons:\n";

    visit (ast) {
        case personTasks(str name, _):
            rVal += "        <name>\n";
    }

    rVal +=
        "All actions of tasks:\n"
      + "======\n";

    rVal += printTaskWithDuration(ast);

    rVal +=
        "\n"
      + "======\n"
      + "Other way of listing all tasks:\n"
      + "        <printTaskWithoutDuration(ast)>\n";

    return rVal;
}

str printTaskWithDuration(ast) {
    list[str] rVal = [];
    visit (ast) {
        case task(action, int prio, duration):
            rVal += "        <printAction(action)> <prio> <printDuration(duration)>";
    }
    return intercalate(" &\n", rVal);
}

str printTaskWithoutDuration(ast) {
    list[str] rVal = [];
    visit (ast) {
        case task(action, int prio, _):
            rVal += "<printAction(action)> <prio>";
    }
    return intercalate(" ,\n", rVal);
}

str printAction(action) {
    visit (action) {
        case lunchAction(str location):
            return "Lunch at location <location>";

        case meetingAction(str topic): {
            str cleanTopic = replaceAll(topic, "\"", "");
            return "Meeting with topic <cleanTopic>";
        }

        case paperAction(str report):
            return "Paper for journal <report>";

        case paymentAction(int amount):
            return "Pay <amount> Euro";
    }
    return "Unknown action!";
}

str printDuration(duration) {
    visit (duration) {
        case duration(int dl, unit): {
            str u = "";
            visit (unit) {
                case minute(): u = "m";
                case hour():   u = "h";
                case day():    u = "d";
                case week():   u = "w";
            }
            return "with duration: <dl> <u>";
        }
    }
    return ""; // duration is optional
}
