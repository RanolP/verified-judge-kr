import VerifiedJudgeKr.NTS.Penalty

/-!
# 가산세 정당한 사유 보정용 판례 (2000~2014년 선고)

`scripts/nts48/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Penalty.Calibration

open Verdict

/-- 98두17685-2 (선고 20000822). 전산장애로 납부서 발급이 지연되다 은행 마감 직전 담당공무원이 신고세액보다 4,561,150원 많은 금액을 임의 기재해 수기 발급한 탓에 부족액 인출이 사실상 불가능하여 당일 납부하지 못했고 다음날 오전 납부했다. 대법원은 의무해태를 탓할 수 없는 정당한 이유가 있다고 보아, 가산세 고지가 위법하다는 원심의 결론을 유지하고 피고의 상고를 기각했다. -/
def «98두17685-2» : Facts := { date := 19950613, penaltyType := some .latePayment, ignorance := some false, impossibility := some true, thirdParty := some true }

/-- 98두1253-2 (선고 20000908). 원고는 부산시청의 부당한 반출확인 스탬프 요구와 부산세관의 반출확인 지체로 기한을 넘겼다고 주장했다. 원심은 이를 인정할 증거가 없고, 시청의 요구는 시행규칙 제98조 제2항의 '반출사실을 증명하는 수입면장' 요구로서 적법하므로 정당한 사유가 없다고 보았으며, 대법원은 이를 정당하다고 하여 상고를 기각했다. -/
def «98두1253-2» : Facts := { date := 19960205, penaltyType := some .other, impossibility := some false, thirdParty := some true }

/-- 99두7876-2 (선고 20010130). 원고가 의뢰한 감정평가법인의 감정평가가 공정성과 합리성을 갖추지 못해 실지거래가액으로 볼 수 없는 이상, 그 잘못된 감정평가액에 따라 부가가치세를 적게 신고·납부한 데 정당한 사유가 없다고 보아 미달세액에 대한 가산세 부과를 정당하다고 한 원심을 유지했다. -/
def «99두7876-2» : Facts := { date := 20010130, penaltyType := some .underreport, thirdParty := some true }

/-- 2000두3788-4 (선고 20011113). 원고가 이 사건 토지를 비업무용 토지가 아니라고 보고 취득세를 신고한 것은 세법의 오해 등에 불과하여 정당한 사유가 없다는 원심 판단을 정당하다고 보아 취득세·농어촌특별세 가산세 부과를 유지했다. -/
def «2000두3788-4» : Facts := { date := 20011113, penaltyType := some .underreport, ignorance := some true }

/-- 2000두5081-4 (선고 20011113). 과세특례 적용 여부는 법 제25조에 따라 결정되고 별도 처분을 요하지 않으므로, 과세관청으로부터 전환 통지를 받지 못했다는 사유만으로는 정당한 사유가 없다고 본 원심을 지지했다. 뒤늦은 포기신고에 피고가 조치하지 않았다거나 원고가 영세사업자라는 사정도 달리 볼 사유가 아니라고 했다. -/
def «2000두5081-4» : Facts := { date := 19970630, penaltyType := some .underreport, reliance := some false }

/-- 2000두1652-4 (선고 20020208). 원심은 해당 기본통칙이 교회·사찰 자체에 관한 것으로 신도회인 원고에 대한 공적 견해 표명으로 볼 수 없고, 원고가 이를 오해·신뢰해 양도소득세 신고납부의무를 불이행했어도 정당한 사유가 없다고 보았다. 대법원은 법령의 부지·오인은 정당한 사유가 아니라는 법리에 따라 원심을 지지했다(신고·납부불성실 가산세). -/
def «2000두1652-4» : Facts := { date := 20020208, penaltyType := some .underreport, ignorance := some true, reliance := some false }

/-- 99두1861-4 (선고 20020329). 원고는 1989~1992년 귀속 종합소득세 수입금액 상당 부분을 누락해 과소 신고했고 피고는 경정하면서 기장불성실·납부불성실 가산세를 부과했다. 대법원은 과세협의에 따른 기준수입금액 이상 신고로 세무조사가 배제된다고 생각했다는 것만으로는 정당한 사유가 없다는 원심을 지지했다. -/
def «99두1861-4» : Facts := { date := 20020329, penaltyType := some .underreport, reliance := some false }

/-- 2000두5944-4 (선고 20020412). 원고가 취득시기를 잘못 판단해 납부할 세액이 없다고 오해하여 신고·납부의무를 불이행한 것은 정당한 사유가 아니고, 설령 피고 소속 공무원의 잘못된 조언에 따른 것이라도 달리 볼 수 없다는 원심을 지지했다. -/
def «2000두5944-4» : Facts := { date := 20020412, penaltyType := some .underreport, ignorance := some true, reliance := some false }

/-- 2002두66-1 (선고 20020823). 원심은 부칙 경과규정상 종전처럼 비과세로 이해할 여지가 상당했고, 회계법인 자문·세무조정을 받아 비과세 신고했으며, 피고도 해석에 확실한 견해가 없었고, 1990·1991년분을 제척기간 임박해 부과해 638일분 무납부가산세를 지우는 것이 가혹하다는 점 등을 종합해 정당한 사유를 인정했다. 대법원은 이를 수긍해 피고 상고를 기각했다(환송 후 판결). -/
def «2002두66-1» : Facts := { date := 20020823, penaltyType := some .underreport, ignorance := some false, dispute := some true, thirdParty := some false }

/-- 2001두9370-3 (선고 20020904). 원고가 면세사업으로 알고 신고하지 않은 것은 관계 법령을 잘못 해석한 데 기인하고, 과세관청이 면세사업자등록증을 교부하고 수년간 면세사업자 신고를 받아들였다는 사정만으로는 정당한 사유가 없다는 원심을 지지했다. -/
def «2001두9370-3» : Facts := { date := 20020904, penaltyType := some .underreport, ignorance := some true, reliance := some false }

/-- 2001두1918-3 (선고 20021113). 도로가액을 법정기부금으로 잘못 판단한 것은 단순한 법령의 부지·오인이고, 국세청 예규(법인 22601-2447)가 이 사건에도 적용된다고 오해했더라도 정당한 사유가 없다는 원심을 지지했다. -/
def «2001두1918-3» : Facts := { date := 20021113, penaltyType := some .underreport, ignorance := some true, reliance := some false }

/-- 2001두4689-2 (선고 20021113). 원심은 손익 귀속시기 법규의 해석 곤란, 피고가 장기간 문제삼지 않다가 4개 사업연도를 일시에 경정한 점, 익금 총액에 차이가 없는 점 등을 들어 정당한 사유를 인정했다. 대법원은 원고 나름의 해석에 따른 귀속시기 오판은 단순한 법령의 부지 내지 오해에 불과하고 소득금액에 현격한 차이가 있으며, 피고가 장기간 문제삼지 않았다는 사정 등으로 달리 볼 수 없다 -/
def «2001두4689-2» : Facts := { date := 20021113, penaltyType := some .underreport, ignorance := some true, dispute := some false, reliance := some false }

/-- 2001두7886-2 (선고 20030110). 원고가 비공식 자문에서 과세대상이 아니라는 응답을 받고 신고하지 않으면서 출연재산명세서 등을 제출했고 세무당국도 감사원 시정요구 전까지 부과하지 않았더라도, 그 사정만으로는 정당한 사유가 없다는 원심을 지지했다. -/
def «2001두7886-2» : Facts := { date := 20030110, penaltyType := some .underreport, reliance := some false }

/-- 2002두10643-2 (선고 20040226). 원고가 법인세법 등 관련 법령을 잘 알지 못해 간접외국납부세액공제를 하지 않고 신고한 것은 법령의 부지 또는 착오에 불과하여 정당한 사유가 없다는 원심을 지지했다. -/
def «2002두10643-2» : Facts := { date := 20040226, penaltyType := some .underreport, ignorance := some true }

/-- 2002두10780-1 (선고 20040624). 원심은 전문 개정 후에도 1차 개정법 부칙 경과규정이 존속한다고 해석할 여지, 신고 당시 바로 부과했으면 가산세가 크지 않았을 점, 사업시행인가 당시 면제 신뢰 등을 들어 정당한 사유를 인정했다. 대법원은 면세요건은 양도시기 기준이고 전문 개정으로 종전 부칙도 실효되므로, 자기 나름의 해석으로 면제된다고 판단한 것은 단순한 법령의 부지 내지 오해이고, 확정 -/
def «2002두10780-1» : Facts := { date := 20040624, penaltyType := some .latePayment, ignorance := some true, dispute := some false }

/-- 2003두10350-2 (선고 20040924). 원고는 시행령 해석에 관해 과세관청 스스로도 논란이 있었으므로 정당한 사유가 있고 가산세 부과가 신의칙에 반한다고 주장했다. 원심은 법령의 부지·오인은 정당한 사유가 아니라는 법리에 따라 이를 배척했고, 대법원은 이를 수긍했다. -/
def «2003두10350-2» : Facts := { date := 20040924, penaltyType := some .underreport, ignorance := some true, dispute := some false }

/-- 2004두930-2 (선고 20051125). 상속세 신고는 원고들이 아닌 유언집행자들이 했고, 유언집행에 필요한 범위에서 유언집행자의 관리처분권이 상속인보다 우선하며, 신고 당시 장학기금 출연 유언의 효력이 미확정(유언무효 판결은 1999. 9. 3. 확정)이었다. 따라서 원고들에게 출연분을 과세가액에 포함해 신고기한(1993. 4. 29.)까지 신고·납부할 것을 기대하기 무리라며, 가산세 부과 부분 -/
def «2004두930-2» : Facts := { date := 19930429, penaltyType := some .underreport, impossibility := some true }

/-- 2005두3714-3 (선고 20061026). 명문 규정이 있음에도 원고들이 임의로 이를 무효라고 주장하며 이후 고시된 개별공시지가를 적용해 상속세를 적게 납부한 것은 정당한 사유가 아니라는 원심을 지지했다. -/
def «2005두3714-3» : Facts := { date := 20061026, penaltyType := some .latePayment, ignorance := some true }

/-- 2005두10545-2 (선고 20070426). 단순한 조세법령의 부지 또는 착오로 특별부가세 과세표준 신고를 누락한 것에 불과하여 정당한 사유가 없다는 원심을 지지했다. -/
def «2005두10545-2» : Facts := { date := 20070426, penaltyType := some .underreport, ignorance := some true }

/-- 2007두2524-2 (선고 20080201). 조기환급신고 이전에 이미 해당 매입세액을 불공제한다는 국세청·재정경제부 예규가 있었고 원고 스스로 회계상 이를 토지 취득가액에 계상한 점에 비추어, 환급신고는 시행령 규정에 대한 착오나 오해에 기인한 것으로 정당한 사유가 아니라는 원심을 지지했다. -/
def «2007두2524-2» : Facts := { date := 20080201, penaltyType := some .underreport, ignorance := some true, reliance := some false }

/-- 2006두17840-2 (선고 20081211). 원고는 포합주식 취득가액을 청산소득에 포함해 법인세를 신고·납부한 뒤 비과세 여부를 다투었고 제1심과 항소심의 견해가 나뉘었다. 이는 사실오인이나 법률의 부지·오해가 아니라 세법 해석의 어려움에 기인하며, 비과세 판결 확정 후 피고가 곧바로 입장을 바꿔 농어촌특별세와 미납부가산세까지 부과하는 것은 지나치게 가혹하다는 원심 판단을 수긍해 피고 상고를 기각했다 -/
def «2006두17840-2» : Facts := { date := 20081211, penaltyType := some .latePayment, ignorance := some false, dispute := some true }

/-- 2008두2330-3 (선고 20110210). 차액은 원칙적으로 평가손익으로 해석되고, 국세청장이 신고 전에 이미 차액을 계상하지 않는다고 해석하고 있었으며, 그와 같은 회계관행도 없었으므로 원고의 회계처리는 법률의 부지나 오해에 따른 것일 뿐 정당한 사유가 없다는 원심을 지지했다. -/
def «2008두2330-3» : Facts := { date := 20110210, penaltyType := some .underreport, ignorance := some true, dispute := some false, reliance := some false }

/-- 2010두16622-1 (선고 20110428). 원심은 주사업장 총괄납부승인을 받아 세액을 모두 납부했고 직원 실수로 행정력이 과도하게 소모되지 않았다는 등의 이유로 정당한 사유를 인정했다. 대법원은 과소신고가 원고의 전산시스템 운영상 잘못에서 비롯되어 주의했다면 예방할 수 있었고, 정보통신 대기업으로서 책임은 스스로 져야 하며, 누락액이 1,915억 원 넘는 거액이어서 확인했다면 발견할 수 있었다는 점 -/
def «2010두16622-1» : Facts := { date := 20061231, penaltyType := some .underreport, ignorance := some false, impossibility := some false, thirdParty := some true }

/-- 2008두12986-2 (선고 20110513). 사업장폐기물 처리용역이 면세대상이 아님에도 착오로 면세대상이라고 보아 신고·납부하지 않은 것은 정당한 사유가 아니라는 원심을 지지했다. -/
def «2008두12986-2» : Facts := { date := 20110513, penaltyType := some .underreport, ignorance := some true }

/-- 2008두12986-3 (선고 20110513). 원고 주장대로 계산서를 교부했더라도 계산서와 세금계산서는 기재사항·기능이 달라 세금계산서 교부의무를 실질적으로 이행했다고 볼 수 없어 정당한 사유가 없다는 원심을 수긍했다. -/
def «2008두12986-3» : Facts := { date := 20110513, penaltyType := some .invoice, ignorance := some true }

/-- 2013두1829-2 (선고 20130523). 원고가 토지를 양도해 소득을 실현했음에도 법인세를 신고·납부하지 않은 것은 시행령 제2조 제2항에 대한 법률적 부지나 오해에 불과하여 정당한 사유가 아니라는 원심을 지지했다. -/
def «2013두1829-2» : Facts := { date := 20130523, penaltyType := some .underreport, ignorance := some true }

theorem «98두17685-2_ok» : calibrated «98두17685-2» = noPenalty := by decide
theorem «98두1253-2_ok» : calibrated «98두1253-2» = penalty := by decide
theorem «99두7876-2_ok» : calibrated «99두7876-2» = penalty := by decide
theorem «2000두3788-4_ok» : calibrated «2000두3788-4» = penalty := by decide
theorem «2000두5081-4_ok» : calibrated «2000두5081-4» = penalty := by decide
theorem «2000두1652-4_ok» : calibrated «2000두1652-4» = penalty := by decide
theorem «99두1861-4_ok» : calibrated «99두1861-4» = penalty := by decide
theorem «2000두5944-4_ok» : calibrated «2000두5944-4» = penalty := by decide
theorem «2002두66-1_ok» : calibrated «2002두66-1» = noPenalty := by decide
theorem «2001두9370-3_ok» : calibrated «2001두9370-3» = penalty := by decide
theorem «2001두1918-3_ok» : calibrated «2001두1918-3» = penalty := by decide
theorem «2001두4689-2_ok» : calibrated «2001두4689-2» = penalty := by decide
theorem «2001두7886-2_ok» : calibrated «2001두7886-2» = penalty := by decide
theorem «2002두10643-2_ok» : calibrated «2002두10643-2» = penalty := by decide
theorem «2002두10780-1_ok» : calibrated «2002두10780-1» = penalty := by decide
theorem «2003두10350-2_ok» : calibrated «2003두10350-2» = penalty := by decide
theorem «2004두930-2_ok» : calibrated «2004두930-2» = noPenalty := by decide
theorem «2005두3714-3_ok» : calibrated «2005두3714-3» = penalty := by decide
theorem «2005두10545-2_ok» : calibrated «2005두10545-2» = penalty := by decide
theorem «2007두2524-2_ok» : calibrated «2007두2524-2» = penalty := by decide
theorem «2006두17840-2_ok» : calibrated «2006두17840-2» = noPenalty := by decide
theorem «2008두2330-3_ok» : calibrated «2008두2330-3» = penalty := by decide
theorem «2010두16622-1_ok» : calibrated «2010두16622-1» = penalty := by decide
theorem «2008두12986-2_ok» : calibrated «2008두12986-2» = penalty := by decide
theorem «2008두12986-3_ok» : calibrated «2008두12986-3» = penalty := by decide
theorem «2013두1829-2_ok» : calibrated «2013두1829-2» = penalty := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두17685-2_literal_fails» : literal «98두17685-2» ≠ noPenalty := by decide
theorem «98두1253-2_literal» : literal «98두1253-2» = penalty := by decide
theorem «99두7876-2_literal» : literal «99두7876-2» = penalty := by decide
theorem «2000두3788-4_literal» : literal «2000두3788-4» = penalty := by decide
theorem «2000두5081-4_literal» : literal «2000두5081-4» = penalty := by decide
theorem «2000두1652-4_literal» : literal «2000두1652-4» = penalty := by decide
theorem «99두1861-4_literal» : literal «99두1861-4» = penalty := by decide
theorem «2000두5944-4_literal» : literal «2000두5944-4» = penalty := by decide
theorem «2002두66-1_literal_fails» : literal «2002두66-1» ≠ noPenalty := by decide
theorem «2001두9370-3_literal» : literal «2001두9370-3» = penalty := by decide
theorem «2001두1918-3_literal» : literal «2001두1918-3» = penalty := by decide
theorem «2001두4689-2_literal» : literal «2001두4689-2» = penalty := by decide
theorem «2001두7886-2_literal» : literal «2001두7886-2» = penalty := by decide
theorem «2002두10643-2_literal» : literal «2002두10643-2» = penalty := by decide
theorem «2002두10780-1_literal» : literal «2002두10780-1» = penalty := by decide
theorem «2003두10350-2_literal» : literal «2003두10350-2» = penalty := by decide
theorem «2004두930-2_literal_fails» : literal «2004두930-2» ≠ noPenalty := by decide
theorem «2005두3714-3_literal» : literal «2005두3714-3» = penalty := by decide
theorem «2005두10545-2_literal» : literal «2005두10545-2» = penalty := by decide
theorem «2007두2524-2_literal» : literal «2007두2524-2» = penalty := by decide
theorem «2006두17840-2_literal» : literal «2006두17840-2» = noPenalty := by decide
theorem «2008두2330-3_literal» : literal «2008두2330-3» = penalty := by decide
theorem «2010두16622-1_literal» : literal «2010두16622-1» = penalty := by decide
theorem «2008두12986-2_literal» : literal «2008두12986-2» = penalty := by decide
theorem «2008두12986-3_literal» : literal «2008두12986-3» = penalty := by decide
theorem «2013두1829-2_literal» : literal «2013두1829-2» = penalty := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두17685-2", «98두17685-2», noPenalty),
  ("98두1253-2", «98두1253-2», penalty),
  ("99두7876-2", «99두7876-2», penalty),
  ("2000두3788-4", «2000두3788-4», penalty),
  ("2000두5081-4", «2000두5081-4», penalty),
  ("2000두1652-4", «2000두1652-4», penalty),
  ("99두1861-4", «99두1861-4», penalty),
  ("2000두5944-4", «2000두5944-4», penalty),
  ("2002두66-1", «2002두66-1», noPenalty),
  ("2001두9370-3", «2001두9370-3», penalty),
  ("2001두1918-3", «2001두1918-3», penalty),
  ("2001두4689-2", «2001두4689-2», penalty),
  ("2001두7886-2", «2001두7886-2», penalty),
  ("2002두10643-2", «2002두10643-2», penalty),
  ("2002두10780-1", «2002두10780-1», penalty),
  ("2003두10350-2", «2003두10350-2», penalty),
  ("2004두930-2", «2004두930-2», noPenalty),
  ("2005두3714-3", «2005두3714-3», penalty),
  ("2005두10545-2", «2005두10545-2», penalty),
  ("2007두2524-2", «2007두2524-2», penalty),
  ("2006두17840-2", «2006두17840-2», noPenalty),
  ("2008두2330-3", «2008두2330-3», penalty),
  ("2010두16622-1", «2010두16622-1», penalty),
  ("2008두12986-2", «2008두12986-2», penalty),
  ("2008두12986-3", «2008두12986-3», penalty),
  ("2013두1829-2", «2013두1829-2», penalty)
]

end VJK.NTS.Penalty.Calibration
