
async function compileCode() {

    const code = document.getElementById("codeEditor").value;
    const button = document.getElementById("compileBtn");

    const astOutput = document.getElementById("astOutput");
    const tacOutput = document.getElementById("tacOutput");
    const symbolOutput = document.getElementById("symbolOutput");
    const semanticOutput = document.getElementById("semanticOutput");
    const messageOutput = document.getElementById("messageOutput");

    if (!code.trim()) {
        messageOutput.textContent = "Please write some source code first!";
        return;
    }

    button.disabled = true;
    button.textContent = "Compiling...";

    messageOutput.textContent = "Compiler is running...";

    try {

        const response = await fetch("/compile", {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify({ code: code })
        });

        const result = await response.json();

        if (!response.ok) {
            throw new Error(result.error || "Compilation failed!");
        }

        const output = result.output || "";

        const headings = [
            "========== ABSTRACT SYNTAX TREE ==========",
            "========== THREE ADDRESS CODE ==========",
            "========== SYMBOL TABLE =========="
        ];

        const sections = [];

        function extractSection(heading, nextHeading) {

            const start = output.indexOf(heading);

            if (start === -1) {
                return {
                    content: "Not generated.",
                    start: -1,
                    end: -1
                };
            }

            const contentStart = start + heading.length;

            let end = nextHeading
                ? output.indexOf(nextHeading, contentStart)
                : output.indexOf("\nSemantic Errors:", contentStart);

            if (end === -1) {
                end = output.length;
            }

            const content = output
                .slice(contentStart, end)
                .replace(/^\s*\n/, "")
                .replace(/\n?=+\s*$/, "")
                .trim();

            return {
                content: content || "No output.",
                start: start,
                end: end
            };
        }

        const ast = extractSection(headings[0], headings[1]);
        const tac = extractSection(headings[1], headings[2]);
        const symbol = extractSection(headings[2], null);

        sections.push(ast, tac, symbol);

        astOutput.textContent = ast.content;
        tacOutput.textContent = tac.content;
        symbolOutput.textContent = symbol.content;

        const semanticLines = output
            .split("\n")
            .filter(line =>
                line.includes("Semantic Error:") ||
                line.includes("Semantic Errors:")
            );

if (
    output.includes("Syntax Error") ||
    (result.error && result.error.includes("Syntax Error"))
) {
    semanticOutput.textContent =
        "Semantic analysis not performed due to syntax error.";
} else {
    semanticOutput.textContent = semanticLines.length
        ? semanticLines.join("\n")
        : "No semantic errors found.";
}
        let remainingOutput = output;

        sections
            .filter(section => section.start !== -1)
            .sort((a, b) => b.start - a.start)
            .forEach(section => {
                remainingOutput =
                    remainingOutput.slice(0, section.start) +
                    remainingOutput.slice(section.end);
            });

        const messages = remainingOutput
            .split("\n")
            .filter(line =>
                line.trim() &&
                !line.includes("Semantic Error:") &&
                !line.includes("Semantic Errors:") &&
                !line.includes("SyntaxLab Parser Started")
            );

        const finalMessages = [];

        if (messages.length) {
            finalMessages.push(messages.join("\n"));
        }

        if (result.error) {
            finalMessages.push("Compiler Error:\n" + result.error);
        }

        messageOutput.textContent = finalMessages.length
            ? finalMessages.join("\n\n")
            : "Compilation completed successfully.";

    } catch (error) {

        messageOutput.textContent =
            "Compilation Failed!\n" + error.message;

    } finally {

        button.disabled = false;
        button.textContent = "Compile Code";

    }
}
