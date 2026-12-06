Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550786;
	b=JMIetsII8Avm/Xt3NzbfGtYfUFhzVu2eEHWrte73BtEyvcJWQKPxu05DsFQENEDulIpv
	 Ml20plSNmrQVu8KneVuK/hqFg4sYYR0cUrr5doS5NhJXMG3YBKhBNHWx1XEUAxyMOG/7h
	 PtPE1DFB6v40ppswI+NvW/5wMz+d7td9NMM4U16lY/UnnLeyPtP9ZX6PqXaL97CRnw/a6
	 +BlbClC0koizM1MQJqx3vpLGLBtGPE7i2q3kb3rOehKRp3JhyFhBa3bJGfChACFrWgi7B
	 VVG4x07KE4OQWeuoiDQdNN/17h7WiQjKjIo2I4XBgHTgcON32dD1sb4wgmk8qLY2t5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550786;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ArnpeZzlLCPpRyVoH38V9ORHw2ZSAsmKjomyKnmz3mQ=;
	b=G8Ji99bNcyyotX/h/1Gm166P0NPhVt0/MVS648hg6wDwU6BsEkgBbha/RxDpopSg4zHY
	 4OlnlmHB+4om0Ov9kKDh5sJOPH610SBQc1koFfmrimSjIvZ4w4xUb27U3CyA38grAjOwl
	 Cs4MJMKqJ+4p453XlruSFND/Dg0VYyRsMT9GG/kw0jF5tWFzcnIBDsWDzrRapeMEoYzmg
	 8MfOOaGDne7VI1q/+ClKPDJjrfO8zNKlvX80rzAIK4/5G1uwbrCCm4wlBp4mmB44XKQkc
	 qxX6KlbbeML2qDmgesLNDkV7fUT1rToomtydNeNMiTaaUq3iC3jCEYTzuMglWHUxwHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B2D606A680
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 09:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B2D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cc2ef020f15a11f19a56ed5b684f684d-20261206
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1fb47978-8325-49bc-a4c7-677d5cf8c12c,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:1fb47978-8325-49bc-a4c7-677d5cf8c12c,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:f369f2885a904b196c262bf623b275c1,BulkI
	D:261206175253ZMHD7S0T,BulkQuantity:0,SF:17|19|66|78|102|127|153|865|898,T
	C:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cc2ef020f15a11f19a56ed5b684f684d-20261206
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2079958114; Sun, 06 Dec 2026 17:52:50 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 0/2] selftests/damon: handle early access_memory exit
Date: Sun,  6 Dec 2026 17:52:24 +0800
Message-ID: <20261206095226.310682-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Both tests start access_memory and read DAMON data while it runs.  If
the child exits early, they end up reading data that was never filled
in and die with a Python exception.

Make them fail with the child's return code instead.  Two patches, one
per test, since the checks differ: wss_estimation runs access_memory
with 'repeat', so proc.poll() is enough there; damos_apply_interval
expects the child to finish, so it checks whether the scheme stats
were filled instead.

Thanks,
Enze

Enze Li (2):
  selftests/damon/wss_estimation: handle early access_memory exit
  selftests/damon/damos_apply_interval: handle early access_memory exit

 tools/testing/selftests/damon/damos_apply_interval.py     | 7 +++++++
 .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
 2 files changed, 15 insertions(+)


base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
-- 
2.53.0

