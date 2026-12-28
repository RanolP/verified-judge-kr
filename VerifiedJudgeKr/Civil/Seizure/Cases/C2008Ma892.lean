import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2008-09-03 선고 2008마892 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2008-09-03_2008마892.md` (sha256 `22ff414da2a0bee9…`).
문장 대장: `docs/seiz246/ledger/2008마892.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2008Ma892

namespace I1

/-!
## 쟁점 2008마892-1 — 검증용(사후 검증)

법원의 결론: 적법한 항고사유다
[s9] 원문: "집행법원으로서는 재항고인의 이의신청을 받아들여 사법보좌관의 채권압류 및 전부명령 결정을 취소하고 채권압류 및 전부명령 신청을 기각하였어야 한다"

**미증명** (vocab_gap): 법원이 본 사유는 전부명령 신청 전에 이미 집행권원에 기한 강제집행이 정지되어 있었다는 집행개시 요건의 흠이다. Ground.stayDocument는 전부명령 뒤에 서류를 제출한 경우이고, 신청 당시 이미 집행이 정지된 경우를 말하는 Ground 값이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "상대방은 2007. 7. 2. 같은 지원에 위 제1심판결정본에 의하여 재항고인이 대한민국에 대하여 가지는 위 25,000,000원의 공탁금회수청구채권에 대한 압류 및 전부명령을 신청하였고" -/
  f1 : w.filed = some 20070702
  /-- [s8] 원문: "2007. 7. 3. 같은 지원 2007타채1722호로 사법보좌관의 채권압류 및 전부명령이 발령된 사실" -/
  f2 : w.ordered = some 20070703
  /-- [s8] 원문: "재항고인이 위 인가결정에 대하여 항고하였으나 원심법원은 항고를 기각한 사실" -/
  f3 : w.final = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20070702
    ordered := some 20070703
    final := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2008Ma892
