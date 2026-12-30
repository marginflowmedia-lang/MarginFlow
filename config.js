// Public browser configuration only. Never place a Supabase service_role key here.
window.marginflowSupabase = {
  url: "",
  anonKey: "",
  get configured(){ return Boolean(this.url && this.anonKey); }
};
