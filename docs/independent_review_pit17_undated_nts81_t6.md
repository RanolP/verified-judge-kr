# pit17 날짜 없는 전입 · nts81 T6 고침 독립 검토 (2026-12-25, ct_93588933)

비교 기준은 병합 커밋 `98e4eb97`(`513b3850` 병합, 충돌 없음). 규칙·대장은 고치지 않았다. **에이전트 검토이고 사람 검토가 아니다.**

## 결과: 틀림 0

| 항목 | 판정 |
|---|---|
| 1. pit17 `OutsideTreasuryRule` — 날짜만, 귀속연도만, 둘 다 없음, 1990. 12. 31./1991. 1. 1. | **맞음** |
| 1. 같은 것 — 날짜와 귀속연도가 어긋남 | **애매**(모순된 입력. 이번 변경 전부터) |
| 2. nts81 T6 — 2017. 2. 7. 경계, 2019. 1. 1. 법 이관, 2025. 1. 1. 개정 | **맞음** |
| 2. 같은 것 — 처분일을 경계 기준으로 씀, 사유를 들지 않은 사건 | **애매** |

## 1. pit17

법: 법률 제4281호 부칙 제6조 ①("이 법 시행후 최초로 자본 또는 출자에의 전입을 결정함으로써 발생하는 것부터")에 따라
초과배정 의제배당은 1991. 1. 1. 이후 전입 결정분이다.

| 입력(초과배정, 자본준비금, 사유가 전입) | 결과 |
|---|---|
| 날짜 1990. 12. 31. | '제외' 선다 |
| 날짜 1991. 1. 1. (`bonusBefore1991`이 참이어도) | '제외' 안 선다, 의제배당 선다 |
| 귀속연도 1990 / 1991 | 위와 같다 |
| 둘 다 없음, 판단 참 | '제외' 선다. 시기를 몰라 `Since`가 없으므로 제5호 의제배당은 이 길로 서지 않는다 |
| 둘 다 없음, 판단 거짓 | '제외' 안 선다 |
| 날짜 1990. 12. 31. + 귀속 1991 (`clash1`), 날짜 1991. 1. 1. + 귀속 1990 (`clash2`) | '제외'와 의제배당이 **함께** 선다 |

어긋남은 `Before`·`Since`가 날짜와 귀속연도를 "또는"으로 읽는 데서 난다. 전입 결정일과 귀속연도가 다른 실제 사건은
생각하기 어려워 반대 결론의 반례로 세지 않는다. 막으려면 `date`가 있으면 `incomeYear`를 보지 않게 하는 방법이 있으나
`Before`를 쓰는 모든 규칙과 증명에 걸리고, 내려갈 증명 수는 시험하지 않았다.

## 2. nts81 T6 (`f321303d`, 이 브랜치에 없어 저장소 밖 임시 폴더에 꺼내 `Audit.Cases`를 빌드해 시험했다: 통과)

| 원문 | 확인 |
|---|---|
| 영 제63조의14 ② 3호 단서, 제27833호(`542dcb93a7e`) | 부칙 제1조: 공포일(2017. 2. 7.) 시행. 이 단서의 적용례 없음(제4조는 ① 3호) |
| 법 제81조의15 ① 3호 단서, 제16097호(`84ed12548e3`) | 2019. 1. 1. 시행, 같은 문언. 영의 ②는 제29534호(2019. 2. 12.)에서 삭제 |
| 같은 호 가목, 제20611호(`d287bbb2b8d`) | 2025. 1. 1. 시행, 가목은 같은 내용. 부칙 제9조: 시행 이후 납부고지분 |

시험: 2017. 2. 6.에는 '사유 있음' 판단이 있어도 하자가 선다(`eve`). 2. 7.에는 판단이 참이면 하자 없음(`day_held`), 거짓이면
하자(`day_not`)라서 판단 없이는 어느 쪽도 일반 증명되지 않는다. 2019·2025년 같음. 단서는 3호(세액 기준)에만 있으므로
업무감사·과세자료 통지는 그대로 하자(`other`) — 조문과 맞다.

애매한 점:

- 2017년 영에는 적용례가 없는데 규칙은 처분일로 가른다. 2. 7. 직전에 통지를 했어야 하는데 처분만 2. 7. 뒤인 경우 어느
  판을 볼지는 원문만으로 정하지 못했다.
- `noticeRaised`가 비면 2017. 2. 7. 뒤에도 소명안내를 묻지 않고 하자가 선다(`silent`). "과세관청이 든 사유만 본다"는 기존
  설계와는 맞지만, 단서는 통지 대상 자체를 좁히는 문언이라 커밋 제목의 "미정"은 사유를 든 사건에만 해당한다.

범위 밖에서 본 것(틀림에 세지 않음): 2025년 개정은 같은 호에 나목(기한후신고대로 결정하는 경우)을 더했다. `NoticeTarget`·
`NoticeExcuse`에 이 사실을 적을 곳이 없다.

