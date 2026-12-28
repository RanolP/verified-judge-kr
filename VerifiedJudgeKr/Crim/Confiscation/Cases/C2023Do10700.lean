import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2023-11-02 선고 2023도10700 (대부업등의등록및금융이용자보호에관한법률위반·범죄수익은닉의규제및처벌등에관한법률위반·전자금융거래법위반·전기통신사업법위반)

원문: precedent-kr `형사/대법원/대법원_2023-11-02_2023도10700.md` (sha256 `63c05c2206617321…`).
문장 대장: `docs/confisc48/ledger/2023도10700.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2023Do10700

namespace I1

/-!
## 쟁점 2023도10700-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s20] 원문: "그러므로 이는 구 범죄수익은닉규제법에 따른 추징 대상이다"

**미증명** (no_facts): 이자를 몰수할 수 없는 때라는 구절이 없다. 또 원심은 초과 이자가 민사상 반환 대상이라 실질적으로 귀속되지 않았다고 보았고 이 법원이 소유권 귀속을 들어 달리 판단했으므로(s21, s26), w.flow = some .toDefendant를 받으면 그 다툼을 전제로 받는 셈이어서 넣지 않았다. 범죄행위에 의하여 생긴 재산으로서 대상에 든다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "구 범죄수익은닉규제법에 정한 중대범죄" -/
  f1 : w.basis = .poca
  /-- [s18] 원문: "이는 구 범죄수익은닉규제법에 정한 중대범죄에 해당한다" -/
  f2 : w.predicate = some .listed
  /-- [s12] 원문: "이 부분 공소사실을 유죄로 판단하면서도" -/
  f3 : w.crimeFact = some .convicted
  /-- [s12] 원문: "피고인이 법정이자율을 초과하여 받은 1억 8,747만 원의 이자" -/
  f4 : w.link = some .acquired
  /-- [s12] 원문: "피고인이 법정이자율을 초과하여 받은 1억 8,747만 원의 이자" -/
  f5 : w.side = some .taker
  /-- [s21] 원문: "법정이자율을 초과하는 이자를 수령함으로써 해당 금전의 소유권은 피고인에게 귀속되는 것이고" -/
  f6 : w.asset = some .tangible ∨ w.asset = some .account

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w ∧ NexusOk w := by
  have hp : PocaProperty w := by rcases hf.f6 with h | h <;> exact ⟨_, h, by simp⟩
  refine ⟨?_, Or.inl hf.f3⟩
  simp [ObjectOk, hf.f1, PocaObject, hp, MajorCrime, hf.f2, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    predicate := some .listed
    crimeFact := some .convicted
    link := some .acquired
    side := some .taker
    asset := some .tangible }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2023Do10700
