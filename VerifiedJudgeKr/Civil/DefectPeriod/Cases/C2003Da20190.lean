import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 2003-06-27 선고 2003다20190 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2003-06-27_2003다20190.md` (sha256 `ab9fbb8b892fa540…`).
문장 대장: `docs/sale573/ledger/2003다20190.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2003Da20190

namespace I1

/-!
## 쟁점 2003다20190-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "원고들의 피고에 대한 손해배상청구권이 반드시 제척기간의 경과로 소멸하였다고 볼 수만은 없고"

**미증명** (court_undetermined): 안 날을 1998. 가을경으로, 행사일을 1999. 9. 7.로 본 원심을 파기환송했다. 1998. 가을경에 하자를 알았다고 볼 증거가 없다고 했을 뿐 안 날을 새로 인정하지 않았고, "제척기간의 경과로 소멸하였다고 볼 수만은 없다"고만 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 종균은 종균으로서 통상적으로 갖추어야 할 품질이나 특성을 갖추지 못한 하자가 있음을 충분히 인정할 수 있다" -/
  f1 : w.basis = some .saleDefect ∨ w.basis = some .kindDefect
  /-- [s12] 원문: "원고들이 1999. 4.경 피고 조합을 찾아가 피고가 불량 종균을 판매하여 표고가 발아하지 않았다고 항의하면서 대책을 요구하였고" -/
  f2 : w.demanded.by_ = some 19990430

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ExercisedBy w 19990430 := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .kindDefect
    demanded := ⟨none, some 19990430⟩ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2003Da20190
