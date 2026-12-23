import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1997-03-28 선고 95누17960 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-03-28_95누17960.md` (sha256 `258da11e1111bb34…`).
문장 대장: `docs/pit96/ledger/95누17960.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C95Nu17960

namespace I3

/-!
## 쟁점 95누17960-3 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "원심으로서는 기준시가에 의하여 양도차익을 산정하면서 그에 기초하여 산정한 세액이 실지양도차익의 범위를 넘는지의 여부를 심리하여 정당세액의 범위를 가렸어야 할 것임에도"

**미증명** (court_undetermined): 법원은 기준시가로 산출한 세액이 실지거래가액에 의한 양도차익을 넘을 수 없다는 법리만 밝히고, 넘는지 여부는 원심이 심리하지 않았다며 파기환송했다. 실지양도가액·실지취득가액(1억 3천만 원, 1억 4천만 원)은 원고 주장일 뿐 인정사실이 아니고 기준시가에 의한 세액도 판결문에 없다. 기준시가 원칙 시기이고 신고가 없었다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고가 1991. 4. 5. 소외 1로부터 이 사건 아파트건물 및 동 대지권(이하 이 사건 아파트라 한다)을 취득하여" -/
  f1 : w.acqDate = some 19910405
  /-- [s7] 원문: "1992. 9. 29. 소외 2에게 양도하였으나" -/
  f2 : w.transferDate = some 19920929
  /-- [s7] 원문: "이 사건 아파트건물 및 동 대지권" -/
  f3 : w.asset = .realty
  /-- [s7] 원문: "자산양도차익예정신고나 같은 법 제100조 소정의 규정에 의한 과세표준확정신고를 아니하였으며" -/
  f4 : w.prelim = .none
  /-- [s7] 원문: "자산양도차익예정신고나 같은 법 제100조 소정의 규정에 의한 과세표준확정신고를 아니하였으며" -/
  f5 : w.final = .none
  /-- [s8] 원문: "피고가 기준시가에 의하여 이 사건 부과처분을 하면서" -/
  f6 : w.assessed = .standard
  /-- [s7] 원문: "구 소득세법(1992. 12. 8. 법률 제4520호로 개정되기 전의 것, 이하 같다)" -/
  f7 : w.lawBefore = some 4520
  /-- [s7] 원문: "같은법시행령(1992. 10. 7. 대통령령 제13739호로 개정되기 전의 것, 이하 같다)" -/
  f8 : w.decreeBefore = some 13739

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w ∧ NoFiling w := by
  exact ⟨⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f3⟩, hf.f4, hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19910405
    transferDate := some 19920929
    lawBefore := some 4520
    decreeBefore := some 13739 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Basis.Cases.C95Nu17960
