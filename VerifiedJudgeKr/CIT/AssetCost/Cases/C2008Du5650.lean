import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2011-07-28 선고 2008두5650 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-28_2008두5650.md` (sha256 `16fd55498ebd0a3b…`).
원심: 서울고등법원 2008-03-18 선고 2007누21046, precedent-kr `세무/하급심/서울고등법원_2008-03-18_2007누21046.md` (sha256 `d38157c423959a74…`).
제1심: 서울행정법원 2007-07-13 선고 2007구합4735, precedent-kr `세무/하급심/서울행정법원_2007-07-13_2007구합4735.md` (sha256 `8293e870b6e51d77…`).
문장 대장: `docs/cit41/ledger/2008두5650.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2008Du5650

namespace I1

/-!
## 쟁점 2008두5650-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s16] 원문: "2000. 7. 26.의 시가를 합산하여 산정하여야 한다고 한 결론에 있어서는 정당하고"

이 판결이 스스로 세운 법리로 증명함: exchange_control_date, exchange_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "양도대가로 원고 등 내국인 주주들과 에이아이지(AIG)그룹 소속사들은 현금 30%와 상장주식인 에스케이텔레콤 주식회사(이하 ‘에스케이텔레콤’이라 한다)의 주식 70%를" -/
  f1 : w.method = .exchange
  /-- [s13] 원문: "2000. 7. 26. 이 사건 주식의 주권을 케이티에 교부하고 케이티로부터 위 현금과 에스케이텔레콤 주식의 주권을 교부받은 사실" -/
  f2 : w.certificateDate = some 20000726
  /-- [제1심 서울행정법원 2007-07-13 선고 2007구합4735 · b14] 원문: "280,721,564,000원(2000. 7. 25. 증권거래소 종가 1주당 346,000원×811,334주)}로 하여 과세표준과 세액을 경정하는 결정"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실로 적은 처분의 내용(b16)이고 원심이 제1심 판결문의 기재를 인용했다(a11, a13). 대법원에서 다툰 것은 양도시기가 어느 날인가이다. -/
  f3 : w.officeValueDate = some 20000725

theorem holding (w : World) (hf : Findings w) : ExchangeDateWrong w := by
  exact ⟨hf.f1, 20000726, 20000725, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .exchange
    certificateDate := some 20000726
    officeValueDate := some 20000725 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2008Du5650
