SELECT top (1000) ItemId, ItemName, CategoryName, SubCategoryName, [Model/Series], Brand, IS_Promotion, IS_Demo_Product, IS_Gaming, IS_Smartphone, IS_Mobile, IS_iPhone, IS_Galaxy, 
                  IS_iPad, IS_Tablet, IS_Watch, IS_Applewatch, IS_AirPod, IS_HeadSet, IS_HeadPhone, IS_EarPhone, IS_Earcap, IS_Mouse, IS_Keyboard, IS_Software, IS_AppleCare, 
                  IS_Insurance, IS_Care, IS_Playstation, IS_NintendoSwitch, IS_Nintendo_SwitchG, IS_PC, IS_iMac, IS_Desktop, IS_Computer, IS_Notebook, IS_Macbook, IS_GraphicCard, 
                  IS_PowerSupply, IS_Mainboard, IS_RAM, IS_CPU, IS_Cooling, IS_Harddisk, IS_Camera, IS_Adapter, IS_Charger, IS_PowerBank, IS_Case, IS_Casing, IS_Protect, IS_Bumper, 
                  IS_film, IS_Monitor, IS_Printer, IS_Toner, IS_Cartridge, IS_Cable, IS_USB, IS_Speaker, IS_Gadget, IS_Accessory, IS_Sim, IS_Flashdrive, IS_SD, IS_Card, IS_Microphone, 
                  IS_Buletooth, IS_Battery, IS_Pin, IS_Strap, IS_Stand, IS_Dock, Sale_Type, Product_Dimension, Product_Purpose, Main_Product_Dimension, 
                  CASE WHEN aaa.Main_Product_Dimension = 'Smart Phone' AND (aaa.IS_Adapter = 1 OR
                  aaa.IS_Charger = 1) THEN 'Smart Phone Adapter/Charger' WHEN aaa.Main_Product_Dimension = 'Smart Phone' AND (aaa.IS_Case = 1 OR
                  aaa.IS_Casing = 1 OR
                  aaa.IS_Protect = 1 OR
                  aaa.IS_Bumper = 1) THEN 'Smart Phone Case' WHEN aaa.Main_Product_Dimension = 'Smart Phone' AND (aaa.IS_film = 1) 
                  THEN 'Smart Phone Film' WHEN aaa.Main_Product_Dimension = 'Smart Phone' AND (aaa.IS_Cable = 1) 
                  THEN 'Smart Phone Cable' WHEN aaa.Main_Product_Dimension = 'Smart Phone' AND (aaa.IS_AppleCare = 1 OR
                  aaa.IS_Insurance = 1 OR
                  aaa.IS_Care = 1) THEN 'Smart Phone Insurance' WHEN aaa.Main_Product_Dimension = 'Smart Phone' AND (aaa.IS_Pin = 1 OR
                  aaa.IS_Strap = 1 OR
                  aaa.IS_stand = 1 OR
                  aaa.IS_Dock = 1 OR
                  aaa.IS_Accessory = 1) 
                  THEN 'Smart Phone Other Accessory' WHEN aaa.Main_Product_Dimension = 'Smart Phone' THEN 'Smart Phone Main&Other' WHEN aaa.Main_Product_Dimension = 'Tablet' AND
                   (aaa.IS_Adapter = 1 OR
                  aaa.IS_Charger = 1) THEN 'Tablet Adapter/Charger' WHEN aaa.Main_Product_Dimension = 'Tablet' AND (aaa.IS_Case = 1 OR
                  aaa.IS_Casing = 1 OR
                  aaa.IS_Protect = 1 OR
                  aaa.IS_Bumper = 1) THEN 'Tablet Case' WHEN aaa.Main_Product_Dimension = 'Tablet' AND (aaa.IS_film = 1) 
                  THEN 'Tablet Film' WHEN aaa.Main_Product_Dimension = 'Tablet' AND (aaa.IS_Cable = 1) THEN 'Tablet Cable' WHEN aaa.Main_Product_Dimension = 'Tablet' AND 
                  (aaa.IS_AppleCare = 1 OR
                  aaa.IS_Insurance = 1 OR
                  aaa.IS_Care = 1) THEN 'Tablet Insurance' WHEN aaa.Main_Product_Dimension = 'Tablet' AND (aaa.IS_Pin = 1 OR
                  aaa.IS_Strap = 1 OR
                  aaa.IS_stand = 1 OR
                  aaa.IS_Dock = 1 OR
                  aaa.IS_Accessory = 1) 
                  THEN 'Tablet Other Accessory' WHEN aaa.Main_Product_Dimension = 'Tablet' THEN 'Tablet Main&Other' WHEN aaa.Main_Product_Dimension = 'Smart Watch' AND 
                  (aaa.IS_Adapter = 1 OR
                  aaa.IS_Charger = 1) THEN 'Smart Watch Adapter/Charger' WHEN aaa.Main_Product_Dimension = 'Smart Watch' AND (aaa.IS_Case = 1 OR
                  aaa.IS_Casing = 1 OR
                  aaa.IS_Protect = 1 OR
                  aaa.IS_Bumper = 1) THEN 'Smart Watch Case' WHEN aaa.Main_Product_Dimension = 'Smart Watch' AND (aaa.IS_film = 1) 
                  THEN 'Smart Watch Film' WHEN aaa.Main_Product_Dimension = 'Smart Watch' AND (aaa.IS_AppleCare = 1 OR
                  aaa.IS_Insurance = 1 OR
                  aaa.IS_Care = 1) THEN 'Smart Watch Insurance' WHEN aaa.Main_Product_Dimension = 'Smart Watch' AND (aaa.IS_Pin = 1 OR
                  aaa.IS_Strap = 1 OR
                  aaa.IS_stand = 1 OR
                  aaa.IS_Dock = 1 OR
                  aaa.IS_Accessory = 1) 
                  THEN 'Smart Watch Other Accessory' WHEN aaa.Main_Product_Dimension = 'Smart Watch' THEN 'Smart Watch Main&Other' WHEN aaa.Main_Product_Dimension = 'HeadSet&Earpiece'
                   AND (aaa.IS_Adapter = 1 OR
                  aaa.IS_Charger = 1) THEN 'HeadSet&Earpiece Adapter/Charger' WHEN aaa.Main_Product_Dimension = 'HeadSet&Earpiece' AND (aaa.IS_Case = 1 OR
                  aaa.IS_Casing = 1 OR
                  aaa.IS_Protect = 1 OR
                  aaa.IS_Bumper = 1) 
                  THEN 'HeadSet&Earpiece Case' WHEN aaa.Main_Product_Dimension = 'HeadSet&Earpiece' THEN 'HeadSet&Earpiece Main&Other' WHEN aaa.Main_Product_Dimension = 'Mouse&Keyboard'
                   AND (aaa.IS_Mouse = 1 AND aaa.IS_Keyboard = 0) THEN 'Mouse' WHEN aaa.Main_Product_Dimension = 'Mouse&Keyboard' AND (aaa.IS_Mouse = 0 AND aaa.IS_Keyboard = 1) 
                  THEN 'Keyboard' WHEN aaa.Main_Product_Dimension = 'Mouse&Keyboard' AND (aaa.IS_Mouse = 1 AND aaa.IS_Keyboard = 1) 
                  THEN 'Bundle Mouse&Keyboard' WHEN aaa.Main_Product_Dimension = 'Software' THEN 'Software' WHEN aaa.Main_Product_Dimension = 'Insurance' THEN 'Insurance' WHEN
                   aaa.Main_Product_Dimension = 'Console Gaming' THEN 'Console Gaming' WHEN aaa.Main_Product_Dimension = 'PC' THEN aaa.Product_Purpose + '-' + aaa.Main_Product_Dimension
                   WHEN aaa.Main_Product_Dimension = 'Notebook' THEN aaa.Product_Purpose + '-' + aaa.Main_Product_Dimension WHEN aaa.Main_Product_Dimension = 'PC&Notebook Component'
                   AND aaa.IS_GraphicCard = 1 THEN 'GraphicCard' WHEN aaa.Main_Product_Dimension = 'PC&Notebook Component' AND 
                  aaa.IS_PowerSupply = 1 THEN 'PowerSupply' WHEN aaa.Main_Product_Dimension = 'PC&Notebook Component' AND 
                  aaa.IS_Mainboard = 1 THEN 'Mainboard' WHEN aaa.Main_Product_Dimension = 'PC&Notebook Component' AND 
                  aaa.IS_RAM = 1 THEN 'RAM' WHEN aaa.Main_Product_Dimension = 'PC&Notebook Component' AND 
                  aaa.IS_CPU = 1 THEN 'CPU' WHEN aaa.Main_Product_Dimension = 'PC&Notebook Component' AND 
                  aaa.IS_Cooling = 1 THEN 'Cooling System' ELSE aaa.Main_Product_Dimension END AS Sub_Product_Dimension
