import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2024-07-11 선고 2021다216872 (손해배상(지)·손해배상(지)[저작권신탁관리업자 등이 음악저작물을 이용한 노래비(碑) 등을 제작·설치한 지방자치단체 등을 상대로 손해배상을 구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2024-07-11_2021다216872_216889.md` (sha256 `1b55908ac27f449b…`).
문장 대장: `docs/copyright/ledger/2021다216872.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2021Da216872

namespace I1

/-!
## 쟁점 2021다216872-1 — 검증용(사후 검증)

법원의 결론: 일반 공정이용 항변 불가
[s40] 원문: "원심판단에는 저작물의 공정이용에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: copying_ends_at_fixing, no_general_fair_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "피고 금천구의 이 사건 4 노래비와 피고 한국수자원공사의 이 사건 노래가사지가 제작·설치된 이후인 2012. 3. 15. 시행되었지만" -/
  f1 : w.copiesFixedBy = some 20120314

theorem holding (w : World) (hf : Findings w) : NoGeneralFairUse w := by
  exact .fixedBefore 20120314 hf.f1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiesFixedBy := some 20120314 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다216872-2 — 검증용(사후 검증)

법원의 결론: 결론 없음
[s53] 원문: "허락할 권리를 가지고 있었는지를 판단하였어야 했다"

**미증명** (court_undetermined): 신탁계약 체결 시기·내용을 심리하지 않았다며 파기했다(s52·s53). 노래비 제작 당시 권리가 참가인에게 있었는지는 "볼 여지"로만 적혀 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s50] 원문: "위탁자는 어떠한 경우에도 제3자에게 이용허락 및 권리행사를 할 수 없도록 정하고 있다" -/
  f1 : w.trusterCannotLicense

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    trusterCannotLicense := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021다216872-3 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s45] 원문: "자유심증주의의 한계를 벗어나는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (no_facts): 성북구 부분의 묵시적·포괄적 허락을 뒷받침하는 사실이 판결문에 없다. 빠진 사실: 허락을 추단할 망인의 행동, 참가인 신탁과의 선후.
-/

end I3

namespace I4

/-!
## 쟁점 2021다216872-4 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s58] 원문: "제호의 저작물성에 관한 법리를 오해하거나"

**미증명** (no_facts): 동상이 무엇을 이용했는지(제호·형상)에 관한 사실과 원심의 이유가 판결문에 없다. 빠진 사실: 동상이 이용한 제호·형상의 내용과 원심의 이유.
-/

end I4

namespace I5

/-!
## 쟁점 2021다216872-5 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s61] 원문: "판결에 영향을 미친 잘못이 없다"

**미증명** (no_facts): 태안군이 2 노래비를 제작·관리하지 않았고 제천시가 가담·방조하지 않았다는 원심 결론(s60)만 있다. s18의 소유권이전·장소 관리 사실만으로는 가를 수 없다. 빠진 사실: 제작자, 설치 경위, 관리 행위.
-/

end I5

end VJK.Copyright.Ledger.Cases.C2021Da216872
