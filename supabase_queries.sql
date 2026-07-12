-- ===== 1. ASSETS TABLE =====
CREATE TABLE assets (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  location TEXT NOT NULL,
  created_by UUID,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

ALTER TABLE assets ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone logged in can read assets"
  ON assets FOR SELECT
  USING (auth.role() = 'authenticated');

CREATE POLICY "Admin can insert assets"
  ON assets FOR INSERT
  WITH CHECK (
    (SELECT email FROM auth.users WHERE id = auth.uid()) = 'adminmustafa@gmail.com'
  );

CREATE POLICY "Admin can update assets"
  ON assets FOR UPDATE
  WITH CHECK (
    (SELECT email FROM auth.users WHERE id = auth.uid()) = 'adminmustafa@gmail.com'
  );

CREATE POLICY "Admin can delete assets"
  ON assets FOR DELETE
  USING (
    (SELECT email FROM auth.users WHERE id = auth.uid()) = 'adminmustafa@gmail.com'
  );

-- ===== 2. COMPLAINTS TABLE =====
-- created_by stores the email of the user who submitted the complaint
-- assigned_to stores the email of the technician assigned (empty = unassigned)
CREATE TABLE complaints (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  asset_id UUID,
  asset_name TEXT NOT NULL,
  description TEXT NOT NULL,
  assigned_to TEXT NOT NULL DEFAULT '',
  assigned_tech_name TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'Working',
  created_by TEXT NOT NULL DEFAULT 'anonymous',
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL,
  resolved_at TIMESTAMPTZ
);

ALTER TABLE complaints ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone logged in can read complaints"
  ON complaints FOR SELECT
  USING (auth.role() = 'authenticated');

CREATE POLICY "Users can insert complaints"
  ON complaints FOR INSERT
  WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "Technicians can update complaints"
  ON complaints FOR UPDATE
  USING (auth.role() = 'authenticated')
  WITH CHECK (auth.role() = 'authenticated');

-- ===== 3. TECHNICIANS TABLE =====
-- category stores which asset category the technician handles
CREATE TABLE technicians (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  full_name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  category TEXT NOT NULL DEFAULT 'Electricity',
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

ALTER TABLE technicians ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone logged in can read technicians"
  ON technicians FOR SELECT
  USING (auth.role() = 'authenticated');

CREATE POLICY "Admin can insert technicians"
  ON technicians FOR INSERT
  WITH CHECK (
    (SELECT email FROM auth.users WHERE id = auth.uid()) = 'adminmustafa@gmail.com'
  );

-- ===== 4. MAINTENANCE LOGS TABLE =====
CREATE TABLE maintenance_logs (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  technician_email TEXT NOT NULL,
  technician_name TEXT NOT NULL,
  asset_name TEXT NOT NULL,
  changes_made TEXT NOT NULL,
  parts_used TEXT,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT now() NOT NULL
);

ALTER TABLE maintenance_logs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone logged in can read maintenance_logs"
  ON maintenance_logs FOR SELECT
  USING (auth.role() = 'authenticated');

CREATE POLICY "Technician can insert maintenance_logs"
  ON maintenance_logs FOR INSERT
  USING (auth.role() = 'authenticated');
