import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1997-07-22 선고 96누6578 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-07-22_96누6578.md` (sha256 `f1214f267ecb09f2…`).
문장 대장: `docs/pit96/ledger/96누6578.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C96Nu6578

namespace I2

/-!
## 쟁점 96누6578-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s11] 원문: "이를 본법의 위임범위를 벗어난 것으로서 헌법상의 조세법률주의, 조세평등주의 및 재산권보장의 원칙 등에 위배되는 무효의 규정이라 볼 수는 없다"

**미증명** (rule_gap): 이 쟁점은 기준시가 원칙을 정한 법 규정과 증빙서류 제출시기를 제한한 구 시행령 제170조 제4항 제3호가 헌법(조세법률주의, 포괄위임금지, 조세평등주의, 재산권보장)에 위배되어 무효인지다. 규칙은 조문이 유효하다는 전제에서 쓰여 있고 조문의 위헌·무효 여부를 다루지 않는다. Lawful w에 필요한 신고·증빙에 관한 인정사실도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 기준시가에 의하여 이 사건 과세처분을 하면서" -/
  f1 : w.assessed = .standard
  /-- [s16] 원문: "이 사건 부동산" -/
  f2 : w.asset = .realty
  /-- [s8] 원문: "1994. 12. 22. 법률 제4803호로 개정되기 전의 것" -/
  f3 : w.lawBefore = some 4803
  /-- [s8] 원문: "1978. 12. 5. 법률 제3098호로 개정된 후" -/
  f4 : w.lawAsOf = some 3098
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f5 : w.decreeBefore = some 14083
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.transferDate = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .standard
    lawBefore := some 4803
    lawAsOf := some 3098
    decreeBefore := some 14083 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 96누6578-3 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s14] 원문: "변론종결시까지 실지거래가액이 밝혀진 경우에는 실지거래가액에 의하여 과세하여야 한다는 소론은 독자적인 견해에 불과하여 받아들일 수 없고"

**미증명** (no_facts): 기준시가 과세의 Lawful w에는 신고 사유가 없다는 점(¬ FilingGround w)이 필요한데, 판결문에는 원고가 신고를 했는지, 기한 안에 증빙서류를 냈는지, 그 증빙으로 실지거래가액이 확인되는지를 인정한 구절이 없다(상고이유를 '제출한 증빙서류에 허위가 있는 경우라도'라는 가정으로 소개하고 법리로 배척했을 뿐이다). 기준시가 원칙 시기라는 점만 표기로 부분 증명했다(양도일이 없어 '제4803호로 개정되기 전의 것' 표기에 기댄 근사다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 기준시가에 의하여 이 사건 과세처분을 하면서" -/
  f1 : w.assessed = .standard
  /-- [s16] 원문: "이 사건 부동산" -/
  f2 : w.asset = .realty
  /-- [s8] 원문: "1994. 12. 22. 법률 제4803호로 개정되기 전의 것" -/
  f3 : w.lawBefore = some 4803
  /-- [s8] 원문: "1978. 12. 5. 법률 제3098호로 개정된 후" -/
  f4 : w.lawAsOf = some 3098
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f5 : w.decreeBefore = some 14083
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.transferDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w := by
  exact ⟨by simp [LawHas, Has, hf.f6, hf.f3], by simp [LawLacks, Lacks, hf.f6, hf.f3], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .standard
    lawBefore := some 4803
    lawAsOf := some 3098
    decreeBefore := some 14083 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 96누6578-4 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "원심으로서는 원고가 주장하는 실지거래가액의 진위나 이 사건 양도소득세액이 실지양도차익을 초과하는지의 여부에 대하여 더 심리하여 정당세액의 범위를 가렸어야 할 것이다"

**미증명** (court_undetermined): 대법원은 기준시가로 산출한 세액이 실지거래가액에 의한 양도차익을 넘을 수 없다는 법리를 들어, 원고 주장의 실지양도차익(205,000,000원)이 결정세액(243,754,789원)에 미달하므로 원심이 실지거래가액의 진위와 세액의 초과 여부를 심리했어야 한다며 파기환송했다. 실지거래가액은 원고 주장일 뿐 인정되지 않았고 한도 초과 여부의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 기준시가에 의하여 이 사건 과세처분을 하면서" -/
  f1 : w.assessed = .standard
  /-- [s16] 원문: "이 사건 부동산" -/
  f2 : w.asset = .realty
  /-- [s8] 원문: "1994. 12. 22. 법률 제4803호로 개정되기 전의 것" -/
  f3 : w.lawBefore = some 4803
  /-- [s8] 원문: "1978. 12. 5. 법률 제3098호로 개정된 후" -/
  f4 : w.lawAsOf = some 3098
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f5 : w.decreeBefore = some 14083
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.transferDate = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .standard
    lawBefore := some 4803
    lawAsOf := some 3098
    decreeBefore := some 14083 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.PIT.Basis.Cases.C96Nu6578
