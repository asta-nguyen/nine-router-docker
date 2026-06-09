module.exports = {
  apps: [
    {
      name: "9router",
      script: "./start-9router.sh",
      interpreter: "bash",
      cwd: "/9router",
      autorestart: true,
      max_restarts: 10,
      restart_delay: 5000,
      kill_timeout: 10000,
      env: {
        NODE_ENV: "production",
      },
    },
  ],
};
