import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2007-11-30 선고 2005다52900 (파산채권확정)

원문: precedent-kr `민사/대법원/대법원_2007-11-30_2005다52900.md` (sha256 `1c19fc99c212c019…`).
문장 대장: `docs/rehab152/ledger/2005다52900.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2005Da52900

namespace I1

/-!
## 쟁점 2005다52900-1 — 검증용(사후 검증)

법원의 결론: 공익채권이다
[s21] 원문: "상대방인 해우의 미지급 매매대금채권이 공익채권이 되었다고 본 다음, 이 미지급 매매대금채권에 관한 한 해우는 공익채권자일 뿐 정리채권자가 아니므로"

**미증명** (no_facts): 관리인이 이행을 선택한 사실은 있으나, 정리절차개시 당시 양쪽이 모두 이행을 완료하지 않았다는 인정사실(openState)이 이 판결문에 없다. "판시 매매계약"이라고만 하고 내용을 적지 않았다. 매매계약상 채무의 대가관계를 말하는 판단 구절도 따로 없다. "미이행 쌍무계약"은 법리 문장과 허가 사항에 관한 일반적 설명에만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "회사정리법 제231조" -/
  f1 : w.act = .cra
  /-- [s21] 원문: "해태유통이 판시 매매계약에 대하여 이행의 선택을 함으로써" -/
  f2 : w.elected = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.reciprocal → w.openState = some .both → Bilateral w := by
  intro h1 h2
  exact ⟨Or.inl h1, by simp [BothOpen, h2], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    elected := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2005Da52900
