const { createClient } = supabase
const PROJECT_URL = `https://sxguaqjpsuyplpjysgqs.supabase.co`
const PUBLISH_KEY = `sb_publishable_MrcH1sv0YJpaCxoX1r_r8Q__SitcEBZ`
const supabaseClient = createClient(PROJECT_URL, PUBLISH_KEY, {
  auth: { storage: sessionStorage }
}) 