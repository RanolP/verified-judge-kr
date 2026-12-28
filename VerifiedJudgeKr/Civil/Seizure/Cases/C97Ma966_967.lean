import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1998-03-16 선고 97마966_967 (채권압류및추심)

원문: precedent-kr `민사/대법원/대법원_1998-03-16_97마966_967.md` (sha256 `ee33154f6bc2ee4f…`).
문장 대장: `docs/seiz246/ledger/97마966_967.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C97Ma966_967

namespace I1

/-!
## 쟁점 97마966_967-1 — 검증용(사후 검증)

법원의 결론: 압류금지채권이 아니다
[s10] 원문: "이 사건 예금채권이 압류금지채권이라는 재항고인의 위 주장을 배척한 원심의 조처는 위에 밝힌 법리에 따른 것으로서 정당하고"

**미증명** (rule_gap): 순환: 예금채권이 학교법인의 기본재산이어서 압류가 금지되는가가 다툼의 핵심이다. 기본재산이 아니라는 값을 전제로 받으면 다툰 점의 결론을 받는 것이 된다. 법원의 다른 이유(사립학교법 제29조 등은 내부관계를 규율하는 단속규정이라 교비회계 예금의 압류를 막지 않는다)는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "재항고인이 주식회사 충북은행 서원대학교 출장소에 가지고 있는 보통예금채권" -/
  f1 : w.kind = some .deposit
  /-- [s6] 원문: "1997. 1. 31. 위 법원에 재항고인이 주식회사 충북은행 서원대학교 출장소에 가지고 있는 보통예금채권에 관하여 채권압류 및 추심명령을 신청하여" -/
  f2 : w.filed = some 19970131
  /-- [s6] 원문: "위 법원이 1997. 2. 1. 자 97타기307, 308호로 위 예금채권에 대한 채권압류 및 추심명령을 발한 사실" -/
  f3 : w.ordered = some 19970201
  /-- [s6] 원문: "위 예금채권에 대한 채권압류 및 추심명령을 발한 사실" -/
  f4 : w.order = some .collect

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.basicProperty ≠ some true → NotExempt w := by
  intro h
  exact .depositOld hf.f1 h (Or.inl ⟨_, hf.f2, by decide⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .deposit
    filed := some 19970131
    ordered := some 19970201
    order := some .collect }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C97Ma966_967
