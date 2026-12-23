import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2003-10-10 선고 2002두2826 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-10-10_2002두2826.md` (sha256 `867a2053440219ab…`).
문장 대장: `docs/nts26/ledger/2002두2826.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2002Du2826

namespace I1

/-!
## 쟁점 2002두2826-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심판결을 파기하고, 사건을 다시 심리·판단하게 하기 위하여 원심법원에 환송하기로 하여"

**미증명** (court_undetermined): 대법원은 신고의무 있는 원고가 기한 안에 신고서를 내지 않았으므로 기간이 10년이라고만 판단하고 파기환송했다. 처분이 그 기간 안인지는 판단하지 않았고, 증여일·신고기한(기산일)·처분일을 적은 구절도 없다. 기산일이 1991. 1. 1. 이후 1993. 12. 31. 전이면 기간이 10년이라는 점만 부분 증명했다(그 구간은 법원이 적용한 법률 판본에서 온 가정이고 인정사실이 아니다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 토지지분에 대한 증여세 신고서" -/
  f1 : w.tax = .gift
  /-- [s7] 원문: "증여세 신고서를 신고기한 내에 제출하지 아니한 이상" -/
  f2 : w.filedInTime = false
  /-- [s7] 원문: "이러한 신고의무를 부담하는 원고가 이 사건 토지지분에 대한 증여세 신고서를" -/
  f3 : w.liable = .taxpayer
  /-- [s7] 원문: "그 증여세에 대한 부과제척기간은" -/
  f4 : w.levy = .principal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, 19910101 ≤ d → d < 19931231 → Period w d 10 := by
  intro d h1 h2
  exact .ig1991long hf.f3 (Or.inl hf.f4) (Or.inr hf.f1) h1 h2 (Or.inl hf.f2)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .gift
    filedInTime := false }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2002Du2826
