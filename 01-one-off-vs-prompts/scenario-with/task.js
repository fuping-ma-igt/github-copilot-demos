const rawContacts = [
  { name: "Ari", email: "ari@example.com", phone: "(555) 112-3456" },
  { name: "Kai", email: "kai.example.com", phone: "5551120000" },
  { name: "Rey", email: "rey@example.io", phone: null },
  { name: "Noor", email: "", phone: "555-09" }
];

function normalizeContacts(contacts) {
  return contacts.map((c) => ({
    fullName: (c.name || "").trim(),
    email: c.email,
    phone: c.phone,
    valid: true,
    errors: []
  }));
}

const output = normalizeContacts(rawContacts);
console.log("prompt-file baseline output", output);

document.getElementById("results").innerHTML = `
  <pre>${JSON.stringify(output, null, 2)}</pre>
`;
