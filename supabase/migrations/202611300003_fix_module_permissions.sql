begin;
-- O SELECT FOR SHARE exige UPDATE na tabela. A função valida a coordenação
-- e executa a transação com os privilégios do proprietário.
alter function public.create_module_with_subjects(uuid,integer,text,uuid[])
  security definer;
alter function public.create_module_with_subjects(uuid,integer,text,uuid[])
  set search_path = '';
revoke all on function public.create_module_with_subjects(uuid,integer,text,uuid[])
  from public, anon;
grant execute on function public.create_module_with_subjects(uuid,integer,text,uuid[])
  to authenticated;
commit;
