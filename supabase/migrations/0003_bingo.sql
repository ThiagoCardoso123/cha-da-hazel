-- =====================================================================
-- Chá da Hazel — Hora do bingo
-- Rode depois de 0002. Os pais sorteiam palavras pelo painel e a TV
-- mostra a palavra da vez e as que já saíram. Convidados não leem nada
-- daqui: jogam com as cartelas de papel.
-- =====================================================================

alter table public.event drop constraint event_tv_mode_check;
alter table public.event add constraint event_tv_mode_check
  check (tv_mode in ('garden', 'album', 'bingo', 'quiz', 'guesses', 'closing'));

create table public.bingo_words (
  id   int generated always as identity primary key,
  word text not null unique check (char_length(word) between 1 and 40)
);

-- Uma linha por palavra já sorteada; `seq` guarda a ordem do sorteio.
create table public.bingo_draws (
  word_id  int primary key references public.bingo_words (id) on delete cascade,
  seq      bigint generated always as identity,
  drawn_at timestamptz not null default now()
);

insert into public.bingo_words (word) values
  ('Banheira'), ('Chuquinha'), ('Fralda'), ('Pomada'), ('Lenço'), ('Leite'), ('Babador'), ('Pente'),
  ('Choro'), ('Carrinho'), ('Toalha'), ('Pano de boca'), ('Papai'), ('Mamãe'), ('Bebê'), ('Móbile'),
  ('Naninha'), ('Talco'), ('Titio'), ('Titia'), ('Vovó'), ('Vovô'), ('Babá'), ('Manta'), ('Mijão'),
  ('Macacão'), ('Sapatinho'), ('Pelúcia'), ('Body'), ('Meia'), ('Pijama'), ('Papinha'), ('Sabonete'),
  ('Trocador'), ('Travesseiro'), ('Cotonete'), ('Chupeta'), ('Cobertor'), ('Brinquedo'), ('Padrinho'),
  ('Madrinha'), ('Almofada'), ('Gravidez'), ('Chocalho'), ('Touca'), ('Shampoo'), ('Pediatra'),
  ('Mamadeira'), ('Família'), ('Farmacinha'), ('Andador'), ('Mordedor'), ('Bebê conforto'), ('Berço');

alter table public.bingo_words enable row level security;
alter table public.bingo_draws enable row level security;
revoke all on public.bingo_words, public.bingo_draws from anon, authenticated, public;
grant select on public.bingo_words, public.bingo_draws to authenticated;

create policy bingo_words_read on public.bingo_words for select to authenticated
  using (public.is_admin() or public.is_tv());
create policy bingo_draws_read on public.bingo_draws for select to authenticated
  using (public.is_admin() or public.is_tv());

-- Sorteia uma palavra que ainda não saiu. O sorteio acontece no servidor,
-- então dois celulares tocando juntos nunca repetem nem pulam palavra.
create function public.admin_bingo_draw() returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  v_id   int;
  v_word text;
begin
  if not public.is_admin() then return jsonb_build_object('ok', false, 'error', 'forbidden'); end if;
  perform 1 from public.event where id = 1 for update;   -- um sorteio por vez

  select w.id, w.word into v_id, v_word
    from public.bingo_words w
   where not exists (select 1 from public.bingo_draws d where d.word_id = w.id)
   order by random() limit 1;
  if v_id is null then return jsonb_build_object('ok', false, 'error', 'bingo_done'); end if;

  insert into public.bingo_draws (word_id) values (v_id);
  perform public.bump_content();
  return jsonb_build_object('ok', true, 'word', v_word,
    'remaining', (select count(*) from public.bingo_words) - (select count(*) from public.bingo_draws));
end $$;

-- Desfaz o último sorteio (toque sem querer): a palavra volta para o saco.
create function public.admin_bingo_undo() returns jsonb
language plpgsql security definer set search_path = '' as $$
begin
  if not public.is_admin() then return jsonb_build_object('ok', false, 'error', 'forbidden'); end if;
  perform 1 from public.event where id = 1 for update;
  delete from public.bingo_draws where seq = (select max(seq) from public.bingo_draws);
  perform public.bump_content();
  return jsonb_build_object('ok', true);
end $$;

create function public.admin_bingo_reset() returns jsonb
language plpgsql security definer set search_path = '' as $$
begin
  if not public.is_admin() then return jsonb_build_object('ok', false, 'error', 'forbidden'); end if;
  perform 1 from public.event where id = 1 for update;
  delete from public.bingo_draws where true;
  perform public.bump_content();
  return jsonb_build_object('ok', true);
end $$;

revoke execute on function public.admin_bingo_draw(), public.admin_bingo_undo(), public.admin_bingo_reset() from public, anon;
grant execute on function public.admin_bingo_draw(), public.admin_bingo_undo(), public.admin_bingo_reset() to authenticated;
