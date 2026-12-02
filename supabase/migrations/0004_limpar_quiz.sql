-- =====================================================================
-- Chá da Hazel — limpar o histórico do quiz
-- Rode depois de 0003. Apaga todas as rodadas já realizadas (com seus
-- votos e resultados) para o quiz recomeçar do zero. As perguntas ficam.
-- =====================================================================

create function public.admin_quiz_reset() returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  v_rounds int;
begin
  if not public.is_admin() then return jsonb_build_object('ok', false, 'error', 'forbidden'); end if;
  perform 1 from public.event where id = 1 for update;
  update public.event set current_round_id = null where id = 1;   -- tira da tela a rodada atual
  select count(*) into v_rounds from public.quiz_rounds;
  delete from public.quiz_rounds where true;                       -- votos e gabaritos saem em cascata
  return jsonb_build_object('ok', true, 'rounds', v_rounds);
end $$;

revoke execute on function public.admin_quiz_reset() from public, anon;
grant execute on function public.admin_quiz_reset() to authenticated;