FROM     (SELECT ItemId, ItemName, CategoryName, SubCategoryName, [Model/Series], Brand, IS_Promotion, IS_Demo_Product, IS_Gaming, IS_Smartphone, IS_Mobile, IS_iPhone, 
                                    IS_Galaxy, IS_iPad, IS_Tablet, IS_Watch, IS_Applewatch, IS_AirPod, IS_HeadSet, IS_HeadPhone, IS_EarPhone, IS_Earcap, IS_Mouse, IS_Keyboard, IS_Software, 
                                    IS_AppleCare, IS_Insurance, IS_Care, IS_Playstation, IS_NintendoSwitch, IS_Nintendo_SwitchG, IS_PC, IS_iMac, IS_Desktop, IS_Computer, IS_Notebook, 
                                    IS_Macbook, IS_GraphicCard, IS_PowerSupply, IS_Mainboard, IS_RAM, IS_CPU, IS_Cooling, IS_Harddisk, IS_Camera, IS_Adapter, IS_Charger, IS_PowerBank, 
                                    IS_Case, IS_Casing, IS_Protect, IS_Bumper, IS_film, IS_Monitor, IS_Printer, IS_Toner, IS_Cartridge, IS_Cable, IS_USB, IS_Speaker, IS_Gadget, IS_Accessory, IS_Sim, 
                                    IS_Flashdrive, IS_SD, IS_Card, IS_Microphone, IS_Buletooth, IS_Battery, IS_Pin, IS_Strap, IS_Stand, IS_Dock, 
                                    CASE WHEN aa.IS_Promotion = 1 THEN 'Promotion Sale' ELSE 'Normal Sale' END AS Sale_Type, 
                                    CASE WHEN aa.IS_Demo_Product = 1 THEN 'Demo Product' ELSE 'Normal Product' END AS Product_Dimension, 
                                    CASE WHEN aa.IS_Gaming = 1 THEN 'Gaming' ELSE 'Ordinary' END AS Product_Purpose, CASE WHEN aa.IS_Smartphone = 1 OR
                                    aa.IS_Mobile = 1 OR
                                    aa.IS_Galaxy = 1 OR
                                    aa.IS_iPhone = 1 THEN 'Smart Phone' WHEN aa.IS_iPad = 1 OR
                                    aa.IS_Tablet = 1 THEN 'Tablet' WHEN aa.IS_Watch = 1 THEN 'Smart Watch' WHEN aa.IS_AirPod = 1 OR
                                    aa.IS_HeadSet = 1 OR
                                    aa.IS_HeadPhone = 1 THEN 'HeadSet&Earpiece' WHEN aa.IS_Mouse = 1 OR
                                    IS_Keyboard = 1 THEN 'Mouse&Keyboard' WHEN aa.IS_Software = 1 THEN 'Software' WHEN aa.IS_AppleCare = 1 OR
                                    aa.IS_Insurance = 1 OR
                                    aa.IS_Care = 1 THEN 'Insurance' WHEN aa.IS_Nintendo_SwitchG = 1 OR
                                    aa.IS_NintendoSwitch = 1 OR
                                    aa.IS_Playstation = 1 THEN 'Console Gaming' WHEN (aa.IS_iMac = 1 OR
                                    aa.IS_PC = 1 OR
                                    aa.IS_Desktop = 1 OR
                                    aa.is_computer = 1) AND (aa.IS_Notebook = 0 OR
                                    aa.IS_macbook = 0) THEN 'PC' WHEN (aa.IS_iMac = 0 OR
                                    aa.IS_PC = 0 OR
                                    aa.IS_Desktop = 0 OR
                                    aa.is_computer = 0) AND (aa.IS_Notebook = 1 OR
                                    aa.IS_macbook = 1) THEN 'Notebook' WHEN aa.IS_GraphicCard = 1 OR
                                    aa.IS_PowerSupply = 1 OR
                                    aa.IS_Mainboard = 1 OR
                                    aa.IS_RAM = 1 OR
                                    aa.IS_CPU = 1 OR
                                    aa.IS_Cooling = 1 OR
                                    aa.IS_Harddisk = 1 THEN 'PC&Notebook Component' WHEN aa.IS_Camera = 1 THEN 'Camera' WHEN aa.IS_Adapter = 1 OR
                                    aa.IS_Charger = 1 OR
                                    aa.IS_PowerBank = 1 THEN 'Adapter/Charger/Powerbank' ELSE 'Accessory and Others' END AS Main_Product_Dimension
                  FROM      (SELECT ItemId, ItemName, CategoryName, SubCategoryName, [Model/Series], Brand, CASE WHEN a.ItemName LIKE '%promo%' OR
                                                       a.CategoryName LIKE '%promo%' OR
                                                       a.SubCategoryName LIKE '%promo%' THEN 1 ELSE 0 END AS IS_Promotion, CASE WHEN a.ItemName LIKE '%demo%' OR
                                                       a.CategoryName LIKE '%demo%' OR
                                                       a.SubCategoryName LIKE '%demo%' THEN 1 ELSE 0 END AS IS_Demo_Product, CASE WHEN a.ItemName LIKE '%gaming%' OR
                                                       a.CategoryName LIKE '%gaming%' OR
                                                       a.SubCategoryName LIKE '%gaming%' THEN 1 ELSE 0 END AS IS_Gaming, CASE WHEN a.ItemName LIKE '%smartphone%' OR
                                                       a.CategoryName LIKE '%smartphone%' OR
                                                       a.SubCategoryName LIKE '%smartphone%' THEN 1 ELSE 0 END AS IS_Smartphone, CASE WHEN a.ItemName LIKE '%mobile%' OR
                                                       a.CategoryName LIKE '%mobile%' OR
                                                       a.SubCategoryName LIKE '%mobile%' THEN 1 ELSE 0 END AS IS_Mobile, CASE WHEN a.ItemName LIKE '%iphone%' OR
                                                       a.CategoryName LIKE '%iphone%' OR
                                                       a.SubCategoryName LIKE '%iphone%' THEN 1 ELSE 0 END AS IS_iPhone, CASE WHEN a.ItemName LIKE '%galaxy%' OR
                                                       a.CategoryName LIKE '%galaxy%' OR
                                                       a.SubCategoryName LIKE '%galaxy%' THEN 1 ELSE 0 END AS IS_Galaxy, CASE WHEN a.ItemName LIKE '%ipad%' OR
                                                       a.CategoryName LIKE '%ipad%' OR
                                                       a.SubCategoryName LIKE '%ipad%' THEN 1 ELSE 0 END AS IS_iPad, CASE WHEN a.ItemName LIKE '%tablet%' OR
                                                       a.CategoryName LIKE '%tablet%' OR
                                                       a.SubCategoryName LIKE '%tablet%' THEN 1 ELSE 0 END AS IS_Tablet, CASE WHEN a.ItemName LIKE '%watch%' OR
                                                       a.CategoryName LIKE '%watch%' OR
                                                       a.SubCategoryName LIKE '%watch%' THEN 1 ELSE 0 END AS IS_Watch, CASE WHEN a.ItemName LIKE '%apple watch%' OR
                                                       a.CategoryName LIKE '%apple watch%' OR
                                                       a.SubCategoryName LIKE '%apple watch%' OR
                                                       a.ItemName LIKE '%applewatch%' OR
                                                       a.CategoryName LIKE '%applewatch%' OR
                                                       a.SubCategoryName LIKE '%applewatch%' THEN 1 ELSE 0 END AS IS_Applewatch, CASE WHEN a.ItemName LIKE '%airpod%' OR
                                                       a.CategoryName LIKE '%airpod%' OR
                                                       a.SubCategoryName LIKE '%airpod%' THEN 1 ELSE 0 END AS IS_AirPod, CASE WHEN a.ItemName LIKE '%headset%' OR
                                                       a.CategoryName LIKE '%headset%' OR
                                                       a.SubCategoryName LIKE '%headset%' THEN 1 ELSE 0 END AS IS_HeadSet, CASE WHEN a.ItemName LIKE '%headphone%' OR
                                                       a.CategoryName LIKE '%headphone%' OR
                                                       a.SubCategoryName LIKE '%headphone%' OR
                                                       a.ItemName LIKE '%head phone%' OR
                                                       a.CategoryName LIKE '%head phone%' OR
                                                       a.SubCategoryName LIKE '%head phone%' THEN 1 ELSE 0 END AS IS_HeadPhone, CASE WHEN a.ItemName LIKE '%earphon%' OR
                                                       a.CategoryName LIKE '%earphon%' OR
                                                       a.SubCategoryName LIKE '%earphon%' THEN 1 ELSE 0 END AS IS_EarPhone, CASE WHEN a.ItemName LIKE '%earcap%' OR
                                                       a.CategoryName LIKE '%earcap%' OR
                                                       a.SubCategoryName LIKE '%earcap%' THEN 1 ELSE 0 END AS IS_Earcap, CASE WHEN a.ItemName LIKE '%mouse%' OR
                                                       a.CategoryName LIKE '%mouse%' OR
                                                       a.SubCategoryName LIKE '%mouse%' THEN 1 ELSE 0 END AS IS_Mouse, CASE WHEN a.ItemName LIKE '%keyboard%' OR
                                                       a.CategoryName LIKE '%keyboard%' OR
                                                       a.SubCategoryName LIKE '%keyboard%' THEN 1 ELSE 0 END AS IS_Keyboard, CASE WHEN a.ItemName LIKE '%software%' OR
                                                       a.CategoryName LIKE '%software%' OR
                                                       a.SubCategoryName LIKE '%software%' THEN 1 ELSE 0 END AS IS_Software, CASE WHEN a.ItemName LIKE '%apple care%' OR
                                                       a.CategoryName LIKE '%apple care%' OR
                                                       a.SubCategoryName LIKE '%apple care%' THEN 1 ELSE 0 END AS IS_AppleCare, CASE WHEN a.ItemName LIKE '%insurance%' OR
                                                       a.CategoryName LIKE '%insurance%' OR
                                                       a.SubCategoryName LIKE '%insurance%' THEN 1 ELSE 0 END AS IS_Insurance, CASE WHEN a.ItemName LIKE '%care%' OR
                                                       a.CategoryName LIKE '%care%' OR
                                                       a.SubCategoryName LIKE '%care%' THEN 1 ELSE 0 END AS IS_Care, CASE WHEN a.ItemName LIKE '%playstation%' OR
                                                       a.CategoryName LIKE '%playstation%' OR
                                                       a.SubCategoryName LIKE '%playstation%' THEN 1 ELSE 0 END AS IS_Playstation, CASE WHEN a.ItemName LIKE '%nintendo switch%' OR
                                                       a.CategoryName LIKE '%nintendo switch%' OR
                                                       a.SubCategoryName LIKE '%nintendo switch%' THEN 1 ELSE 0 END AS IS_NintendoSwitch, CASE WHEN a.ItemName LIKE '%switch-g%' OR
                                                       a.CategoryName LIKE '%switch-g%' OR
                                                       a.SubCategoryName LIKE '%switch-g%' THEN 1 ELSE 0 END AS IS_Nintendo_SwitchG, CASE WHEN a.ItemName LIKE '%pc%' OR
                                                       a.CategoryName LIKE '%pc%' OR
                                                       a.SubCategoryName LIKE '%pc%' THEN 1 ELSE 0 END AS IS_PC, CASE WHEN a.ItemName LIKE '%imac%' OR
                                                       a.CategoryName LIKE '%imac%' OR
                                                       a.SubCategoryName LIKE '%imac%' THEN 1 ELSE 0 END AS IS_iMac, CASE WHEN a.ItemName LIKE '%desktop%' OR
                                                       a.CategoryName LIKE '%desktop%' OR
                                                       a.SubCategoryName LIKE '%desktop%' THEN 1 ELSE 0 END AS IS_Desktop, CASE WHEN a.ItemName LIKE '%computer%' OR
                                                       a.CategoryName LIKE '%computer%' OR
                                                       a.SubCategoryName LIKE '%computer%' THEN 1 ELSE 0 END AS IS_Computer, CASE WHEN a.ItemName LIKE '%notebook%' OR
                                                       a.CategoryName LIKE '%notebook%' OR
                                                       a.SubCategoryName LIKE '%notebook%' THEN 1 ELSE 0 END AS IS_Notebook, CASE WHEN a.ItemName LIKE '%macbook%' OR
                                                       a.CategoryName LIKE '%macbook%' OR
                                                       a.SubCategoryName LIKE '%macbook%' THEN 1 ELSE 0 END AS IS_Macbook, CASE WHEN a.ItemName LIKE '%graphic card%' OR
                                                       a.CategoryName LIKE '%graphic card%' OR
                                                       a.SubCategoryName LIKE '%graphic card%' THEN 1 ELSE 0 END AS IS_GraphicCard, CASE WHEN a.ItemName LIKE '%power supply%' OR
                                                       a.CategoryName LIKE '%power supply%' OR
                                                       a.SubCategoryName LIKE '%power supply%' THEN 1 ELSE 0 END AS IS_PowerSupply, CASE WHEN a.ItemName LIKE '%mainboard%' OR
                                                       a.CategoryName LIKE '%mainboard%' OR
                                                       a.SubCategoryName LIKE '%mainboard%' THEN 1 ELSE 0 END AS IS_Mainboard, CASE WHEN a.ItemName LIKE '%ram%' OR
                                                       a.CategoryName LIKE '%ram%' OR
                                                       a.SubCategoryName LIKE '%ram%' THEN 1 ELSE 0 END AS IS_RAM, CASE WHEN a.ItemName LIKE '%cpu%' OR
                                                       a.CategoryName LIKE '%cpu%' OR
                                                       a.SubCategoryName LIKE '%cpu%' THEN 1 ELSE 0 END AS IS_CPU, CASE WHEN a.ItemName LIKE '%cooling%' OR
                                                       a.CategoryName LIKE '%cooling%' OR
                                                       a.SubCategoryName LIKE '%cooling%' THEN 1 ELSE 0 END AS IS_Cooling, CASE WHEN (a.CategoryName LIKE '%internal harddrive%' OR
                                                       a.SubCategoryName LIKE '%internal harddrive%' OR
                                                       a.ItemName LIKE '%internal harddrive%' OR
                                                       a.CategoryName LIKE '%Solid State Drive%' OR
                                                       a.SubCategoryName LIKE '%Solid State Drive%' OR
                                                       a.ItemName LIKE '%Solid State Drive%' OR
                                                       a.CategoryName LIKE '%ssd%' OR
                                                       a.SubCategoryName LIKE '%ssd%' OR
                                                       a.ItemName LIKE '%ssd%' OR
                                                       a.CategoryName LIKE '%hdd%' OR
                                                       a.SubCategoryName LIKE '%hdd%' OR
                                                       a.ItemName LIKE '%hdd%' OR
                                                       a.CategoryName LIKE '%h/d%' OR
                                                       a.SubCategoryName LIKE '%h/d%' OR
                                                       a.ItemName LIKE '%h/d%') AND (a.CategoryName NOT LIKE '%portable%' OR
                                                       a.SubCategoryName NOT LIKE '%portable%' OR
                                                       a.ItemName NOT LIKE '%portable%' OR
                                                       a.CategoryName NOT LIKE '%external%' OR
                                                       a.SubCategoryName NOT LIKE '%external%' OR
                                                       a.ItemName NOT LIKE '%external%') THEN 1 ELSE 0 END AS IS_Harddisk, CASE WHEN a.ItemName LIKE '%camera%' OR
                                                       a.CategoryName LIKE '%camera%' OR
                                                       a.SubCategoryName LIKE '%camera%' THEN 1 ELSE 0 END AS IS_Camera, CASE WHEN a.ItemName LIKE '%adapter%' OR
                                                       a.CategoryName LIKE '%adapter%' OR
                                                       a.SubCategoryName LIKE '%adapter%' THEN 1 ELSE 0 END AS IS_Adapter, CASE WHEN a.ItemName LIKE '%charger%' OR
                                                       a.CategoryName LIKE '%charger%' OR
                                                       a.SubCategoryName LIKE '%charger%' THEN 1 ELSE 0 END AS IS_Charger, CASE WHEN a.ItemName LIKE '%power bank%' OR
                                                       a.CategoryName LIKE '%power bank%' OR
                                                       a.SubCategoryName LIKE '%powerbank%' OR
                                                       a.ItemName LIKE '%powerbank%' OR
                                                       a.CategoryName LIKE '%powerbank%' OR
                                                       a.SubCategoryName LIKE '%powerbank%' THEN 1 ELSE 0 END AS IS_PowerBank, CASE WHEN a.ItemName LIKE '%case%' OR
                                                       a.CategoryName LIKE '%case%' OR
                                                       a.SubCategoryName LIKE '%case%' THEN 1 ELSE 0 END AS IS_Case, CASE WHEN a.ItemName LIKE '%casing%' OR
                                                       a.CategoryName LIKE '%casing%' OR
                                                       a.SubCategoryName LIKE '%casing%' THEN 1 ELSE 0 END AS IS_Casing, CASE WHEN a.ItemName LIKE '%protec%' OR
                                                       a.CategoryName LIKE '%protec%' OR
                                                       a.SubCategoryName LIKE '%protec%' THEN 1 ELSE 0 END AS IS_Protect, CASE WHEN a.ItemName LIKE '%bumper%' OR
                                                       a.CategoryName LIKE '%bumper%' OR
                                                       a.SubCategoryName LIKE '%bumper%' THEN 1 ELSE 0 END AS IS_Bumper, CASE WHEN a.ItemName LIKE '%film%' OR
                                                       a.CategoryName LIKE '%film%' OR
                                                       a.SubCategoryName LIKE '%film%' THEN 1 ELSE 0 END AS IS_film, CASE WHEN a.ItemName LIKE '%monitor%' OR
                                                       a.CategoryName LIKE '%monitor%' OR
                                                       a.SubCategoryName LIKE '%monitor%' THEN 1 ELSE 0 END AS IS_Monitor, CASE WHEN a.ItemName LIKE '%printer%' OR
                                                       a.CategoryName LIKE '%printer%' OR
                                                       a.SubCategoryName LIKE '%printer%' THEN 1 ELSE 0 END AS IS_Printer, CASE WHEN a.ItemName LIKE '%toner%' OR
                                                       a.CategoryName LIKE '%toner%' OR
                                                       a.SubCategoryName LIKE '%toner%' THEN 1 ELSE 0 END AS IS_Toner, CASE WHEN a.ItemName LIKE '%cartridge%' OR
                                                       a.CategoryName LIKE '%cartridge%' OR
                                                       a.SubCategoryName LIKE '%cartridge%' THEN 1 ELSE 0 END AS IS_Cartridge, CASE WHEN a.ItemName LIKE '%cable%' OR
                                                       a.CategoryName LIKE '%cable%' OR
                                                       a.SubCategoryName LIKE '%cable%' THEN 1 ELSE 0 END AS IS_Cable, CASE WHEN a.ItemName LIKE '%usb%' OR
                                                       a.CategoryName LIKE '%usb%' OR
                                                       a.SubCategoryName LIKE '%usb%' THEN 1 ELSE 0 END AS IS_USB, CASE WHEN a.ItemName LIKE '%speaker%' OR
                                                       a.CategoryName LIKE '%speaker%' OR
                                                       a.SubCategoryName LIKE '%speaker%' THEN 1 ELSE 0 END AS IS_Speaker, CASE WHEN a.ItemName LIKE '%gadget%' OR
                                                       a.CategoryName LIKE '%gadget%' OR
                                                       a.SubCategoryName LIKE '%gadget%' THEN 1 ELSE 0 END AS IS_Gadget, CASE WHEN a.ItemName LIKE '%accesso%' OR
                                                       a.CategoryName LIKE '%accesso%' OR
                                                       a.SubCategoryName LIKE '%accesso%' THEN 1 ELSE 0 END AS IS_Accessory, CASE WHEN a.ItemName LIKE '%sim%' OR
                                                       a.CategoryName LIKE '%sim%' OR
                                                       a.SubCategoryName LIKE '%sim%' THEN 1 ELSE 0 END AS IS_Sim, CASE WHEN a.ItemName LIKE '%flash drive%' OR
                                                       a.CategoryName LIKE '%flash drive%' OR
                                                       a.SubCategoryName LIKE '%flash drive%' THEN 1 ELSE 0 END AS IS_Flashdrive, CASE WHEN a.ItemName LIKE '%sd%' OR
                                                       a.CategoryName LIKE '%sd%' OR
                                                       a.SubCategoryName LIKE '%sd%' THEN 1 ELSE 0 END AS IS_SD, CASE WHEN a.ItemName LIKE '%card%' OR
                                                       a.CategoryName LIKE '%card%' OR
                                                       a.SubCategoryName LIKE '%card%' THEN 1 ELSE 0 END AS IS_Card, CASE WHEN a.ItemName LIKE '%microphone%' OR
                                                       a.CategoryName LIKE '%microphone%' OR
                                                       a.SubCategoryName LIKE '%microphone%' THEN 1 ELSE 0 END AS IS_Microphone, CASE WHEN a.ItemName LIKE '%bluetooth%' OR
                                                       a.CategoryName LIKE '%bluetooth%' OR
                                                       a.SubCategoryName LIKE '%bluetooth%' THEN 1 ELSE 0 END AS IS_Buletooth, CASE WHEN a.ItemName LIKE '%battery%' OR
                                                       a.CategoryName LIKE '%battery%' OR
                                                       a.SubCategoryName LIKE '%battery%' THEN 1 ELSE 0 END AS IS_Battery, CASE WHEN a.ItemName LIKE '%pin%' OR
                                                       a.CategoryName LIKE '%pin%' OR
                                                       a.SubCategoryName LIKE '%pin%' THEN 1 ELSE 0 END AS IS_Pin, CASE WHEN a.ItemName LIKE '%strap%' OR
                                                       a.CategoryName LIKE '%strap%' OR
                                                       a.SubCategoryName LIKE '%strap%' THEN 1 ELSE 0 END AS IS_Strap, CASE WHEN a.ItemName LIKE '%stand%' OR
                                                       a.CategoryName LIKE '%stand%' OR
                                                       a.SubCategoryName LIKE '%stand%' THEN 1 ELSE 0 END AS IS_Stand, CASE WHEN a.ItemName LIKE '%dock%' OR
                                                       a.CategoryName LIKE '%dock%' OR
                                                       a.SubCategoryName LIKE '%dock%' THEN 1 ELSE 0 END AS IS_Dock
                                     FROM      rpt.dim_item_itec AS a) AS aa) AS aaa