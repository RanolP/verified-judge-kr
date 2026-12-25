import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1989-08-08 선고 88누4386 (법인세법갱정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1989-08-08_88누4386.md` (sha256 `64db85b094b1c99e…`).
문장 대장: `docs/cit40/ledger/88누4386.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C88Nu4386

namespace I1

/-!
## 쟁점 88누4386-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 작업을 수행한 날과 1981 사업년도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "장기도급계약에 해당한다고" -/
  f1 : w.item = Item.progress
  /-- [s17] 원문: "과소신고금액에 관하여 법인본세와 과소신고가산세 및 방위세를 과세" -/
  f2 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.progress
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C88Nu4386
