begin;

alter table public.account_preferences
  drop constraint account_preferences_valid_value,
  add constraint account_preferences_valid_value check (
    case preference_key
      when 'print_destination' then value in ('"local"'::jsonb, '"lan"'::jsonb)
      when 'interface_theme' then value in ('"light"'::jsonb, '"dark"'::jsonb)
      else false
    end
  );

commit;
