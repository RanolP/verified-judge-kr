import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1990-06-22 선고 90후144 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1990-06-22_90후144.md` (sha256 `a9b63a5a8564a615…`).
문장 대장: `docs/design33/ledger/90후144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C90Hu144

namespace I1

/-!
## 쟁점 90후144-1 — hold-out(사후 검증)

법원의 결론: 선행디자인이 출원 전에 공지되었거나 반포된 간행물에 실렸다
[s9] 원문: "그 카다로그가 반포되었음을 부인할 수 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 카탈로그를 언제 제작·반포했는지, 등록의장의 출원일이 언제인지, 어디서 반포했는지가 판결문에 없어 출원 전 반포와 장소 요건이 서지 않는다. 비밀을 지킬 사람들만 보았는지도 언급이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 카다로그(갑제3호증)" -/
  f1 : w.channel = some .printed
  /-- [s9] 원문: "심판청구인 회사가 발간한 이 사건 카다로그" -/
  f2 : w.catalogMade = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.confined → Public w := by
  intro h
  exact ⟨h, Or.inr (Or.inr (Or.inl ⟨hf.f1, Or.inl hf.f2⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    channel := some .printed
    catalogMade := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C90Hu144
