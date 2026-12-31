import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2008-12-12 선고 2008마1774 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_2008-12-12_2008마1774.md` (sha256 `0b73d720cee1b42c…`).
문장 대장: `docs/seiz246/ledger/2008마1774.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2008Ma1774

namespace I1

/-!
## 쟁점 2008마1774-1 — 보정용

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s20] 원문: "압류명령의 취소 신청으로 보고 채권자와 채무자의 생활형편, 그 밖의 사정을 고려하여 압류명령의 전부 또는 일부의 취소 여부를 판단하였어야 함에도"

**미증명** (rule_gap): 중심 쟁점은 채무자의 이의신청서를 제246조 제2항의 압류명령 취소 신청으로 보아 판단해야 하는지다. 법리(s14)는 압류명령의 취소를 구하는 내용의 서면이고 특별한 사정이 없을 것을 요건으로 한다. 판결문이 적은 서면의 내용은 "정상을 참작하여 선처를 바란다"는 것이고, 이것이 취소를 구하는 내용이라는 것은 법원의 평가(s20)여서 전제로 받으면 결론의 반복이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "재항고인이 제3채무자들에 대하여 보유하는 이 사건 예금채권" -/
  f1 : w.kind = some .deposit
  /-- [s16] 원문: "집행법원은 2008. 9. 3. 이를 받아들여 이 사건 채권압류 및 추심명령을 발령한 사실" -/
  f2 : w.ordered = some 20080903
  /-- [s16] 원문: "이 사건 채권압류 및 추심명령을 발령한 사실" -/
  f3 : w.order = some .collect

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.kind = some .deposit ∧ FiledBefore w 20110706 := by
  exact ⟨hf.f1, Or.inr (Or.inl ⟨_, hf.f2, by decide⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .deposit
    ordered := some 20080903
    order := some .collect }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2008Ma1774
