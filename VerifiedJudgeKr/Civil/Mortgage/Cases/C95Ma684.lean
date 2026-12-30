import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1995-09-18 선고 95마684 (임의경매취소결정)

원문: precedent-kr `민사/대법원/대법원_1995-09-18_95마684.md` (sha256 `811e4734733fd27e…`).
문장 대장: `docs/mort360/ledger/95마684.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C95Ma684

namespace I1

/-!
## 쟁점 95마684-1 — hold-out(사후 검증)

법원의 결론: 전세권 자체에는 저당권을 실행할 수 없다
[s8] 원문: "이 사건 전세권 자체에 대하여 경매신청을 한 재항고인의 이 사건 경매신청을 받아들이지 아니한 원심은 정당하고"

이 판결이 스스로 세운 법리로 증명함: jeonse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "전세권은 그 존속기간인 1993.4.26.이 경과됨에 따라" -/
  f1 : w.jeonseExpired = some true

theorem holding (w : World) (hf : Findings w) : JeonseLienEnded w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jeonseExpired := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C95Ma684
