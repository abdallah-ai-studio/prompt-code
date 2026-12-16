migrate(
  (app) => {
    try {
      app.findCollectionByNameOrId("prompts");
      return;
    } catch (_) {}

    const collection = new Collection({
      name: "prompts",
      type: "base",
      fields: [
        {
          name: "prompt",
          type: "text",
          required: false,
        },
        {
          name: "contact",
          type: "text",
          required: true,
        },
      ],
    });

    app.save(collection);
  },
  (app) => {
    try {
      const collection = app.findCollectionByNameOrId("prompts");
      app.delete(collection);
    } catch (_) {}
  }
);
