export default {
  resource: "tradewars",
  path: "/tw",
  map() {
    this.route("play", { path: "/" });
    this.route("stats", { path: "/stats" });
    this.route("guide", { path: "/guide" });
  },
};
