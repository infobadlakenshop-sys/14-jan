/*
  # Add RLS Policies for facebook_config

  1. Security Changes
    - Add explicit deny policies for public access
    - Only service_role can access this table
    - Prevents any authenticated or anonymous users from accessing sensitive config data
  
  2. Important Notes
    - facebook_config contains sensitive API tokens and credentials
    - These policies ensure the table is completely locked down
    - Access is only possible through edge functions using service role
*/

-- Deny all public access explicitly
CREATE POLICY "Deny all public SELECT access"
  ON facebook_config
  FOR SELECT
  TO authenticated, anon
  USING (false);

CREATE POLICY "Deny all public INSERT access"
  ON facebook_config
  FOR INSERT
  TO authenticated, anon
  WITH CHECK (false);

CREATE POLICY "Deny all public UPDATE access"
  ON facebook_config
  FOR UPDATE
  TO authenticated, anon
  USING (false)
  WITH CHECK (false);

CREATE POLICY "Deny all public DELETE access"
  ON facebook_config
  FOR DELETE
  TO authenticated, anon
  USING (false);