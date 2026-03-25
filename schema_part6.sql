-- 1. Create shared_reports table
CREATE TABLE shared_reports (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  report_id UUID REFERENCES reports(id) ON DELETE CASCADE,
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  share_token TEXT UNIQUE NOT NULL,
  recipient_name TEXT,
  recipient_email TEXT,
  expires_at TIMESTAMPTZ DEFAULT timezone('utc'::text, now() + interval '7 days'),
  is_active BOOLEAN DEFAULT true,
  view_count INTEGER DEFAULT 0,
  max_views INTEGER,
  created_at TIMESTAMPTZ DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Enable RLS for shared_reports
ALTER TABLE shared_reports ENABLE ROW LEVEL SECURITY;

-- Shared reports policies
CREATE POLICY "Users can manage their own shared reports" 
ON shared_reports FOR ALL
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);

-- Note: The public view of a shared report is typically enforced by an Edge Function 
-- or a generic Supabase read policy requiring just the token without auth.
CREATE POLICY "Anyone can view an active shared report by token"
ON shared_reports FOR SELECT
USING (is_active = true AND expires_at > timezone('utc'::text, now()) AND (max_views IS NULL OR view_count < max_views));


-- 2. Create usage_tracking table
CREATE TABLE usage_tracking (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  month TEXT NOT NULL, -- Format: 'YYYY-MM'
  reports_simplified INTEGER DEFAULT 0,
  reports_uploaded INTEGER DEFAULT 0,
  shares_created INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT timezone('utc'::text, now()) NOT NULL,
  UNIQUE(user_id, month)
);

ALTER TABLE usage_tracking ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own usage" 
ON usage_tracking FOR SELECT 
USING (auth.uid() = user_id);

CREATE POLICY "Users can update their own usage" 
ON usage_tracking FOR UPDATE 
USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own usage" 
ON usage_tracking FOR INSERT 
WITH CHECK (auth.uid() = user_id);


-- 3. Create notifications table
CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  type TEXT NOT NULL,
  title TEXT NOT NULL,
  message TEXT NOT NULL,
  link TEXT,
  is_read BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT timezone('utc'::text, now()) NOT NULL
);

ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own notifications" 
ON notifications FOR SELECT 
USING (auth.uid() = user_id);

CREATE POLICY "Users can update their own notifications" 
ON notifications FOR UPDATE 
USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own notifications" 
ON notifications FOR DELETE 
USING (auth.uid() = user_id);

-- Notify users on insert (helps with Realtime if standard replication is too broad)
ALTER PUBLICATION supabase_realtime ADD TABLE notifications;
