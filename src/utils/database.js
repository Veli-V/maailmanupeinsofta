const users = [
  { id: 1, name: 'John Doe', email: 'john@example.com' },
  { id: 2, name: 'Jane Smith', email: 'jane@example.com' }
];

const database = {
  getUsers: () => {
    return Promise.resolve(users);
  },

  getUserById: (id) => {
    const user = users.find(u => u.id === parseInt(id));
    return Promise.resolve(user);
  },

  createUser: (userData) => {
    const newUser = {
      id: users.length + 1,
      ...userData
    };
    users.push(newUser);
    return Promise.resolve(newUser);
  },

  updateUser: (id, userData) => {
    const index = users.findIndex(u => u.id === parseInt(id));
    if (index !== -1) {
      users[index] = { ...users[index], ...userData };
      return Promise.resolve(users[index]);
    }
    return Promise.resolve(null);
  },

  deleteUser: (id) => {
    const index = users.findIndex(u => u.id === parseInt(id));
    if (index !== -1) {
      const deletedUser = users.splice(index, 1)[0];
      return Promise.resolve(deletedUser);
    }
    return Promise.resolve(null);
  }
};

module.exports = { database };