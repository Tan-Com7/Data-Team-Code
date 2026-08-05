SELECT tmvend.VendorAccount,
		tmvend.VendorName
FROM syndpdev001.dbo.tm_Vendor tmvend
LEFT JOIN TAN_MIS.dbo.BPC_VendAccountSourceInterface fovend 
ON tmvend.VendorAccount = fovend.VENDACCOUNT