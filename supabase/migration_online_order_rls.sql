-- Bazaro: allow guest buyers to submit pending online-payment orders
-- Run in Supabase Dashboard -> SQL Editor -> New query.

alter table orders alter column user_id drop not null;
alter table orders add column if not exists email text;
alter table orders add column if not exists payment_method text default 'online';
alter table orders add column if not exists payment_status text default 'pending';
alter table orders add column if not exists paypal_order_id text;
alter table orders add column if not exists paypal_capture_id text;

drop policy if exists "Users can create their own orders" on orders;
drop policy if exists "Authenticated users can create their own orders" on orders;
drop policy if exists "Guests can create orders" on orders;

create policy "Authenticated users can create their own orders"
  on orders for insert
  to authenticated
  with check (auth.uid() = user_id);

create policy "Guests can create orders"
  on orders for insert
  to anon
  with check (user_id is null);
