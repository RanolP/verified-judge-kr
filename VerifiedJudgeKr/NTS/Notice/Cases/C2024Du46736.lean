import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2026-09-03 선고 2024두46736 (법인세등부과처분취소청구의소)

원문: precedent-kr `세무/대법원/대법원_2026-09-03_2024두46736.md` (sha256 `81926acbccae6fcb…`).
문장 대장: `docs/ntc9/ledger/2024두46736.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2024Du46736

namespace I1

/-!
## 쟁점 2024두46736-1 — 검증용(사후 검증)

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s25] 원문: "원고의 법인세 신고 이후에 증액된 본세와 가산세의 세액 특정이 가능하였다"

**미증명** (rule_gap): 신고 뒤 최초의 처분이면 누적 수치만으로 증액분이 특정된다는 판단(s25)은 이 사건에 대한 적용이고 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2017 사업연도 법인세 1,184,032,300원" -/
  f1 : w.tax = some .corporate
  /-- [s13] 원문: "피고는 이에 따라 2019. 9. 2." -/
  f2 : w.noticeDate = some 20190902

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .corporate
    noticeDate := some 20190902 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024두46736-2 — 검증용(사후 검증)

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s26] 원문: "증액된 과세표준과 세액 및 그 산출근거 등이 무엇이었는지를 구체적으로 특정하여 확인할 수 있었다"

**미증명** (rule_gap): 당초 고지서와 후속 고지서를 비교·대조해 특정할 수 있으면 된다는 판단(s26·s27)을 규칙으로 옮기면 이 사건 결론을 법리 모양으로 옮긴 것이 된다. 세무조사결과통지(s28·s29)는 "고려될 여지"라고만 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2014 사업연도 법인세 361,658,250원" -/
  f1 : w.tax = some .corporate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .corporate }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C2024Du46736
