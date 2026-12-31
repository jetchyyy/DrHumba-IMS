-- Time & Attendance pricing tiers, stored with the other add-ons so platform
-- admins can edit them. A row is a tier when included_staff is set.
-- Additive and re-runnable. Deploy the matching frontend first: the older
-- landing page would list these rows as ordinary add-ons.
ALTER TABLE public.subscription_addons
    ADD COLUMN IF NOT EXISTS included_staff INTEGER CHECK (included_staff > 0),
    ADD COLUMN IF NOT EXISTS extra_staff_price NUMERIC CHECK (extra_staff_price >= 0);

INSERT INTO public.subscription_addons
    (id, name, description, monthly_price, unit_label, sort_order, included_staff, extra_staff_price)
VALUES
('workforce_15', 'Team 15', 'For a single shop or a small crew.', 499, 'per month', 10, 15, 39),
('workforce_40', 'Team 40', 'For busy stores running several shifts.', 999, 'per month', 11, 40, 29),
('workforce_100', 'Team 100', 'For larger teams across branches.', 1999, 'per month', 12, 100, 19)
ON CONFLICT (id) DO NOTHING;