## 재현

pit17: `lake build VerifiedJudgeKr.PIT.Dividend.Rules` 뒤 `lake env lean <파일>` (exit 0).

```lean
import VerifiedJudgeKr.PIT.Dividend.Rules
open VJK VJK.PIT.Dividend

/-- 자기주식 초과배정, 자본준비금. 날짜·귀속연도·판단만 바꾼다. -/
def w (date : Option Date) (year : Option Nat) (b : Prop) : World :=
  { World.base with date := date, incomeYear := year, holder := true, treasuryHeld := true, overProRata := true,
                    event := some .capitalization, source := some .capitalReserve, bonusSource := some .capitalReserve,
                    bonusBefore1991 := b }

theorem exc (v : World) (hs : v.bonusSource = some .capitalReserve) (h : OutsideTreasuryRule v) : BonusExcluded v :=
  Or.inl ⟨hs, h⟩
theorem notExc (dt : Option Date) (yr : Option Nat) (b : Prop)
    (h1 : ¬ Before (w dt yr b) 19910101) (h2 : ¬ ((dt = none ∧ yr = none) ∧ b)) : ¬ BonusExcluded (w dt yr b) := by
  rintro (⟨_, h | ⟨h | h, hb⟩ | h⟩ | ⟨h, _⟩ | ⟨h, _⟩)
  · exact h1 h
  · exact h rfl
  · exact h2 ⟨h, hb⟩
  · exact h ⟨rfl, Or.inr rfl⟩
  · rcases h with h | ⟨h, _⟩ <;> simp [w] at h
  · simp [w] at h
theorem deemed (v : World) (h1 : v.holder = true) (h2 : v.event = some .capitalization) (h3 : v.treasuryHeld = true)
    (h4 : v.source = some .capitalReserve) (h5 : v.overProRata = true) (h6 : Since v 19910101) : DeemedDividend v :=
  .treasury .capitalReserve h1 h2 h3 h4 (Or.inl rfl) (Or.inr h5) h6

-- 1990. 12. 31. 날짜만: 제외, 판단은 무관
example : BonusExcluded (w (some 19901231) none False) := exc _ rfl (Or.inl (Or.inl ⟨_, rfl, by decide⟩))
-- 1991. 1. 1. 날짜만: 판단이 참이어도 제외가 아니고 의제배당이다
example : ¬ BonusExcluded (w (some 19910101) none True) :=
  notExc _ _ _ (by
    rintro (⟨x, hx, h⟩ | ⟨y, hy, _⟩)
    · cases hx; exact absurd h (by decide)
    · cases hy)
    (by rintro ⟨⟨h, _⟩, _⟩; cases h)
example : DeemedDividend (w (some 19910101) none True) :=
  deemed _ rfl rfl rfl rfl rfl (Or.inl ⟨_, rfl, by decide⟩)
-- 귀속연도만: 1990 제외, 1991 제외 아님 + 의제배당
example : BonusExcluded (w none (some 1990) False) := exc _ rfl (Or.inl (Or.inr ⟨_, rfl, by decide⟩))
example : ¬ BonusExcluded (w none (some 1991) True) :=
  notExc _ _ _ (by
    rintro (⟨x, hx, _⟩ | ⟨y, hy, h⟩)
    · cases hx
    · cases hy; exact absurd h (by decide))
    (by rintro ⟨⟨_, h⟩, _⟩; cases h)
example : DeemedDividend (w none (some 1991) True) :=
  deemed _ rfl rfl rfl rfl rfl (Or.inr ⟨_, rfl, by decide⟩)
-- 둘 다 없음: 판단을 따른다. 판단이 없으면(False 세계) 제외가 아니고, 의제배당(treasury)도 시기를 몰라 서지 않는다
example : BonusExcluded (w none none True) := exc _ rfl (Or.inr (Or.inl ⟨Or.inr ⟨rfl, rfl⟩, trivial⟩))
example : ¬ BonusExcluded (w none none False) :=
  notExc _ _ _ (by
    rintro (⟨x, hx, _⟩ | ⟨y, hy, _⟩)
    · cases hx
    · cases hy) (fun h => h.2)
example : ¬ Since (w none none True) 19910101 := by
  rintro (⟨x, hx, _⟩ | ⟨y, hy, _⟩)
  · cases hx
  · cases hy
-- 어긋남: 날짜 1990. 12. 31. + 귀속 1991, 날짜 1991. 1. 1. + 귀속 1990. 두 쪽이 함께 선다
theorem clash1 : BonusExcluded (w (some 19901231) (some 1991) False) ∧ DeemedDividend (w (some 19901231) (some 1991) False) :=
  ⟨exc _ rfl (Or.inl (Or.inl ⟨_, rfl, by decide⟩)), deemed _ rfl rfl rfl rfl rfl (Or.inr ⟨_, rfl, by decide⟩)⟩
theorem clash2 : BonusExcluded (w (some 19910101) (some 1990) False) ∧ DeemedDividend (w (some 19910101) (some 1990) False) :=
  ⟨exc _ rfl (Or.inl (Or.inr ⟨_, rfl, by decide⟩)), deemed _ rfl rfl rfl rfl rfl (Or.inl ⟨_, rfl, by decide⟩)⟩
#print axioms notExc
#print axioms clash1
#print axioms clash2
```

