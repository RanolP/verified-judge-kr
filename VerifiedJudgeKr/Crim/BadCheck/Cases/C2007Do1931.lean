import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2007-05-10 선고 2007도1931 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2007-05-10_2007도1931.md` (sha256 `cf38f173d1cac8e7…`).
문장 대장: `docs/badcheck2/ledger/2007도1931.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2007Do1931

namespace I1

/-!
## 쟁점 2007도1931-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "필요한 심리를 다하지 아니한 위법이 있고"

**미증명** (court_undetermined): 대법원은 예견할 수 있었다고 봄이 상당하고 특별한 사정이 없는 한 책임을 면할 수 없다고 하면서도, 예견가능성에 관한 심리미진을 이유로 파기환송했다. 예견 여부는 다툰 점이어서 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고인의 직인을 이용하여 발행하였다가" -/
  f1 : w.role = some .corpSigner
  /-- [s7] 원문: "발행하였다가 지급거절된 사실" -/
  f2 : w.act = some .delivered

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w := by
  exact ⟨Or.inl ⟨.corpSigner, hf.f1, by simp⟩, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpSigner
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2007Do1931
