document.addEventListener("DOMContentLoaded", function() {
    const reportPanel = document.querySelector(".report-panel");
    const submitButton = document.getElementById("submit-report");
    const closeButton = document.getElementById("close-report");
    const reportMessage = document.getElementById("report-message");
    
    window.addEventListener("message", function(event) {
        if (event.data.type === "ui") {
            reportPanel.style.display = event.data.display ? "block" : "none";
        }
    });
    
    submitButton.addEventListener("click", function() {
        const message = reportMessage.value;
        if (message.trim() !== "") {
            fetch(`https://${GetParentResourceName()}/submit`, {
                method: "POST",
                headers: {
                    "Content-Type": "application/json; charset=UTF-8",
                },
                body: JSON.stringify({ message: message })
            }).then(() => {
                reportMessage.value = "";
            });
        }
    });
    
    closeButton.addEventListener("click", function() {
        fetch(`https://${GetParentResourceName()}/close`, {
            method: "POST",
            headers: {
                "Content-Type": "application/json; charset=UTF-8",
            },
            body: JSON.stringify({})
        });
    });
});