import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울가법 2006-08-31 선고 2005드합2103 (혼인의무효등)

원문: precedent-kr `가사/하급심/서울가법_2006-08-31_2005드합2103.md` (sha256 `72a30acc25de23a9…`).
문장 대장: `docs/parent847/ledger/2005드합2103.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2005DeuHap2103

namespace I1

/-!
## 쟁점 2005드합2103-1 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s150] 원문: "1이 자신의 이름, 나이를 속였다는 것은 취소사유가 될 수 없다."
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s211] 원문: "원고의 예비적 청구인 혼인취소청구" -/
  f1 : w.suit = some .marriageCancel
  /-- [s150] 원문: "1이 자신의 이름, 나이를 속였다는 것" -/
  f2 : w.ground = some .fraud
  /-- [s145] 원문: "늦어도 2003. 12. 3.경 피고" -/
  f3 : w.knownBy = some 20031203
  /-- [s149] 원문: "2005. 3. 19.임이 기록상 명백하므로" -/
  f4 : w.filedFrom = some 20050319 ∧ w.filedBy = some 20050319

theorem holding (w : World) (hf : Findings w) : Untimely w := by
  refine Or.inr (Or.inl ⟨.fraud, 20031203, 20050319, _, ?_, ⟨20031203, hf.f3, ?_⟩, hf.f4.1, rfl, ?_⟩)
  · simp [clockOf, hf.f1, hf.f2]
  · simp
  · split <;> decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .marriageCancel
    ground := some .fraud
    knownBy := some 20031203
    filedFrom := some 20050319
    filedBy := some 20050319 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2005DeuHap2103
