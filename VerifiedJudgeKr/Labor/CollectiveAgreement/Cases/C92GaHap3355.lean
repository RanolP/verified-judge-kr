import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 부산지법 울산지원 1992-12-11 선고 92가합3355 (해고무효확인등)

원문: precedent-kr `민사/하급심/부산지법 울산지원_1992-12-11_92가합3355.md` (sha256 `6b565a3bdcb238bc…`).
문장 대장: `docs/cba32/ledger/92가합3355.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C92GaHap3355

namespace I1

/-!
## 쟁점 92가합3355-1 — 검증용(사후 검증)

법원의 결론: 실효된 뒤에도 그 조항이 근로계약의 내용으로 남아 있다
[s17] 원문: "위 징계절차에 관한 규정은 위 인사위원회 개최 당시까지도 그대로 효력을 가진다고 할 것이고"

**미증명** (no_facts): 유효기간의 만료, 새 단체협약의 미체결, 조항의 종류까지는 인정사실이 있다. 그러나 (1) 유효기간 뒤에 관한 별도 약정이 있는지 없는지를 말하는 구절이 없어 Lapsed가 서지 않고, 법원은 만료만 말할 뿐 실효를 다툼 없는 사실로 인정하지 않았다. (2) after = .unchanged에는 새 취업규칙과 개별 동의도 없었다는 인정이 필요한데 법원은 새 단체협약이 없었다는 점만 인정했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "1989.8.9.부터 1990.8.8.까지 사이에 시행된 피고회사 단체협약" -/
  f1 : w.agreedEnd = some 19900808
  /-- [s14] 원문: "1989.8.9.부터 1990.8.8.까지 사이에 시행된 피고회사 단체협약" -/
  f2 : w.termStart = some 19890809
  /-- [s16] 원문: "위 단체협약의 유효기간이 지난 후는 피고 회사와 그 노동조합 사이에 새로운 단체협약이 체결된 사실이 없는 사실" -/
  f3 : w.newAgreement = some false
  /-- [s16] 원문: "1991.3.29.에 개최된 피고 회사 인사위원회" -/
  f4 : w.atDate = some 19910329
  /-- [s14] 원문: "회사가 노동조합원(이하 조합원이라고만 한다)을 징계하고자 할 경우에는 다음의 절차에 따라야 하며 이에 의하지 아니하는 징계는 무효라고 전제하면서" -/
  f5 : w.clause = some .dismissal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TermOver w 19910329 ∧ ∃ c, w.clause = some c ∧ Individual c := by
  exact ⟨Or.inl ⟨_, hf.f1, by decide⟩, _, hf.f5, Or.inr (Or.inr (Or.inr (Or.inl rfl)))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 19900808
    termStart := some 19890809
    newAgreement := some false
    atDate := some 19910329
    clause := some .dismissal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C92GaHap3355
