 SELECT
        sum([COSTAMOUNTPOSTED]+ [COSTAMOUNTADJUSTMENT]) as  COST ,
        '2026-05-31' AS ASofDate
    FROM [PROJECT_1].[dbo].[Transaction_FO] with(nolock)
    WHERE 
     CompanyCode =  'dou7'
     and DATEPHYSICAL <= '2026-05-31'

  /* and DATEPHYSICAL <= 'END DATE' */