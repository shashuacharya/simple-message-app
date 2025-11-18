async function sendMessage() {
    const message = document.getElementById("msg").value;

    const res = await fetch("http://localhost:5000/api/message", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ message })
    });

    const data = await res.json();
    document.getElementById("response").innerText = data.reply;
}
