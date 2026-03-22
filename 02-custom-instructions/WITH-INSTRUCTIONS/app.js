async function fetchCustomerProfile(customerId) {
  const response = await fetch(`/api/customers/${customerId}`);
  return response.json();
}

window.fetchCustomerProfile = fetchCustomerProfile;
