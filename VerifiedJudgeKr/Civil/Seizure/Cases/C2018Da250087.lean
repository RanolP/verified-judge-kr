import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2021-11-11 선고 2018다250087 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2021-11-11_2018다250087.md` (sha256 `7a98c18e8e30fd44…`).
문장 대장: `docs/seiz246/ledger/2018다250087.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2018Da250087

namespace I1

/-!
## 쟁점 2018다250087-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s32] 원문: "원고의 소외 1에 대한 집행채권에 1,200만 원의 손해배상채권이 포함되어 이에 상당하는 공탁금으로 우선변제받을 수 있다고 본 원심의 결론은 정당하고"

**미증명** (rule_gap): 영역 밖: 다툰 것은 담보공탁금 회수청구권에 대한 전부명령에서 담보되는 손해배상채권이 공동 공탁자별 집행채권에 얼마씩 드는지와 그 배당 순위다. 규칙에는 집행채권의 확정·배분에 관한 법리가 없다. 우선변제권(priority)을 1,200만 원 부분에 대한 결론에서 가져오면 순환이기도 하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "채권압류 및 전부명령을 신청하여 이를 인용하는 결정이 2016. 5. 10. 확정되었다" -/
  f1 : w.final = some true
  /-- [s12] 원문: "원고의 위 채권압류 및 전부명령에 앞서 소외인 중 소외 1 1인에 대한 집행력 있는 공정증서 정본을 기초로 소외 1의 제3채무자 대한민국에 대한 이 사건 공탁금회수청구권에 대하여 채권압류 및 전부명령을 신청하여 이를 인용하는 결정이 2015. 8. 1. 확정되었다" -/
  f2 : w.rivals = [{ kind := .attachment, lapse := some .transferred }]
  /-- [s11] 원문: "채권압류 및 전부명령을 신청하여" -/
  f3 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.order = some .transfer ∧ Settled w := by
  exact ⟨hf.f3, Or.inl hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    final := some true
    rivals := [{ kind := .attachment, lapse := some .transferred }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2018Da250087
