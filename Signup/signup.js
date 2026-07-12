import {createClient } from 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm'

const supabaseClient = createClient(
  'https://sxguaqjpsuyplpjysgqs.supabase.co',
  'sb_publishable_MrcH1sv0YJpaCxoX1r_r8Q__SitcEBZ'
)

document.getElementById('signupForm').addEventListener('submit', async (e) => {
  e.preventDefault()

  const fullName = document.getElementById('fullName').value.trim()
  const email = document.getElementById('email').value.trim()
  const password = document.getElementById('password').value

  if (!fullName || !email || !password) {
    alert('Please fill all the input fields')
    return
  }

  const submitBtn = e.target.querySelector('button[type="submit"]')
  submitBtn.disabled = true
  submitBtn.textContent = 'Creating account...'

  try {
    const { data, error } = await supabaseClient.auth.signUp({
      email,
      password,
      options: { data: { full_name: fullName } }
    })

    if (error) throw error

    if (data?.user) {
      const { error: profileError } = await supabaseClient
        .from('profile')
        .insert({
          id: data.user.id,
          full_name: fullName,
          email: email,
          role: 'user',
          created_at: new Date().toISOString()
        })

      if (profileError) throw profileError
    }

    alert('Account created')
    window.location.href = '../Login/login.html'

  } catch (err) {
    alert(err.message)
    submitBtn.disabled = false
    submitBtn.textContent = 'Create Account'
  }
})
