var
	KonohaFunds
	KiriFunds
	SunaFunds

proc/LoadFunds()
	if(fexists("Funds"))
		var/savefile/G=new("Funds")
		G["KonohaFunds"]>>KonohaFunds
		G["KiriFunds"]>>KiriFunds
		G["SunaFunds"]>>SunaFunds

proc/SaveFunds()
	var/savefile/G=new("Funds")
	G["KonohaFunds"]<<KonohaFunds
	G["KiriFunds"]<<KiriFunds
	G["SunaFunds"]<<SunaFunds

world/New()
	..()
	if(fexists("Funds"))
		LoadFunds()
	else
		SaveFunds()
world/Del()
	SaveFunds()
	..()

/*Notes
			else	M.Yen += reward;KonohaFunds -= reward;SaveFunds()
			Example of reward taken funds. Also
			Read this code
src << "Your village funds are [SunaFunds]. Remember, those funds are increased daily by admins and are decreased whenever you reward or a certain thing is performed."
<3ly
*/