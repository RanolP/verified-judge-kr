import VerifiedJudgeKr.Gift.NomineeTrust

/-!
# 명의신탁 증여의제 보정용 판례 (2000~2014년 선고)

`scripts/gift45/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.NomineeTrust.Calibration

open Verdict

/-- 2003두5723-1 (선고 20041015). 원고 동의로 명의개서. 조세회피목적 다툼 없음(추정 유지). 날짜는 원심 인정 '경'. -/
def «2003두5723-1» : Facts := { date := some 19991226 }

/-- 2003두13649-1 (선고 20041223). 코스닥 등록 등 사정이 있어도 종합소득세 경감 목적 없다고 단정 불가(파기환송, 성립 방향): 목적 부존재 증명 안 됨. -/
def «2003두13649-1» : Facts := { date := some 20000214 }

/-- 2003두4300-1 (선고 20050127). 실명전환 유예기간에 신탁자 명의로 전환하지 않고 제3자에게 매도: 특례 부적용. -/
def «2003두4300-1» : Facts := { property := .stock }

/-- 2003두4300-2 (선고 20050127). 재무구조 개선 압력만으로 목적 부존재 증명 부족. -/
def «2003두4300-2» : Facts := { avoidance := some true }

/-- 2004두7733-1 (선고 20060512). 다른 목적에 사소한 조세경감 부수(파기환송, 불성립 방향). 1990년경 증자. -/
def «2004두7733-1» : Facts := { avoidance := some false }

/-- 2004두7733-2 (선고 20060512). 1990. 12. 31. 개정 전 법: 증여 은폐로 증여세 회피 목적 없음. 날짜는 회사 설립일. -/
def «2004두7733-2» : Facts := { date := some 19680220, avoidance := some false }

/-- 2004두13936-1 (선고 20060525). 업무 절차 번거로움 회피, 과점주주 아님, 배당 없음. -/
def «2004두13936-1» : Facts := { avoidance := some false }

/-- 2005두14714-1 (선고 20060609). 방송국 인수자격 요건 충족 목적, 과점주주 아님(파기환송, 불성립 방향). -/
def «2005두14714-1» : Facts := { avoidance := some false }

/-- 2004두11220-1 (선고 20060922). 강제집행 모면 목적 증명 안 됨. -/
def «2004두11220-1» : Facts := { avoidance := some true }

/-- 2004두11220-2 (선고 20060922). 통상적 명의신탁 입증만으로 추정 번복 안 됨. -/
def «2004두11220-2» : Facts := { property := .stock }

/-- 2004두11220-3 (선고 20060922). 유상증자분 신주는 새 명의신탁. -/
def «2004두11220-3» : Facts := { property := .stock }

/-- 2004두11220-5 (선고 20060922). 기존 명의신탁 주식에 대한 무상주. -/
def «2004두11220-5» : Facts := { sameTrustRelation := true }

/-- 2005두10200-1 (선고 20070208). 실질주주명부에 명의개서. -/
def «2005두10200-1» : Facts := { date := some 20001231 }

/-- 2005두10200-2 (선고 20070208). 증권계좌부·예탁자계좌부 기재만 있고 명의개서 없음. -/
def «2005두10200-2» : Facts := { registered := some false }

/-- 2005두10200-3 (선고 20070208). 처분대금 반환은 증여재산 반환 아님. -/
def «2005두10200-3» : Facts := { property := .stock }

/-- 2007두15780-1 (선고 20080214). 명의도용(일방적 계좌 개설) 볼 여지 충분, 심리미진 파기환송. -/
def «2007두15780-1» : Facts := { agreement := none }

/-- 2007두19331-1 (선고 20090409). 대출한도 회피가 주목적이나 종합소득세 경감 의도도 있음. -/
def «2007두19331-1» : Facts := { avoidance := some true }

/-- 2009두5404-1 (선고 20090924). 실제소유자 증명책임은 과세관청, 명의신탁 주장에 상당한 근거(파기환송). -/
def «2009두5404-1» : Facts := { ownerDiffers := none }

/-- 2010두24104-1 (선고 20110324). 명의 회복 절차 번잡 회피, 회피 조세 미미. -/
def «2010두24104-1» : Facts := { avoidance := some false }

/-- 2009두21352-1 (선고 20110714). 이익잉여금 자본전입 무상주. -/
def «2009두21352-1» : Facts := { sameTrustRelation := true }

/-- 2007두17175-1 (선고 20110908). 자기주식 타인명의 취득이 무효여도 적용(파기환송, 성립 방향). -/
def «2007두17175-1» : Facts := { date := some 20001231 }

/-- 2007두17175-2 (선고 20110908). 주가관리 주목적과 함께 법인세 회피 의도(파기환송, 성립 방향). -/
def «2007두17175-2» : Facts := { date := some 20001231, avoidance := some true }

/-- 2011두8765-1 (선고 20110929). 목적 부존재 증거 없음. -/
def «2011두8765-1» : Facts := { property := .stock }

/-- 2011두8765-2 (선고 20110929). 3개월 신고기한 내 다른 명의수탁자로 변경(반환)(파기환송, 불성립 방향). -/
def «2011두8765-2» : Facts := { returnedInTime := true }

/-- 2012두8151-1 (선고 20120823). 사해행위취소로 명의 회복되어도 증여의제 유지. 날짜는 취득일. -/
def «2012두8151-1» : Facts := { date := some 20070416 }

/-- 2010두24968-1 (선고 20130328). 유상증자분 신주는 명의신탁. -/
def «2010두24968-1» : Facts := { property := .stock }

/-- 2010두24968-2 (선고 20130328). 다른 뚜렷한 목적 입증 없음. -/
def «2010두24968-2» : Facts := { avoidance := some true }

/-- 2011두181-1 (선고 20130926). 제1주식: 과점주주 아님, 배당 없음(파기환송, 불성립 방향). -/
def «2011두181-1» : Facts := { date := some 20051231, avoidance := some false }

/-- 2011두181-2 (선고 20130926). 제2주식: 별도 명의신탁, 상장주식 양도소득세 회피 현실화(파기환송, 성립 방향). -/
def «2011두181-2» : Facts := { avoidance := some true }

/-- 2011두181-3 (선고 20130926). 제3주식: 양도소득세 회피 가능. -/
def «2011두181-3» : Facts := { avoidance := some true }

/-- 2013두9779-1 (선고 20131017). 경업금지 회피 주목적, 제2차 납세의무 회피 의도도 있음. -/
def «2013두9779-1» : Facts := { avoidance := some true }

/-- 2013두16982-1 (선고 20140116). 명의신탁 사실인정 다툼 배척. -/
def «2013두16982-1» : Facts := { property := .stock }

/-- 2013두16982-2 (선고 20140116). 추정 번복 증명 부족. -/
def «2013두16982-2» : Facts := { avoidance := some true }

/-- 2011두11099-1 (선고 20140516). 주식등변동상황명세서 기재만, 주주명부 명의개서 없음. -/
def «2011두11099-1» : Facts := { registered := some false }

/-- 2014두786-1 (선고 20140516). 상장규정 처분제한 회피 목적, 배당 없음·결손(파기환송, 불성립 방향). -/
def «2014두786-1» : Facts := { date := some 20080718, avoidance := some false }

theorem «2003두5723-1_ok» : calibrated «2003두5723-1» = deemed := by decide
theorem «2003두13649-1_ok» : calibrated «2003두13649-1» = deemed := by decide
theorem «2003두4300-1_ok» : calibrated «2003두4300-1» = deemed := by decide
theorem «2003두4300-2_ok» : calibrated «2003두4300-2» = deemed := by decide
theorem «2004두7733-1_ok» : calibrated «2004두7733-1» = notDeemed := by decide
theorem «2004두7733-2_ok» : calibrated «2004두7733-2» = notDeemed := by decide
theorem «2004두13936-1_ok» : calibrated «2004두13936-1» = notDeemed := by decide
theorem «2005두14714-1_ok» : calibrated «2005두14714-1» = notDeemed := by decide
theorem «2004두11220-1_ok» : calibrated «2004두11220-1» = deemed := by decide
theorem «2004두11220-2_ok» : calibrated «2004두11220-2» = deemed := by decide
theorem «2004두11220-3_ok» : calibrated «2004두11220-3» = deemed := by decide
theorem «2004두11220-5_ok» : calibrated «2004두11220-5» = notDeemed := by decide
theorem «2005두10200-1_ok» : calibrated «2005두10200-1» = deemed := by decide
theorem «2005두10200-2_ok» : calibrated «2005두10200-2» = notDeemed := by decide
theorem «2005두10200-3_ok» : calibrated «2005두10200-3» = deemed := by decide
theorem «2007두15780-1_ok» : calibrated «2007두15780-1» = undetermined := by decide
theorem «2007두19331-1_ok» : calibrated «2007두19331-1» = deemed := by decide
theorem «2009두5404-1_ok» : calibrated «2009두5404-1» = undetermined := by decide
theorem «2010두24104-1_ok» : calibrated «2010두24104-1» = notDeemed := by decide
theorem «2009두21352-1_ok» : calibrated «2009두21352-1» = notDeemed := by decide
theorem «2007두17175-1_ok» : calibrated «2007두17175-1» = deemed := by decide
theorem «2007두17175-2_ok» : calibrated «2007두17175-2» = deemed := by decide
theorem «2011두8765-1_ok» : calibrated «2011두8765-1» = deemed := by decide
theorem «2011두8765-2_ok» : calibrated «2011두8765-2» = notDeemed := by decide
theorem «2012두8151-1_ok» : calibrated «2012두8151-1» = deemed := by decide
theorem «2010두24968-1_ok» : calibrated «2010두24968-1» = deemed := by decide
theorem «2010두24968-2_ok» : calibrated «2010두24968-2» = deemed := by decide
theorem «2011두181-1_ok» : calibrated «2011두181-1» = notDeemed := by decide
theorem «2011두181-2_ok» : calibrated «2011두181-2» = deemed := by decide
theorem «2011두181-3_ok» : calibrated «2011두181-3» = deemed := by decide
theorem «2013두9779-1_ok» : calibrated «2013두9779-1» = deemed := by decide
theorem «2013두16982-1_ok» : calibrated «2013두16982-1» = deemed := by decide
theorem «2013두16982-2_ok» : calibrated «2013두16982-2» = deemed := by decide
theorem «2011두11099-1_ok» : calibrated «2011두11099-1» = notDeemed := by decide
theorem «2014두786-1_ok» : calibrated «2014두786-1» = notDeemed := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2003두5723-1_literal» : literal «2003두5723-1» = deemed := by decide
theorem «2003두13649-1_literal» : literal «2003두13649-1» = deemed := by decide
theorem «2003두4300-1_literal» : literal «2003두4300-1» = deemed := by decide
theorem «2003두4300-2_literal» : literal «2003두4300-2» = deemed := by decide
theorem «2004두7733-1_literal» : literal «2004두7733-1» = notDeemed := by decide
theorem «2004두7733-2_literal» : literal «2004두7733-2» = notDeemed := by decide
theorem «2004두13936-1_literal» : literal «2004두13936-1» = notDeemed := by decide
theorem «2005두14714-1_literal» : literal «2005두14714-1» = notDeemed := by decide
theorem «2004두11220-1_literal» : literal «2004두11220-1» = deemed := by decide
theorem «2004두11220-2_literal» : literal «2004두11220-2» = deemed := by decide
theorem «2004두11220-3_literal» : literal «2004두11220-3» = deemed := by decide
theorem «2004두11220-5_literal_fails» : literal «2004두11220-5» ≠ notDeemed := by decide
theorem «2005두10200-1_literal» : literal «2005두10200-1» = deemed := by decide
theorem «2005두10200-2_literal» : literal «2005두10200-2» = notDeemed := by decide
theorem «2005두10200-3_literal» : literal «2005두10200-3» = deemed := by decide
theorem «2007두15780-1_literal» : literal «2007두15780-1» = undetermined := by decide
theorem «2007두19331-1_literal» : literal «2007두19331-1» = deemed := by decide
theorem «2009두5404-1_literal» : literal «2009두5404-1» = undetermined := by decide
theorem «2010두24104-1_literal» : literal «2010두24104-1» = notDeemed := by decide
theorem «2009두21352-1_literal_fails» : literal «2009두21352-1» ≠ notDeemed := by decide
theorem «2007두17175-1_literal» : literal «2007두17175-1» = deemed := by decide
theorem «2007두17175-2_literal» : literal «2007두17175-2» = deemed := by decide
theorem «2011두8765-1_literal» : literal «2011두8765-1» = deemed := by decide
theorem «2011두8765-2_literal_fails» : literal «2011두8765-2» ≠ notDeemed := by decide
theorem «2012두8151-1_literal» : literal «2012두8151-1» = deemed := by decide
theorem «2010두24968-1_literal» : literal «2010두24968-1» = deemed := by decide
theorem «2010두24968-2_literal» : literal «2010두24968-2» = deemed := by decide
theorem «2011두181-1_literal» : literal «2011두181-1» = notDeemed := by decide
theorem «2011두181-2_literal» : literal «2011두181-2» = deemed := by decide
theorem «2011두181-3_literal» : literal «2011두181-3» = deemed := by decide
theorem «2013두9779-1_literal» : literal «2013두9779-1» = deemed := by decide
theorem «2013두16982-1_literal» : literal «2013두16982-1» = deemed := by decide
theorem «2013두16982-2_literal» : literal «2013두16982-2» = deemed := by decide
theorem «2011두11099-1_literal» : literal «2011두11099-1» = notDeemed := by decide
theorem «2014두786-1_literal» : literal «2014두786-1» = notDeemed := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2003두5723-1", «2003두5723-1», deemed),
  ("2003두13649-1", «2003두13649-1», deemed),
  ("2003두4300-1", «2003두4300-1», deemed),
  ("2003두4300-2", «2003두4300-2», deemed),
  ("2004두7733-1", «2004두7733-1», notDeemed),
  ("2004두7733-2", «2004두7733-2», notDeemed),
  ("2004두13936-1", «2004두13936-1», notDeemed),
  ("2005두14714-1", «2005두14714-1», notDeemed),
  ("2004두11220-1", «2004두11220-1», deemed),
  ("2004두11220-2", «2004두11220-2», deemed),
  ("2004두11220-3", «2004두11220-3», deemed),
  ("2004두11220-5", «2004두11220-5», notDeemed),
  ("2005두10200-1", «2005두10200-1», deemed),
  ("2005두10200-2", «2005두10200-2», notDeemed),
  ("2005두10200-3", «2005두10200-3», deemed),
  ("2007두15780-1", «2007두15780-1», undetermined),
  ("2007두19331-1", «2007두19331-1», deemed),
  ("2009두5404-1", «2009두5404-1», undetermined),
  ("2010두24104-1", «2010두24104-1», notDeemed),
  ("2009두21352-1", «2009두21352-1», notDeemed),
  ("2007두17175-1", «2007두17175-1», deemed),
  ("2007두17175-2", «2007두17175-2», deemed),
  ("2011두8765-1", «2011두8765-1», deemed),
  ("2011두8765-2", «2011두8765-2», notDeemed),
  ("2012두8151-1", «2012두8151-1», deemed),
  ("2010두24968-1", «2010두24968-1», deemed),
  ("2010두24968-2", «2010두24968-2», deemed),
  ("2011두181-1", «2011두181-1», notDeemed),
  ("2011두181-2", «2011두181-2», deemed),
  ("2011두181-3", «2011두181-3», deemed),
  ("2013두9779-1", «2013두9779-1», deemed),
  ("2013두16982-1", «2013두16982-1», deemed),
  ("2013두16982-2", «2013두16982-2», deemed),
  ("2011두11099-1", «2011두11099-1», notDeemed),
  ("2014두786-1", «2014두786-1», notDeemed)
]

end VJK.Gift.NomineeTrust.Calibration
