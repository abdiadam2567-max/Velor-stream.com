// VELORA STREAM - SUPABASE CONNECTION CONFIGURATION
const SUPABASE_URL = 'https://cqvebgmfmehafgayamum.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNxdmViZ21mbWVoYWZnYXlhbXVtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTYxMTU0MDcsImV4cCI6MjExMTY5MTQwN30.OMe2oxy0j7Z7u5Idj9C1D5Ql72D4IFsvlOhR81q3jyk';

if (window.supabase) {
    window.supabaseClient = window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
}