nts81: `git archive f321303d4b58648591da255db8fd9d837d7f96cc`를 푼 폴더에서 `lake build VerifiedJudgeKr.NTS.Audit.Cases` 뒤
`lake env lean <파일>` (exit 0).

```lean
import VerifiedJudgeKr.NTS.Audit.Rules
open VJK VJK.NTS81

/-- 감사원 지시 사유를 들어 과세예고통지를 생략한 세액 기준 처분. `held`는 법원의 '통지 생략 사유 있음' 판단. -/
def w (d : Date) (held : Prop) : World :=
  { World.base with disposition := .assessment, dispDate := some d, noticeAmount := some 5000000,
                    noPreNotice := true, noticeRaised := some [.auditBoardDirective],
                    noticeHeld := fun _ => held }

theorem target (d : Date) (p : Prop) (h : 20150203 ≤ d) : NoticeTarget (w d p) :=
  ⟨rfl, Or.inl ⟨5000000, d, rfl, rfl, Nat.le_trans (by decide) h,
    by unfold noticeThreshold; rw [if_pos h]; decide⟩⟩
theorem review (d : Date) (p : Prop) (h : 20000101 ≤ d) : ReviewInForce (w d p) := Or.inl ⟨d, rfl, h⟩

-- 2017. 2. 6.: '소명안내로 제외' 판단이 있어도 감사원 지시는 사유가 아니라 하자가 선다
theorem eve : NoticeDefect (w 20170206 True) := by
  refine ⟨review _ _ (by decide), rfl, target _ _ (by decide), fun g hg => ?_⟩
  simp [w] at hg; subst hg
  rintro ⟨⟨d, hd, hl⟩, _⟩; cases hd; exact absurd hl (by decide)
-- 2017. 2. 7.: 판단이 있으면 하자 없음, 판단이 거짓인 세계에서는 하자
theorem day_held : ¬ NoticeDefect (w 20170207 True) := by
  rintro ⟨_, _, _, h⟩
  exact h .auditBoardDirective (by simp [w]) ⟨⟨_, rfl, by decide⟩, by simp [w, World.base], trivial⟩
theorem day_not : NoticeDefect (w 20170207 False) := by
  refine ⟨review _ _ (by decide), rfl, target _ _ (by decide), fun g hg => ?_⟩
  simp [w] at hg; subst hg
  rintro ⟨_, _, h⟩; exact h
-- 2019. 1. 1., 2025. 1. 1.: 같은 문언이 법에 있으므로 같은 결과
theorem y2019 : ¬ NoticeDefect (w 20190101 True) := by
  rintro ⟨_, _, _, h⟩
  exact h .auditBoardDirective (by simp [w]) ⟨⟨_, rfl, by decide⟩, by simp [w, World.base], trivial⟩
theorem y2025 : ¬ NoticeDefect (w 20250101 True) := by
  rintro ⟨_, _, _, h⟩
  exact h .auditBoardDirective (by simp [w]) ⟨⟨_, rfl, by decide⟩, by simp [w, World.base], trivial⟩
-- 업무감사·과세자료 통지(1·2호)는 단서 밖: 판단이 있어도 하자
theorem other : NoticeDefect { w 20170207 True with otherNoticeTarget := True } := by
  refine ⟨Or.inl ⟨_, rfl, by decide⟩, rfl, ⟨rfl, Or.inr trivial⟩, fun g hg => ?_⟩
  simp [w] at hg; subst hg
  rintro ⟨_, h, _⟩; exact h trivial
-- 사유를 들지 않은 세계: 2017. 2. 7. 뒤에도, 소명안내 여부를 묻지 않고 하자가 선다
theorem silent : NoticeDefect { w 20170207 False with noticeRaised := none } :=
  ⟨Or.inl ⟨_, rfl, by decide⟩, rfl, (target 20170207 False (by decide)), fun g hg => by simp at hg⟩
#print axioms eve
#print axioms day_held
#print axioms day_not
#print axioms y2019
#print axioms y2025
#print axioms other
#print axioms silent
```

## 못 본 것

- pit17 사건 파일 빌드와 증명 수(이번 변경이 사건에 미치는 영향), `build.py` 재생성 대조.
- 2015두52326·2016두49228 원문 재확인, 2017~2018년 과세전적부심사 사무처리규정.
- 법 제81조의15의 2019~2025년 사이 모든 판을 줄 단위로 대조하지는 않았다(단서 문언이 있는 줄이 바뀐 판만 뽑았다).
