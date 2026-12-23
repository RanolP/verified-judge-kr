import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1984-02-14 선고 83누106 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-02-14_83누106.md` (sha256 `a182651d556de7c3…`).
문장 대장: `docs/pit96/ledger/83누106.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C83Nu106

namespace I1

/-!
## 쟁점 83누106-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s13] 원문: "같은 취지에서 한 원심의 위와 같은 조치는 정당하게 수긍이 되고"

**미증명** (no_facts): 판결문에는 원심이 취득·양도가액을 모두 기준시가로 산정했다는 구절만 있고 과세관청이 쓴 기준(w.assessed)을 말하는 구절이 없다. 또 OldStandardGround에는 법률 제3271호 전의 양도(1980. 12. 13. 전)이거나 무신고여야 하는데, 양도 시기는 '1979. 및 1980. 양도분'으로만 적혀 있고 신고 여부 구절이 없다. 실지거래가액 원칙 시기이고 실지취득가액이 불분명하다는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 토지들의 양도당시 (1979. 및 1980. 양도분)" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19790101 ≤ d ∧ d ≤ 19801231
  /-- [s8] 원문: "그 취득당시의 실제거래가격이 불분명하다고 인정한 다음" -/
  f2 : w.acqPrice = none
  /-- [s8] 원문: "이 사건토지들" -/
  f3 : w.asset = .realty
  /-- [m7] 원문: "구 소득세법(1978.12.5 법률 제3098호) 제45조 제1항 제1호" -/
  f4 : w.lawAsOf = some 3098

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w ∧ Unclear w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  refine ⟨?_, Or.inr hf.f2⟩
  simp only [OldActualEra, LawLacks, Lacks, hd]; omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19790615
    lawAsOf := some 3098 }

theorem consistent : Findings model := by
  exact ⟨⟨19790615, rfl, by decide, by decide⟩, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C83Nu106
