import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 서울고등법원 2011-05-24 선고 2010누32534 (학교용지부담금환급거부처분취소청구등)

원문: precedent-kr `일반행정/하급심/서울고등법원_2011-05-24_2010누32534.md` (sha256 `a8a2b1ee535e1742…`).
문장 대장: `docs/devcharge5/ledger/2010누32534.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2010Nu32534

namespace I1

/-!
## 쟁점 2010누32534-1 — 검증용(사후 검증)

법원의 결론: 학교용지부담금을 부과할 수 없다(그 분양분을 빼야 한다)
[s75] 원문: "피고 남양주시장은 원고에게 이 사건 부담금을 환급할 의무가 있다"

**미증명** (rule_gap): 법원은 부과 자체는 당초 적법했다고 보고, 부과 뒤 학교시설을 무상공급하기로 한 데에 제5조 제4항 제4호의 필요적 면제를 적용해 환급 거부가 위법하다고 했다. 규칙에는 학교용지 기부채납(제1호)만 있고 학교시설 무상공급(제4호)과 부과 뒤의 면제·환급이 없다. 학교 건물의 기부채납을 schoolSiteDonated로 옮기면 구절보다 더 말하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2006. 12. 21. 남양주시 진접읍 부평리 579 외 17필지" -/
  f1 : w.schoolApproval = some 20061221

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolApproval := some 20061221 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2010Nu32534
