import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1984-02-14 선고 83다카2131 (가옥명도)

원문: precedent-kr `민사/대법원/대법원_1984-02-14_83다카2131.md` (sha256 `6b6a7b81b37b7289…`).
문장 대장: `docs/lease3/ledger/83다카2131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C83DaKa2131

namespace I1

/-!
## 쟁점 83다카2131-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s25] 원문: "위 피고들은 망 김 학근의 소송수계인인 원고들에 대하여 임대차의 효력으로써 대항할 수 없음이"

**미증명** (rule_gap): 법원은 법률 제3379호 부칙 제2항 단서(법 시행 전에 물권을 취득한 제3자에게는 제3조의 효력이 없다)를 적용하고, 법 시행 전인 1980. 8. 19. 가등기를 마치고 시행 후 본등기를 한 사람을 시행 전 물권취득자와 같이 보아 대항력을 부정했다. 규칙에는 이 부칙 단서도, 가등기의 순위보전 효력도 없다. 가등기일을 옮길 필드도 없다. 오히려 판결문은 임차인의 입주·전입신고가 가등기보다 앞섰다고 하므로(날짜는 없다) 규칙의 본문 요건만으로는 부정 결론이 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "위 건물의 당시 소유자와 채권적 전세계약을 체결하고" -/
  f1 : w.leased = true
  /-- [s23] 원문: "위 건물의 당시 소유자와 채권적 전세계약을 체결하고" -/
  f2 : w.lessor = .owner
  /-- [s23] 원문: "1981.12.15 위 가등기에 기한 본등기를 마친 사실" -/
  f3 : w.rival = .transferee
  /-- [s23] 원문: "1981.12.15 위 가등기에 기한 본등기를 마친 사실" -/
  f4 : w.rivalDate = some 19811215

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rivalDate := some 19811215 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C83DaKa2131
